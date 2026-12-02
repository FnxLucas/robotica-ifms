# Proposta de Evolução — Portal do Laboratório de Robótica (IFMS Campus Campo Grande)

> Material estruturado para o slide **"Como o portal pode evoluir?"** na apresentação da N2.

## 1. Visão Geral da Evolução

Após a consolidação da **N1** (portal público institucional, internacionalização em 4 idiomas e cadastros base) e da **N2** (pool de conexões JNDI/Tomcat, segurança com BCrypt, controle de acesso por sessão validado em banco, inativação lógica, transações JDBC atômicas e gerenciamento de senhas), o portal está pronto para evoluir para uma plataforma completa de gestão acadêmica e transparência do laboratório.

---

## 2. Eixos de Evolução Propostos

### 2.1 Área do Estudante (Autoatendimento)
- **Autenticação para Estudantes**: aproveitar a estrutura já criada na N2 (`email`, `senha_hash`, `ativo`) para permitir que estudantes acessem um painel próprio.
- **Portfólio e Edição de Perfil**: permitir que o estudante atualize sua minibio, foto, links (GitHub, Lattes, LinkedIn) e acompanhe suas participações e conquistas.
- **Emissão de Declarações/Certificados em PDF**: geração automática de comprovantes de participação em oficinas, projetos e competições com QR Code de validação pública.

### 2.2 Gestão Operacional do Laboratório (Inventário & Kits)
- **Controle de Equipamentos e Kits de Robótica**: cadastro de kits Arduino, ESP32, sensores, baterias e bancadas, com histórico de empréstimo para estudantes e projetos.
- **Diário de Bordo e Galeria Multimídia**: upload seguro de fotos, vídeos, esquemáticos e links de repositórios Git vinculados a cada atividade (armazenamento em objeto/S3 ou volume dedicado).

### 2.3 Segurança, Auditoria e Governança
- **Trilha de Auditoria (`audit_log`)**: registro automático de quem criou, editou, inativou ou reativou coordenadores, estudantes e atividades (data/hora, ator e ação).
- **Proteção CSRF e Rate Limiting**: inclusão de tokens anti-CSRF em todos os formulários administrativos e limitação de tentativas no login e na alteração/redefinição de senhas.
- **Integração com SSO Institucional (OAuth2 / OIDC)**: login unificado com contas institucionais `@ifms.edu.br` e `@estudante.ifms.edu.br`.

### 2.4 Experiência do Usuário, Busca e Indicadores
- **Busca Full-Text e Filtros Combinados**: pesquisa por palavra-chave em títulos, descrições, estudantes e conquistas usando índices `GIN/tsvector` do PostgreSQL.
- **Painel Analítico (Dashboard)**: gráficos de evolução de projetos por período letivo, taxa de conclusão, distribuição por tipo de atividade e conquistas por ano.
- **API REST Pública (OpenAPI 3.1)**: exposição somente leitura de atividades, conquistas e estatísticas para consumo por outros sistemas do IFMS ou aplicativos móveis.

### 2.5 Qualidade, DevOps e Observabilidade
- **Testes Automatizados e CI/CD**: suíte JUnit 5 + Testcontainers (PostgreSQL) executada em GitHub Actions a cada Pull Request, validando transações, DAOs e regras de segurança.
- **Migrações Versionadas**: adoção de Flyway ou Liquibase para aplicar scripts SQL de forma versionada e rastreável entre ambientes.
- **Monitoramento do Pool JNDI e Saúde**: endpoint `/health` verificando conectividade com o `DataSource` e métricas JMX do pool DBCP2 no Tomcat.

---

## 3. Resumo para Slide (Tópicos Curtos)

1. **Painel do Estudante & Certificados PDF** — autoatendimento aproveitando credenciais BCrypt já prontas na N2 + QR Code de validação.
2. **Inventário de Kits & Galeria de Projetos** — controle de empréstimo de hardware (Arduino/sensores) e evidências visuais das atividades.
3. **Auditoria, Anti-CSRF e SSO IFMS** — trilha de alterações administrativas e login integrado com contas institucionais.
4. **Dashboard Analítico & API REST** — indicadores por período letivo e dados abertos para integração com o campus.
5. **CI/CD, Flyway e Testes Automatizados** — evolução contínua com migrações versionadas e validação automática a cada commit.
