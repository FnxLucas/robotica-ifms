# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

- **Primary users:** Estudantes do IFMS (ensino técnico integrado e superior em TSI) e comunidade escolar/externa (escolas públicas parceiras, famílias e visitantes) acessando em desktop ou celular para conhecer o laboratório, descobrir projetos, oficinas e premiações, e acompanhar a equipe envolvida.
- **Secondary users:** Coordenadores docentes e bolsistas gestores utilizando a área administrativa autenticada para cadastrar e manter estudantes, atividades e participações.

## Product Purpose

Apresentar de forma pública, transparente e convidativa o trabalho real do Laboratório de Robótica do IFMS Campus Campo Grande — conectando projetos de ensino/pesquisa/extensão, oficinas comunitárias, premiações na OBR e os estudantes que constroem esses projetos — enquanto oferece um painel administrativo simples para manter o acervo atualizado.

## Positioning

Acervo vivo e vitrine institucional de um laboratório público real de robótica (IFMS Campus Campo Grande), estruturado em torno de projetos verificáveis (como Negrótica PICTEC/IFB, oficinas de Arduino em escolas públicas e participação na OBR) e da relação direta entre atividades, períodos letivos, coordenação docente e estudantes participantes.

## Operating Context

- Aplicação web server-rendered em Java Servlets + JSP + JSTL + PostgreSQL rodando em Apache Tomcat 9 via Docker Compose (`http://localhost:8080`).
- Uso frequente em ambientes iluminados de campus, salas de aula, laboratórios e celulares de estudantes e visitantes.
- Rotas públicas (`/inicio`, `/sobre`, `/atividades`, `/atividade-detalhes`, `/conquistas`, `/estudantes`) e rotas autenticadas de gestão (`/login`, `/admin/estudantes`, `/admin/atividades`, `/admin/participacoes`).

## Capabilities and Constraints

- Preservar integralmente a arquitetura Java Servlet / JSP / JSTL, as rotas existentes e o funcionamento com PostgreSQL.
- Preservar o sistema de internacionalização em 4 idiomas (`pt_BR`, `en_US`, `es_ES`, `fr_FR`) via `I18nControle` e `message_*.properties`.
- Usar dados reais do banco de dados sem fabricar métricas ou destaques fictícios.

## Brand Commitments

- **Nome institucional:** Portal da Robótica — IFMS Campus Campo Grande.
- **Vínculo institucional IFMS:** Manter referência clara às cores institucionais do IFMS (verde institucional e acento vermelho) de forma autoral e de alto nível, eliminando a aparência genérica de template gerado por IA.
- **Presença oficial:** Instagram `@robotican.cg` e e-mail `robotica.cg@ifms.edu.br`, campus localizado na R. Taquari, Campo Grande - MS.

## Evidence on Hand

- Banco inicial real em `db/init.sql` com 2 coordenadores (`Fábio Luiz Faria da Silva`, `Rodrigo Cardoso`), 6 atividades reais (`Negrótica — Edital IFB`, `Manutenção & Oficinas 2026`, `Negrótica OBR 2026`, `Robótica nas Escolas Públicas`, `Oficina de Robótica com Arduino`, `OBR 2025 — Equipe Robótica`), 4 períodos letivos (`2025/1` a `2026/2`), 1 estudante cadastrado com 6 participações e 2 conquistas reais (`2º Lugar na OBR Estadual — Modalidade Artística` e `Destaque em Inovação Tecnológica`).
- **Ausências declaradas:** Não há fotografias locais do laboratório ou dos robôs no repositório ainda; fotos de estudantes são opcionais via URL cadastrada no banco. Não fabricar fotos falsas de alunos ou métricas inventadas.

## Product Principles

- **Autenticidade institucional acima de clichês:** Parecer um laboratório real de engenharia e educação pública, nunca um template SaaS genérico.
- **Clareza e acesso rápido às entregas reais:** Projetos, oficinas, conquistas e equipe devem ser fáceis de escanear no primeiro acesso.
- **Honestidade de dados:** Mostrar apenas dados reais vindos do banco e estados vazios honestos quando não houver registros.
- **Inclusão e legibilidade em qualquer dispositivo:** Alto contraste (WCAG AA), navegação por teclado, 4 idiomas consistentes e boa experiência em telas de celular.

## Accessibility & Inclusion

- Conformidade com WCAG 2.1 AA (contraste mínimo 4.5:1 para texto normal, hierarquia semântica de títulos, foco visível em teclado, `prefers-reduced-motion` e suporte consistente a 4 idiomas).
