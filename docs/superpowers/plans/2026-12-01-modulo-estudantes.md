# Módulo de Estudantes Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Completar o cadastro e a gestão de estudantes com e-mail `@estudantes.ifms.edu.br`, senha inicial BCrypt, edição e inativação/reativação sem apagar participações.

**Architecture:** Estender os DAOs, servlet e JSPs existentes seguindo `CoordenadorDAO`/`CoordenadorControle`. Usar `ativo` para inativação lógica; não executar `DELETE` de estudantes; filtrar inativos no diretório público. Acrescentar as chaves de interface nos quatro arquivos de idioma já existentes.

**Tech Stack:** Java 11/Servlet API, JDBC/PostgreSQL, JSP/JSTL, BCrypt via `SenhaUtil`, Maven WAR.

**Spec:** `docs/superpowers/specs/2026-12-01-estudantes-design.md`

## Global Constraints

- Aceitar somente endereços terminados em `@estudantes.ifms.edu.br`, normalizados com trim e minúsculas.
- Respeitar limites PostgreSQL: nome até 150 caracteres, e-mail até 254 e foto até 500.
- Guardar senhas apenas via `SenhaUtil.gerarHash`; senha inicial com pelo menos 6 caracteres.
- Inativar e reativar por `UPDATE estudante.ativo`; manter a linha e participações.
- Não ampliar escopo para redefinição por token, relatório ou autenticação de estudantes.
- Preservar as alterações locais existentes em `Dockerfile`; não modificar esse arquivo.
- Não adicionar nem executar testes automatizados sem solicitação; verificar compilação/empacotamento Maven.

## Review Focus

- E-mail em caixa diferente ou com espaços — normalizar antes de validar e persistir.
- E-mail de outro domínio ou formato inválido — rejeitar no servidor e redisplay com mensagem localizada.
- E-mail repetido em um estudante ativo ou inativo — rejeitar, exceto o próprio ID durante edição.
- Cadastro de estudante legado sem credenciais — permitir completar e-mail e hash antes da migração final.
- Inativação de estudante com participações — manter vínculos no banco e ocultar perfil inativo do diretório público.

---

### Task 1: Persistência segura de estudantes

**Files:**
- Modify: `src/main/java/robotica/ifms/dao/EstudanteDAO.java`

**Interfaces:**
- Produces: `List<Estudante> listarTodos()`, `Estudante buscarPorId(Long id)`, `boolean emailExiste(String email, Long ignorarId)`, `Estudante salvar(Estudante estudante)`, `boolean atualizar(Estudante estudante, String senhaHashSeFaltante)`, `boolean alterarStatusAtivo(Long id, boolean ativo)`, `List<Estudante> listarTodosComParticipacoes()`.
- Uses: `PostgreSQLConnectionFactory`, `SenhaUtil` remains in the controller.

- [x] Carregar e mapear `email` e `ativo` nas consultas de listagem/edição; não incluir hash na listagem.
- [x] Implementar verificação de e-mail sem diferenciar caixa/espaços e sem conflito quando o ID próprio é ignorado.
- [x] Inserir estudante com e-mail, hash BCrypt recebido, e `ativo = TRUE`.
- [x] Atualizar perfil com parâmetro opcional `senhaHashSeFaltante`; usar `COALESCE(senha_hash, ?)` para preencher só hashes legados ausentes, sem substituir senha existente; retornar `false` se ID não encontrado.
- [x] Alterar status com `UPDATE`; não usar `DELETE`.
- [x] Filtrar `e.ativo = TRUE` na consulta do diretório público que carrega participações.
- [x] Fazer revisão manual das queries para confirmar preservação de vínculos e nomes de colunas.

### Task 2: Fluxos administrativos e validações

**Files:**
- Modify: `src/main/java/robotica/ifms/web/EstudanteControle.java`

**Interfaces:**
- Consumes: os métodos de `EstudanteDAO` definidos na Task 1 e `SenhaUtil.gerarHash(String senha)`.
- Produces: ações `listar`, `novo`, `inserir`, `editar`, `atualizar` e `alterarStatus` em `/admin/estudantes`.

- [x] Adicionar rotas GET para listar/abrir formulários e POST para inserir/atualizar/alterar status; rejeitar alteração por GET.
- [x] Validar nome obrigatório, formato do endereço e domínio `@estudantes.ifms.edu.br`; normalizar endereço em minúsculas.
- [x] Validar limites de nome (150), e-mail (254) e foto (500) conforme `db/init.sql`.
- [x] No cadastro, validar senha inicial mínima de 6 caracteres, gerar BCrypt e salvar.
- [x] Na edição, consultar o estudante atual; exigir senha inicial somente se o hash estiver ausente, gerar BCrypt nesse caso e limpar o hash do objeto antes de encaminhá-lo ao JSP.
- [x] Passar `senhaHashSeFaltante` ao DAO (ou `null` quando o hash atual já existe) para impedir que o formulário substitua senha existente.
- [x] Tratar e-mail duplicado, ID inválido/inexistente, edição e mensagens de sucesso/erro com redisplay seguro.
- [x] Confirmar por revisão que o código nunca coloca senha em texto puro em modelo, query string ou mensagem.

### Task 3: Telas de cadastro, edição e status

**Files:**
- Modify: `src/main/webapp/admin/admin-listar-estudantes.jsp`
- Modify: `src/main/webapp/admin/admin-novo-estudante.jsp`

**Interfaces:**
- Consumes: `listaEstudantes`, `estudante`, `modoEdicao`, `exigirSenhaInicial`, `mensagemErro` e `mensagemSucesso` preparados pela Task 2.
- Produces: forms POST para inserir, atualizar e alterar status.

- [x] Mostrar e-mail e status na listagem; distinguir visualmente registros inativos.
- [x] Trocar a exclusão física por formulário POST de inativar/reativar.
- [x] Adaptar o formulário existente para cadastro/edição, mantendo valores preenchidos e ocultando senha de estudantes já credenciados.
- [x] Exigir senha no cadastro e em edição de legado sem hash; nunca renderizar hash.
- [x] Usar `<c:out>` nos valores dinâmicos e chaves JSTL para textos/mensagens.
- [x] Revisar manualmente os forms, método HTTP, escapes JSTL e variações de modo edição.

### Task 4: Textos e validação de build

**Files:**
- Modify: `src/main/resources/resources/message_pt_BR.properties`
- Modify: `src/main/resources/resources/message_en_US.properties`
- Modify: `src/main/resources/resources/message_es_ES.properties`
- Modify: `src/main/resources/resources/message_fr_FR.properties`
- Modify: `db/init.sql` (alinhar e-mail demonstrativo ao domínio aprovado)
- No change: `src/main/java/robotica/ifms/web/EstudantePublicoServlet.java` (a filtragem ocorre no DAO)

**Interfaces:**
- Consumes: chaves referenciadas pelas telas e pelo servlet.
- Produces: mensagens localizadas para rótulos de e-mail/status, editar/inativar/reativar, validações e feedback.

- [x] Adicionar traduções para as novas chaves em PT, EN, ES e FR sem duplicar chaves existentes.
- [x] Comparar os conjuntos de chaves dos quatro arquivos para detectar omissões.
- [ ] Executar `mvn -B -q -DskipTests package` e confirmar saída com código 0. **Pendente:** `mvn` não está disponível no ambiente; o acesso à API do Docker foi negado.
- [x] Rever `git diff --check` e `git status --short`; confirmar que `Dockerfile` manteve a alteração preexistente sem novas mudanças.
