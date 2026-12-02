# Redefinição de senha por e-mail

## Intenção

Permitir que estudantes e coordenadores ativos recuperem o acesso quando esquecerem a senha. A solicitação envia um link de uso único por e-mail; o destinatário define uma nova senha sem conhecer a senha anterior.

## Objetivos

- Disponibilizar páginas públicas para solicitar e concluir a redefinição.
- Responder de forma genérica, sem revelar se o e-mail ou perfil existe ou está ativo.
- Usar token aleatório de alta entropia, armazenar apenas seu SHA-256 hexadecimal e expirá-lo em 30 minutos.
- Atualizar a senha com o hash existente (jBCrypt) e consumir o token na mesma transação JDBC.
- Permitir testar o envio localmente pelo Mailpit em Docker Compose.

## Fora de escopo

- Troca autenticada da senha atual, já coberta por `/alterar-senha`.
- Limitação de taxa, recuperação de outros perfis, envio de produção ou troca de senha além da regra existente de mínimo 6 caracteres.
- Traduções EN/ES/FR nesta tarefa; serão tratadas pelo cartão de internacionalização.

## Restrições e contexto existente

- Aplicação Java com Servlet 4 (`javax.servlet`), Tomcat 9, JSP/JSTL e PostgreSQL.
- `token_redefinicao_senha` já existe em `db/migracao_n2.sql` e `db/init.sql`, com tipo de usuário, usuário, hash, validade e indicador de uso. Nenhuma alteração de schema é necessária.
- `EstudanteDAO` e `CoordenadorDAO` já localizam contas por e-mail e atualizam hashes; contas inativas precisam ser rejeitadas.
- `publica/publica-senhas.jsp` já aponta para `/esqueci-senha`.
- O remetente e a URL pública serão configuráveis. Compose local usará Mailpit por SMTP interno e `APP_BASE_URL` apontando para `http://localhost:8080`.
- Implementação de e-mail: Jakarta Mail 2.1 com Eclipse Angus como provider compatível. Mailpit local usa SMTP 1025 sem autenticação e painel web 8025.

## Abordagens consideradas

1. **Serviços e páginas dedicados (escolhida por recomendação):** `EsqueciSenhaServlet`, `RedefinirSenhaServlet` e duas JSPs públicas. Separa o fluxo de recuperação da alteração autenticada e corresponde às rotas/arquivos descritos no cartão.
2. **Ampliar o fluxo existente de senhas:** colocar recuperação no handler e página de alteração atual. Isso mistura credenciais conhecidas com token público e cria ramificações extras nos componentes existentes.

Foi adotada a abordagem 1 por preservar a separação entre os dois fluxos e se encaixar no link já exposto pela página de senhas.

## Comportamento e segurança

1. GET `/esqueci-senha` mostra formulário para perfil (estudante ou coordenador) e e-mail. POST valida os campos, procura conta do perfil solicitado e, somente se ativa, gera um token de 32 bytes via `SecureRandom`, codifica em Base64 URL-safe sem padding, guarda SHA-256 hexadecimal e envia um link construído com `APP_BASE_URL` (nunca com o cabeçalho Host da requisição).
2. Para qualquer solicitação válida, a resposta visível é igual, exista ou não conta ativa. Falha do envio não deve revelar a existência da conta; o token recém-criado deve ser invalidado se o SMTP falhar.
3. GET `/redefinir-senha` recebe tipo e token, valida estrutura e consulta a validade antes de mostrar o formulário. POST recebe token, perfil e novas senhas iguais, respeita o mínimo de 6 caracteres e calcula o hash de senha com `SenhaUtil`.
4. `TokenRedefinicaoDAO` consome o token e altera senha em uma conexão/transação: bloqueia a linha elegível (`FOR UPDATE`), confirma expiração, atualiza a conta ativa do tipo e ID, marca o token como utilizado com condição adicional de não utilizado e confirma a transação. Qualquer falha reverte tudo. Tokens expirados, já usados ou ligados a conta inativa são recusados.
5. O token bruto existe apenas no link enviado; o banco recebe apenas seu SHA-256. As mensagens do e-mail e formulários usarão as chaves de mensagens do bundle português atual, com futuras traduções no cartão 12.

## Decisões ainda para o implementador

- Escolher remetente padrão de desenvolvimento e nomes exatos das variáveis SMTP, documentando-os no Compose.
- Criar uma abstração pequena para envio de e-mail e testar com Mailpit, mantendo a configuração SMTP independente do código.
- Preservar os padrões visuais atuais dos formulários públicos e incluir navegação de retorno ao login/senhas.

## Referências técnicas

- [Jakarta Mail 2.1](https://jakarta.ee/specifications/mail/2.1/)
- [Eclipse Angus Mail](https://github.com/eclipse-ee4j/angus-mail)
- [Mailpit SMTP](https://mailpit.axllent.org/docs/configuration/smtp/)
- [Mailpit em Docker](https://mailpit.axllent.org/docs/install/docker/)
