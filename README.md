# Portal do Laboratório de Robótica — IFMS Campus Campo Grande

Aplicação web institucional e administrativa desenvolvida em **Java (Servlets 4 / JSP / JSTL)**, **PostgreSQL 16** e **Apache Tomcat 9** para divulgar e gerenciar as atividades, estudantes, coordenadores, participações e conquistas do Laboratório de Robótica do IFMS Campus Campo Grande.

---

## Sumário

1. [Tecnologias e Arquitetura](#tecnologias-e-arquitetura)
2. [Execução Local sem Docker (Java 19 + Tomcat 9.0 + PostgreSQL)](#execução-local-sem-docker-java-19--tomcat-90--postgresql)
3. [Configuração do Banco de Dados PostgreSQL e Migração N2](#configuração-do-banco-de-dados-postgresql-e-migração-n2)
4. [Configuração do Pool de Conexões JNDI no Tomcat 9](#configuração-do-pool-de-conexões-jndi-no-tomcat-9)
5. [Configuração do Primeiro Coordenador](#configuração-do-primeiro-coordenador)
6. [Configuração do Servidor de E-mail (SMTP / Mailpit Local)](#configuração-do-servidor-de-e-mail-smtp--mailpit-local)
7. [Roteiro de Testes — Redefinição de Senha por E-mail](#roteiro-de-testes--redefinição-de-senha-por-e-mail)
8. [Roteiro de Testes — Transação JDBC Atômica (COMMIT e ROLLBACK)](#roteiro-de-testes--transação-jdbc-atômica-commit-e-rollback)
9. [Internacionalização (4 Idiomas)](#internacionalização-4-idiomas)
10. [Principais Rotas da Aplicação](#principais-rotas-da-aplicação)
11. [Proposta de Evolução](#proposta-de-evolução)

---

## Tecnologias e Arquitetura

- **Backend**: Java 19, Servlet API 4.0 (`javax.servlet`), JSP/JSTL 1.2, JDBC puro com transações explícitas.
- **Servidor de Aplicação**: Apache Tomcat 9.0 com Pool de Conexões DBCP2 via JNDI (`java:comp/env/jdbc/portalRobotica`).
- **Banco de Dados**: PostgreSQL (usuário padrão `postgres`, senha padrão `postgresql`, banco `portal_robotica`, porta `5432`).
- **Segurança**: Hash de senhas com **BCrypt** (`org.mindrot:jbcrypt`), filtro de autenticação em `/admin/*` com validação de status ativo em banco a cada requisição, e tokens de redefinição com alta entropia armazenados apenas como **SHA-256**.
- **E-mail**: Jakarta Mail 2.1 (`jakarta.mail-api`) + Eclipse Angus Mail (`angus-mail`).
- **Frontend**: Bootstrap 5, Font Awesome 6 e suporte completo a **4 idiomas** (`pt_BR`, `en_US`, `es_ES`, `fr_FR`).

---

## Execução Local sem Docker (Java 19 + Tomcat 9.0 + PostgreSQL)

Pré-requisitos na máquina local:

- **JDK 19** (`java -version` apontando para Java 19)
- **Apache Tomcat 9.0**
- **Apache Maven 3.8+** (ou Maven embutido do Eclipse/IntelliJ)
- **PostgreSQL** rodando em `localhost:5432` com usuário `postgres` e senha `postgresql`

### Passo 1 — Criar o banco de dados e carregar o schema

Crie o banco `portal_robotica` e execute [`db/init.sql`](db/init.sql) (via terminal `psql` ou pgAdmin):

```bash
createdb -U postgres -h localhost -p 5432 portal_robotica
psql -U postgres -h localhost -p 5432 -d portal_robotica -f db/init.sql
```

### Passo 2 — Instalar o driver JDBC do PostgreSQL no Tomcat 9.0

Como o pool de conexões JNDI (`java:comp/env/jdbc/portalRobotica`) é gerenciado pelo próprio Tomcat 9, o driver JDBC do PostgreSQL **precisa estar em `$CATALINA_HOME/lib/`** (fora do `.war`):

1. Copie `postgresql-42.7.4.jar` (disponível no Maven Central ou em `~/.m2/repository/org/postgresql/postgresql/42.7.4/postgresql-42.7.4.jar` após baixar dependências com o Maven) para a pasta `lib/` do seu Apache Tomcat 9.0 (`%CATALINA_HOME%\lib\` no Windows ou `$CATALINA_HOME/lib/` no Linux/macOS).

### Passo 3 — Executar a aplicação

#### Opção A — Pelo Eclipse IDE (com Apache Tomcat v9.0)

1. Importe o projeto como **Existing Maven Projects** (`File → Import → Maven → Existing Maven Projects`).
2. Verifique se o projeto está usando **JavaSE-19** e runtime **Apache Tomcat v9.0** (já configurados em `.classpath`, `.settings/` e `pom.xml`).
3. Caso o Eclipse não tenha atualizado as dependências automaticamente, clique com o botão direito no projeto → **Maven → Update Project...** (`Alt+F5`).
4. Clique com o botão direito no projeto → **Run As → Run on Server** e selecione o **Apache Tomcat v9.0**.
5. Acesse http://localhost:8080/robotica.

#### Opção B — Tomcat 9.0 standalone (via Maven)

1. Gere o arquivo `target/robotica.war`:

```bash
mvn clean package -DskipTests
```

2. Copie `target/robotica.war` para `$CATALINA_HOME/webapps/robotica.war` (acesso em http://localhost:8080/robotica) ou renomeie para `$CATALINA_HOME/webapps/ROOT.war` (acesso na raiz http://localhost:8080).
3. Inicie o Tomcat (`%CATALINA_HOME%\bin\startup.bat` no Windows ou `$CATALINA_HOME/bin/startup.sh` no Linux/macOS).
4. Acompanhe os logs (Pool JNDI, SMTP e transações JDBC) no console do Tomcat ou em `$CATALINA_HOME/logs/catalina.out`.

---

## Configuração do Banco de Dados PostgreSQL e Migração N2

### Cenário A — Instalação Limpa (Banco Novo)

O arquivo [`db/init.sql`](db/init.sql) cria todas as tabelas já no modelo completo da N2 (`coordenador`, `estudante`, `periodo_letivo`, `atividade`, `atividade_periodo`, `participacao`, `conquista` e `token_redefinicao_senha`), índices únicos case-insensitive de e-mail e a carga inicial de dados.

Em um PostgreSQL local (`localhost:5432`, usuário `postgres`, senha `postgresql`):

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

1. **[`src/main/webapp/META-INF/context.xml`](src/main/webapp/META-INF/context.xml)** — define o `<Resource name="jdbc/portalRobotica" ... />` apontando diretamente para `jdbc:postgresql://localhost:5432/portal_robotica` com usuário `postgres`, senha `postgresql`, `maxTotal="20"`, `maxIdle="10"` e `validationQuery="SELECT 1"`.
2. **[`src/main/webapp/WEB-INF/web.xml`](src/main/webapp/WEB-INF/web.xml)** — declara a referência `<resource-ref>` para `jdbc/portalRobotica`.
3. **[`pom.xml`](pom.xml)** — mantém o driver `org.postgresql:postgresql:42.7.4` com `<scope>provided</scope>` para não ser empacotado dentro do `.war`.

### Pré-requisito obrigatório no Tomcat 9.0

Copie o driver JDBC do PostgreSQL (`postgresql-42.7.4.jar`) para `$CATALINA_HOME/lib/` (ou `%CATALINA_HOME%\lib\` no Windows) antes de iniciar o servidor. Sem o JAR nessa pasta, o pool JNDI do Tomcat 9 não consegue instanciar `org.postgresql.Driver`.

Caso a outra máquina use porta, banco, usuário ou senha diferentes, ajuste os atributos `url`, `username` e `password` em [`src/main/webapp/META-INF/context.xml`](src/main/webapp/META-INF/context.xml).

---

## Configuração do Primeiro Coordenador

### Usando a carga inicial (`db/init.sql`)

A carga padrão de demonstração já inclui dois coordenadores ativos e um estudante ativo com senha inicial **`1234`** (armazenada em hash BCrypt):

| Perfil | E-mail | Senha inicial |
|---|---|---|
| Coordenador | `fabio.silva@ifms.edu.br` | `1234` |
| Coordenador | `rodrigo.cardoso@ifms.edu.br` | `1234` |
| Estudante | `lucas.xavier3@estudante.ifms.edu.br` | `1234` |

Para entrar na área administrativa, acesse http://localhost:8080/robotica/login (ou http://localhost:8080/login se publicado como `ROOT.war`) com um dos coordenadores ativos.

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

## Configuração do Servidor de E-mail (SMTP / Mailpit Local)

O serviço de e-mail (`EmailService.java`) utiliza **Jakarta Mail 2.1** com **Eclipse Angus** e lê todas as configurações por variáveis de ambiente do sistema operacional ou propriedades JVM (`-D...`), sem credenciais fixas no código.

### Variáveis / propriedades suportadas

| Variável / Propriedade `-D` | Padrão local | Descrição |
|---|---|---|
| `SMTP_HOST` | `localhost` | Host do servidor SMTP |
| `SMTP_PORT` | `1025` | Porta SMTP (padrão do Mailpit local) |
| `SMTP_FROM` | `no-reply@robotica.ifms.edu.br` | Endereço remetente dos e-mails |
| `SMTP_AUTH` | `false` | Habilita autenticação SMTP (`true`/`false`) |
| `SMTP_STARTTLS` | `false` | Habilita STARTTLS (`true`/`false`, obrigatório na porta `587` do Gmail/Mailtrap) |
| `SMTP_SSL` | `false` | Habilita SSL implícito (`true` para porta `465`) |
| `SMTP_USER` | *(vazio)* | Usuário SMTP (quando `SMTP_AUTH=true`) |
| `SMTP_PASSWORD` | *(vazio)* | Senha SMTP ou Senha de App (quando `SMTP_AUTH=true`) |
| `APP_BASE_URL` | `http://localhost:8080` + `contextPath` | URL base usada para montar o link de redefinição (nunca usa o cabeçalho `Host`) |

### Usando SMTP Externo (Gmail ou Mailtrap) no Tomcat 9 local

Consulte o modelo em [`.env.example`](.env.example) e defina as variáveis no sistema operacional, em `%CATALINA_HOME%\bin\setenv.bat` (`$CATALINA_HOME/bin/setenv.sh`) ou em **Open launch configuration → Arguments → VM arguments** no servidor Tomcat 9 do Eclipse:

```text
-DSMTP_HOST=smtp.gmail.com -DSMTP_PORT=587 -DSMTP_AUTH=true -DSMTP_STARTTLS=true -DSMTP_USER=seu.email@gmail.com -DSMTP_PASSWORD="xxxx xxxx xxxx xxxx" -DSMTP_FROM=seu.email@gmail.com
```

### Testando com Mailpit local (sem Docker)

Você pode executar o binário do [Mailpit](https://mailpit.axllent.org/) localmente (`mailpit` no terminal) sem alterar nenhuma configuração:

- **SMTP local**: `localhost:1025`
- **Painel web**: http://localhost:8025

---

## Roteiro de Testes — Redefinição de Senha por E-mail

Este roteiro valida todos os requisitos de segurança da atividade de pesquisa: resposta genérica, token de uso único (SHA-256 em banco), expiração em 30 minutos e consumo atômico em transação JDBC.

### 1. Fluxo Completo (Sucesso)

1. Acesse http://localhost:8080/robotica/alterar-senha, clique na aba **Esqueci Minha Senha** e depois em **Solicitar Redefinição por E-mail** (ou acesse diretamente http://localhost:8080/robotica/esqueci-senha).
2. Selecione o perfil **Coordenador** (ou **Estudante**) e informe o e-mail ativo, por exemplo `fabio.silva@ifms.edu.br` (ou `lucas.xavier3@estudante.ifms.edu.br`).
3. Clique em **Enviar Link de Redefinição**. Observe que a mensagem exibida é sempre genérica (não revela se a conta existe ou está ativa).
4. Abra o **Mailpit** em http://localhost:8025 (ou sua caixa SMTP configurada) e clique na mensagem recebida (**Redefinição de senha - Portal da Robótica IFMS**).
5. Copie ou abra o link no formato:
   `http://localhost:8080/robotica/redefinir-senha?tipo=COORDENADOR&token=<TOKEN_BRUTO>`
6. Informe a nova senha (mínimo 6 caracteres) e confirme. Clique em **Redefinir Senha**.
7. Verifique:
   - A tela confirma a atualização com sucesso.
   - Nos logs do Tomcat (console do Eclipse ou `$CATALINA_HOME/logs/catalina.out`), aparece o registro da transação JDBC atômica (`BEGIN` → `COMMIT`).
   - Em http://localhost:8080/robotica/login (para coordenador) ou `/alterar-senha` (para estudante), a **nova senha** funciona e a senha antiga deixa de funcionar.

### 2. Teste de Rejeição de Link Já Utilizado (Uso Único)

1. Abra novamente no navegador exatamente o **mesmo link** utilizado no passo 5 acima.
2. O sistema deve bloquear a redefinição imediatamente e exibir a mensagem:
   > *"Este link de redefinição já foi utilizado e não pode ser usado novamente."*
3. No banco, confirme que o registro em `token_redefinicao_senha` está com `utilizado = TRUE` e armazena apenas `token_hash` (64 caracteres hexadecimais SHA-256, nunca o token em texto puro).

### 3. Teste de Rejeição de Link Expirado

1. Solicite um novo link em http://localhost:8080/robotica/esqueci-senha para uma conta ativa e copie o link recebido **sem utilizá-lo ainda**.
2. No PostgreSQL, force a expiração do token mais recente retrocedendo `data_expiracao`:

```bash
psql -U postgres -d portal_robotica -c \
  "UPDATE token_redefinicao_senha SET data_expiracao = CURRENT_TIMESTAMP - INTERVAL '1 minute' WHERE id = (SELECT MAX(id) FROM token_redefinicao_senha);"
```

3. Acesse o link copiado no navegador.
4. O sistema deve rejeitar o token e exibir a mensagem:
   > *"Este link de redefinição expirou. Solicite um novo link."*

### 4. Teste de Resposta Genérica para E-mail Inexistente ou Conta Inativa

1. Informe um e-mail não cadastrado (ex.: `nao.existe@ifms.edu.br`) ou de um usuário inativado em `/esqueci-senha`.
2. A tela exibe exatamente a **mesma mensagem genérica**, e **nenhum e-mail** é enviado.

---

## Roteiro de Testes — Transação JDBC Atômica (COMMIT e ROLLBACK)

A edição de atividades (`AtividadeDAO.atualizar`) atualiza a tabela `atividade` e recria os vínculos em `atividade_periodo` **dentro da mesma conexão e transação JDBC** (`setAutoCommit(false)`).

### 1. Cenário de Sucesso (`COMMIT`)

1. Faça login como coordenador ativo em http://localhost:8080/robotica/login.
2. Acesse **Gestão → Gerenciar Atividades** (`/admin/atividades?acao=listar`) e clique em **Editar** em qualquer atividade.
3. Altere o título/descrição e marque ou desmarque um período letivo (mantendo ao menos um selecionado).
4. **Deixe desmarcada** a caixa *"Simular falha"* e salve.
5. Verifique:
   - A aplicação exibe a mensagem de sucesso indicando **COMMIT atômico**.
   - Os dados da atividade e os períodos letivos aparecem atualizados na listagem.
   - No log do Tomcat, aparecem as entradas `[TRANSACAO JDBC] BEGIN ...` e `[TRANSACAO JDBC] COMMIT concluido com sucesso`.

### 2. Cenário de Falha (`ROLLBACK`)

1. Clique novamente em **Editar** na mesma atividade.
2. Altere o **Título** (por exemplo, adicione ` [TESTE ROLLBACK]`) e modifique os **Períodos Letivos** selecionados.
3. **Marque** a caixa *"Simular falha"* e clique em **Salvar**.
4. O DAO executa o `UPDATE atividade` e o `DELETE FROM atividade_periodo`, e então força uma violação de chave estrangeira inserindo `periodo_id = -1`, acionando `connection.rollback()`.
5. Verifique:
   - A aplicação exibe a mensagem de alerta confirmando que o **ROLLBACK** foi executado.
   - O formulário recarrega o estado persistido no banco: **nem o título alterado nem a remoção/troca de períodos foram gravados**.
   - Nos logs do Tomcat, é registrada a sequência:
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
