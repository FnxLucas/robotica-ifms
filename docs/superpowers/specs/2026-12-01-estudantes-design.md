# Módulo de Estudantes — desenho curto

## Intenção e resultado

Completar a gestão administrativa de estudantes da tarefa 04: cadastrar e-mail institucional e senha inicial BCrypt, consultar e editar dados, e inativar/reativar sem apagar participações históricas.

## Abordagens

- **Adaptar as telas e o fluxo atuais (escolhida):** estender o CRUD existente e seguir o padrão do módulo de Coordenadores. Mantém URLs e aparência conhecidas, com menos duplicação.
- **Separar cadastro e edição em páginas distintas:** explicita cada fluxo, mas duplica telas e regras para operações equivalentes.

## Escopo e regras

- Domínio permitido: `@estudantes.ifms.edu.br`, informado pelo responsável. Normalizar espaços e caixa antes de validar e garantir unicidade sem diferenciar caixa.
- O registro demonstrativo em `db/init.sql` deve usar o mesmo domínio para que também possa ser editado pelo formulário.
- Cadastro exige nome, e-mail institucional e senha inicial; armazenar a senha somente com `SenhaUtil.gerarHash` e limite mínimo de 6 caracteres, seguindo Coordenadores.
- Respeitar os limites existentes no esquema: nome até 150 caracteres, e-mail até 254 e foto até 500.
- Edição atualiza nome, e-mail, minibio e foto. Não altera uma senha existente; se o estudante legado não tiver e-mail/hash, exigir e-mail e senha para permitir completar o cadastro e satisfazer `db/migracao_n2_finalizar.sql`.
- Listagem administrativa mostra e-mail e status, incluindo registros inativos. Ações de inativar/reativar usam POST e atualização de `ativo`; remoção física deixa de ser oferecida.
- Inativação não apaga a linha do estudante nem suas participações. Ocultar estudantes inativos do diretório público, mantendo-os vinculados aos registros de atividades.
- Mensagens e campos novos seguem as chaves existentes nos quatro arquivos de idioma, alinhando a tarefa com a estrutura atual do portal.

## Fora de escopo e restrições

- Não implementar esqueci/redefinir senha por token (tarefa 08), relatório (tarefa 10), nem novos fluxos de autenticação de estudantes.
- Não alterar os scripts de migração: `db/migracao_n2.sql` já cria e-mail, hash e status; `db/migracao_n2_finalizar.sql` torna credenciais obrigatórias após o preenchimento. `db/init.sql` só ajusta o domínio do dado demonstrativo.
- Não remover participações ou conquistas ao inativar um estudante. Não armazenar senha em texto puro.
- O cartão fornece o requisito funcional; os scripts N2, `SenhaUtil` e o CRUD de Coordenadores são as referências técnicas do projeto.

## Arquivos previstos

`EstudanteDAO.java`, `EstudanteControle.java`, `admin-listar-estudantes.jsp`, `admin-novo-estudante.jsp`, `EstudantePublicoServlet.java`/consulta pública no DAO, e `message_pt_BR.properties`, `message_en_US.properties`, `message_es_ES.properties`, `message_fr_FR.properties`.
