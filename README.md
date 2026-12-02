# Portal do Laboratório de Robótica — IFMS Campus Campo Grande

Aplicação web institucional e administrativa desenvolvida em **Java (Servlets 4 / JSP / JSTL)**, **PostgreSQL 16** e **Apache Tomcat 9** para divulgar e gerenciar as atividades, estudantes, coordenadores, participações e conquistas do Laboratório de Robótica do IFMS Campus Campo Grande.

---

## Sumário

1. [Tecnologias e Arquitetura](#tecnologias-e-arquitetura)
2. [Execução Rápida com Docker Compose](#execução-rápida-com-docker-compose)
3. [Configuração do Banco de Dados PostgreSQL e Migração N2](#configuração-do-banco-de-dados-postgresql-e-migração-n2)
4. [Configuração do Pool de Conexões JNDI no Tomcat 9](#configuração-do-pool-de-conexões-jndi-no-tomcat-9)
5. [Configuração do Primeiro Coordenador](#configuração-do-primeiro-coordenador)
6. [Configuração do Servidor de E-mail de Teste (Mailpit)](#configuração-do-servidor-de-e-mail-de-teste-mailpit)
7. [Roteiro de Testes — Redefinição de Senha por E-mail](#roteiro-de-testes--redefinição-de-senha-por-e-mail)
8. [Roteiro de Testes — Transação JDBC Atômica (COMMIT e ROLLBACK)](#roteiro-de-testes--transação-jdbc-atômica-commit-e-rollback)
9. [Internacionalização (4 Idiomas)](#internacionalização-4-idiomas)
10. [Principais Rotas da Aplicação](#principais-rotas-da-aplicação)
11. [Proposta de Evolução](#proposta-de-evolução)

---

## Tecnologias e Arquitetura

- **Backend**: Java 24, Servlet API 4.0 (`javax.servlet`), JSP/JSTL 1.2, JDBC puro com transações explícitas.
- **Servidor de Aplicação**: Apache Tomcat 9 com Pool de Conexões DBCP2 via JNDI (`java:comp/env/jdbc/portalRobotica`).
- **Banco de Dados**: PostgreSQL 16.
- **Segurança**: Hash de senhas com **BCrypt** (`org.mindrot:jbcrypt`), filtro de autenticação em `/admin/*` com validação de status ativo em banco a cada requisição, e tokens de redefinição com alta entropia armazenados apenas como **SHA-256**.
- **E-mail**: Jakarta Mail 2.1 (`jakarta.mail-api`) + Eclipse Angus Mail (`angus-mail`) com **Mailpit** para ambiente de testes.
- **Frontend**: Bootstrap 5, Font Awesome 6 e suporte completo a **4 idiomas** (`pt_BR`, `en_US`, `es_ES`, `fr_FR`).

---

## Execução Rápida com Docker Compose

Pré-requisitos: **Docker** e **Docker Compose**.

1. Na raiz do projeto, construa e suba todos os serviços (PostgreSQL, Tomcat 9, Mailpit e pgAdmin):

```bash
docker compose up --build -d
```

2. Aguarde a inicialização e acesse os serviços:

| Serviço | Endereço | Observações |
|---|---|---|
| **Portal da Robótica (Tomcat 9)** | http://localhost:8080 | Aplicação principal |
| **Mailpit (Caixa de E-mails de Teste)** | http://localhost:8025 | Interface web para visualizar e-mails enviados (SMTP na porta `1025`) |
| **pgAdmin 4** | http://localhost:5050 | Login: `admin@admin.com` / Senha: `postgresql` |
| **PostgreSQL 16** | `localhost:5432` | Banco: `portal_robotica` / Usuário: `postgres` / Senha: `postgresql` |

3. Para acompanhar os logs do Tomcat (incluindo logs de Pool JNDI, SMTP e transações JDBC):

```bash
docker compose logs -f app
```

4. Para encerrar os containers (adicione `-v` caso queira recriar o banco do zero a partir de `db/init.sql`):

```bash
docker compose down
```

---

## Configuração do Banco de Dados PostgreSQL e Migração N2

### Cenário A — Instalação Limpa (Banco Novo)

O arquivo [`db/init.sql`](db/init.sql) cria todas as tabelas já no modelo completo da N2 (`coordenador`, `estudante`, `periodo_letivo`, `atividade`, `atividade_periodo`, `participacao`, `conquista` e `token_redefinicao_senha`), índices únicos case-insensitive de e-mail e a carga inicial de dados.

Ao usar `docker compose up`, o `db/init.sql` é executado automaticamente na primeira inicialização do volume `db_data`. Em um PostgreSQL local:

```bash
createdb -U postgres portal_robotica
psql -U postgres -d portal_robotica -f db/init.sql
```

### Cenário B — Migração Incremental de um Banco da N1 para a N2

Para evoluir um banco existente da N1 **preservando todos os dados já cadastrados**, execute as 3 etapas na ordem abaixo:

1. **Etapa 1 — Aplicar alterações estruturais ([`db/migracao_n2.sql`](db/migracao_n2.sql)):**
   - Adiciona `email`, `senha_hash` e `ativo` em `estudante` e `coordenador`;
   - Ajusta `coordenador.email` para `VARCHAR(254)` e cria os índices únicos `ux_estudante_email` e `ux_coordenador_email` sobre `lower(btrim(email))`;
   - Ajusta `periodo_letivo.semestre` para `SMALLINT`;
   - Garante a tabela `conquista` e cria a tabela `token_redefinicao_senha`.

```bash
psql -U postgres -d portal_robotica -f db/migracao_n2.sql
```

2. **Etapa 2 — Preencher e-mails e hashes BCrypt nos registros legados:**
   - Gere os hashes com `SenhaUtil.gerarHash("sua-senha")` (ver seção [Configuração do Primeiro Coordenador](#configuração-do-primeiro-coordenador)) e atualize todos os estudantes e coordenadores que ainda estiverem com `email` ou `senha_hash` nulos:

```sql
UPDATE coordenador
SET email = COALESCE(email, 'coordenador@ifms.edu.br'),
    senha_hash = COALESCE(senha_hash, '<HASH_BCRYPT>')
WHERE id = 1;

UPDATE estudante
SET email = COALESCE(email, 'estudante@estudantes.ifms.edu.br'),
    senha_hash = COALESCE(senha_hash, '<HASH_BCRYPT>')
WHERE id = 1;
```

3. **Etapa 3 — Aplicar restrições `NOT NULL` e remover coluna legada ([`db/migracao_n2_finalizar.sql`](db/migracao_n2_finalizar.sql)):**
   - Aplica `SET NOT NULL` em `email` e `senha_hash` das tabelas `estudante` e `coordenador` e remove a coluna `coordenador.senha` em texto puro da N1.

```bash
psql -U postgres -d portal_robotica -f db/migracao_n2_finalizar.sql
```

---

## Configuração do Pool de Conexões JNDI no Tomcat 9

A aplicação utiliza `javax.sql.DataSource` gerenciado pelo container Tomcat 9, localizado em `PostgreSQLConnectionFactory` via `java:comp/env/jdbc/portalRobotica`.

### Arquivos já configurados no projeto

1. **[`src/main/webapp/META-INF/context.xml`](src/main/webapp/META-INF/context.xml)** — define o `<Resource name="jdbc/portalRobotica" ... />` com parâmetros interpolados por propriedades do sistema (`DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, `DB_PASSWORD`), `maxTotal="20"`, `maxIdle="10"` e `validationQuery="SELECT 1"`.
2. **[`src/main/webapp/WEB-INF/web.xml`](src/main/webapp/WEB-INF/web.xml)** — declara a referência `<resource-ref>` para `jdbc/portalRobotica`.
3. **[`pom.xml`](pom.xml)** — mantém o driver `org.postgresql:postgresql:42.7.4` com `<scope>provided</scope>` para não ser empacotado dentro do `.war`.

### Configuração manual em um Tomcat 9 local (fora do Docker)

1. Copie o driver JDBC do PostgreSQL (`postgresql-42.7.4.jar`) para `$CATALINA_HOME/lib/`.
2. Crie `$CATALINA_HOME/bin/setenv.sh` (Linux/macOS) ou `%CATALINA_HOME%\bin\setenv.bat` (Windows) definindo as propriedades de conexão:

```bash
# $CATALINA_HOME/bin/setenv.sh
export CATALINA_OPTS="$CATALINA_OPTS -DDB_HOST=localhost -DDB_PORT=5432 -DDB_NAME=portal_robotica -DDB_USER=postgres -DDB_PASSWORD=postgresql"
```

3. Gere o pacote `.war` com Maven e faça deploy em `$CATALINA_HOME/webapps/ROOT.war`:

```bash
mvn clean package -DskipTests
```

> No ambiente Docker ([`Dockerfile`](Dockerfile)), a cópia do driver para `$CATALINA_HOME/lib/`, a criação do `setenv.sh` e o deploy do `ROOT.war` já são realizados automaticamente.

---

## Configuração do Primeiro Coordenador

### Usando a carga inicial (`db/init.sql`)

A carga padrão de demonstração já inclui dois coordenadores ativos e um estudante ativo com senha inicial **`1234`** (armazenada em hash BCrypt):

| Perfil | E-mail | Senha inicial |
|---|---|---|
| Coordenador | `fabio.silva@ifms.edu.br` | `1234` |
| Coordenador | `rodrigo.cardoso@ifms.edu.br` | `1234` |
| Estudante | `lucas.xavier3@estudante.ifms.edu.br` | `1234` |

Para entrar na área administrativa, acesse http://localhost:8080/login com um dos coordenadores ativos.

### Cadastrando um novo coordenador ou gerando um novo hash BCrypt

- **Pelo portal**: faça login como coordenador ativo e acesse **Gestão → Gerenciar Coordenadores → Cadastrar Novo Coordenador** (`/admin/coordenadores?acao=novo`). O sistema gera automaticamente o hash BCrypt via `SenhaUtil.gerarHash()`.
- **Via SQL (banco vazio sem seed)**: gere um hash BCrypt (fator de custo 10) utilizando `robotica.ifms.util.SenhaUtil.gerarHash("MinhaSenhaSegura")` e insira diretamente na tabela `coordenador`:

```sql
INSERT INTO coordenador (nome, minibio, email, senha_hash, ativo)
VALUES (
    'Coordenador Inicial',
    'Responsável pelo Laboratório de Robótica.',
    'admin@ifms.edu.br',
    '$2a$10$SUBSTITUA_PELO_HASH_BCRYPT_GERADO',
    TRUE
);
```

---

## Configuração do Servidor de E-mail de Teste (Mailpit)

O serviço de e-mail (`EmailService.java`) utiliza **Jakarta Mail 2.1** com **Eclipse Angus** e lê todas as configurações por variáveis de ambiente (ou propriedades JVM `-D...`), sem credenciais fixas no código.

### Variáveis de ambiente suportadas

| Variável | Padrão no Docker Compose | Descrição |
|---|---|---|
| `SMTP_HOST` | `mailpit` | Host do servidor SMTP (`localhost` fora do Docker) |
| `SMTP_PORT` | `1025` | Porta SMTP do Mailpit |
| `SMTP_FROM` | `no-reply@robotica.ifms.edu.br` | Endereço remetente dos e-mails |
| `SMTP_AUTH` | `false` | Habilita autenticação SMTP (`true`/`false`) |
| `SMTP_STARTTLS` | `false` | Habilita STARTTLS (`true`/`false`, obrigatório na porta `587` do Gmail/Mailtrap) |
| `SMTP_SSL` | `false` | Habilita SSL implícito (`true` para porta `465`) |
| `SMTP_USER` | *(vazio)* | Usuário SMTP (quando `SMTP_AUTH=true`) |
| `SMTP_PASSWORD` | *(vazio)* | Senha SMTP ou Senha de App (quando `SMTP_AUTH=true`) |
| `APP_BASE_URL` | `http://localhost:8080` | URL base usada para montar o link de redefinição (nunca usa o cabeçalho `Host`) |

### Usando SMTP Externo (Gmail ou Mailtrap) via `.env`

1. Copie o modelo [`.env.example`](.env.example) para `.env` na raiz do projeto (o `.env` já está no `.gitignore` para não expor senhas no Git):

```bash
cp .env.example .env
```

2. Preencha as credenciais no `.env` (por exemplo, `smtp.gmail.com` porta `587` com **Senha de App** do Google, ou `sandbox.smtp.mailtrap.io` porta `587` no Mailtrap).
3. Recrie o container da aplicação para carregar as novas variáveis:

```bash
docker compose up -d --force-recreate app
```

### Testando com Mailpit (padrão sem `.env`)

Com o Docker Compose em execução (`docker compose up -d`), o container **`mailpit`** captura todos os e-mails disparados pela aplicação:

- **SMTP interno**: `mailpit:1025` (exposto no host em `localhost:1025`)
- **Painel web**: http://localhost:8025

---

## Roteiro de Testes — Redefinição de Senha por E-mail

Este roteiro valida todos os requisitos de segurança da atividade de pesquisa: resposta genérica, token de uso único (SHA-256 em banco), expiração em 30 minutos e consumo atômico em transação JDBC.

### 1. Fluxo Completo (Sucesso)

1. Acesse http://localhost:8080/alterar-senha, clique na aba **Esqueci Minha Senha** e depois em **Solicitar Redefinição por E-mail** (ou acesse diretamente http://localhost:8080/esqueci-senha).
2. Selecione o perfil **Coordenador** (ou **Estudante**) e informe o e-mail ativo, por exemplo `fabio.silva@ifms.edu.br` (ou `lucas.xavier3@estudante.ifms.edu.br`).
3. Clique em **Enviar Link de Redefinição**. Observe que a mensagem exibida é sempre genérica (não revela se a conta existe ou está ativa).
4. Abra o **Mailpit** em http://localhost:8025 e clique na mensagem recebida (**Redefinição de senha - Portal da Robótica IFMS**).
5. Copie ou abra o link no formato:
   `http://localhost:8080/redefinir-senha?tipo=COORDENADOR&token=<TOKEN_BRUTO>`
6. Informe a nova senha (mínimo 6 caracteres) e confirme. Clique em **Redefinir Senha**.
7. Verifique:
   - A tela confirma a atualização com sucesso.
   - Nos logs do Tomcat (`docker compose logs app`), aparece o registro da transação JDBC atômica (`BEGIN` → `COMMIT`).
   - Em http://localhost:8080/login (para coordenador) ou `/alterar-senha` (para estudante), a **nova senha** funciona e a senha antiga deixa de funcionar.

### 2. Teste de Rejeição de Link Já Utilizado (Uso Único)

1. Abra novamente no navegador exatamente o **mesmo link** utilizado no passo 5 acima.
2. O sistema deve bloquear a redefinição imediatamente e exibir a mensagem:
   > *"Este link de redefinição já foi utilizado e não pode ser usado novamente."*
3. No banco, confirme que o registro em `token_redefinicao_senha` está com `utilizado = TRUE` e armazena apenas `token_hash` (64 caracteres hexadecimais SHA-256, nunca o token em texto puro).

### 3. Teste de Rejeição de Link Expirado

1. Solicite um novo link em http://localhost:8080/esqueci-senha para uma conta ativa e copie o link no Mailpit (http://localhost:8025) **sem utilizá-lo ainda**.
2. No PostgreSQL, force a expiração do token mais recente retrocedendo `data_expiracao`:

```bash
docker compose exec db psql -U postgres -d portal_robotica -c \
  "UPDATE token_redefinicao_senha SET data_expiracao = CURRENT_TIMESTAMP - INTERVAL '1 minute' WHERE id = (SELECT MAX(id) FROM token_redefinicao_senha);"
```

3. Acesse o link copiado no navegador.
4. O sistema deve rejeitar o token e exibir a mensagem:
   > *"Este link de redefinição expirou. Solicite um novo link."*

### 4. Teste de Resposta Genérica para E-mail Inexistente ou Conta Inativa

1. Informe um e-mail não cadastrado (ex.: `nao.existe@ifms.edu.br`) ou de um usuário inativado em `/esqueci-senha`.
2. A tela exibe exatamente a **mesma mensagem genérica**, e **nenhum e-mail** é enviado no Mailpit.

---

## Roteiro de Testes — Transação JDBC Atômica (COMMIT e ROLLBACK)

A edição de atividades (`AtividadeDAO.atualizar`) atualiza a tabela `atividade` e recria os vínculos em `atividade_periodo` **dentro da mesma conexão e transação JDBC** (`setAutoCommit(false)`).

### 1. Cenário de Sucesso (`COMMIT`)

1. Faça login como coordenador ativo em http://localhost:8080/login.
2. Acesse **Gestão → Gerenciar Atividades** (`/admin/atividades?acao=listar`) e clique em **Editar** em qualquer atividade.
3. Altere o título/descrição e marque ou desmarque um período letivo (mantendo ao menos um selecionado).
4. **Deixe desmarcada** a caixa *"Simular falha nos vínculos de período letivo (Demonstração de ROLLBACK JDBC)"* e salve.
5. Verifique:
   - A aplicação exibe a mensagem de sucesso indicando **COMMIT atômico**.
   - Os dados da atividade e os períodos letivos aparecem atualizados na listagem.
   - No log do Tomcat (`docker compose logs app`), aparecem as entradas `[TRANSACAO JDBC] BEGIN ...` e `[TRANSACAO JDBC] COMMIT concluido com sucesso`.

### 2. Cenário de Falha (`ROLLBACK`)

1. Clique novamente em **Editar** na mesma atividade.
2. Altere o **Título** (por exemplo, adicione ` [TESTE ROLLBACK]`) e modifique os **Períodos Letivos** selecionados.
3. **Marque** a caixa *"Simular falha nos vínculos de período letivo (Demonstração de ROLLBACK JDBC)"* e clique em **Salvar**.
4. O DAO executa o `UPDATE atividade` e o `DELETE FROM atividade_periodo`, e então força uma violação de chave estrangeira inserindo `periodo_id = -1`, acionando `connection.rollback()`.
5. Verifique:
   - A aplicação exibe a mensagem de alerta confirmando que o **ROLLBACK** foi executado.
   - O formulário recarrega o estado persistido no banco: **nem o título alterado nem a remoção/troca de períodos foram gravados**.
   - Nos logs do Tomcat (`docker compose logs app`), é registrada a sequência:
     - `[TRANSACAO JDBC] UPDATE atividade executado (aguardando commit)`
     - `[TRANSACAO JDBC] DELETE atividade_periodo executado`
     - `[TRANSACAO JDBC] Simulando falha de chave estrangeira em atividade_periodo para demonstrar ROLLBACK`
     - `[TRANSACAO JDBC] ROLLBACK executado ... Estado anterior preservado.`

---

## Internacionalização (4 Idiomas)

O portal suporta troca dinâmica de idioma pelo seletor no cabeçalho (`/I18nControle`), com cobertura completa em:

- **Português (Brasil)** — [`src/main/resources/resources/message_pt_BR.properties`](src/main/resources/resources/message_pt_BR.properties)
- **English (US)** — [`src/main/resources/resources/message_en_US.properties`](src/main/resources/resources/message_en_US.properties)
- **Español (ES)** — [`src/main/resources/resources/message_es_ES.properties`](src/main/resources/resources/message_es_ES.properties)
- **Français (FR)** — [`src/main/resources/resources/message_fr_FR.properties`](src/main/resources/resources/message_fr_FR.properties)

Todos os módulos públicos e administrativos (incluindo Estudantes, Coordenadores, Atividades, Participações, Conquistas, Relatório por Período Letivo e Alteração/Redefinição de Senha — inclusive o e-mail de redefinição) utilizam chaves dos bundles de internacionalização.

---

## Principais Rotas da Aplicação

### Área Pública

- `/inicio` — Página inicial do laboratório
- `/sobre` — História, missão e coordenação
- `/atividades` e `/atividade-detalhes?id={id}` — Listagem e detalhes de atividades (incluindo participantes e conquistas)
- `/conquistas` — Histórico público de premiações
- `/estudantes` — Membros ativos do laboratório
- `/login` — Autenticação de coordenadores ativos
- `/alterar-senha` (ou `/senhas`) — Alteração de senha para estudantes e coordenadores ativos
- `/esqueci-senha` — Solicitação de link de redefinição de senha por e-mail
- `/redefinir-senha?tipo={PERFIL}&token={TOKEN}` — Definição de nova senha via token de uso único

### Área Administrativa (protegida por `FiltroAutenticacao` em `/admin/*`)

- `/admin/coordenadores` — CRUD completo + inativação/reativação
- `/admin/estudantes` — Cadastro com e-mail institucional/BCrypt, edição e inativação/reativação
- `/admin/atividades` — CRUD completo + edição atômica com períodos letivos (COMMIT/ROLLBACK)
- `/admin/participacoes` — Cadastro, edição e desvinculação de participações
- `/admin/conquistas` — CRUD completo de conquistas vinculadas a atividades
- `/admin/relatorio-periodo` — Relatório consolidado de atividades por ano e semestre (coordenador, participantes, conquistas e tratamento dos 3 estados vazios)

---

## Proposta de Evolução

A proposta estruturada de evolução do portal para apresentação está documentada em [`docs/proposta-evolucao-portal.md`](docs/proposta-evolucao-portal.md).
