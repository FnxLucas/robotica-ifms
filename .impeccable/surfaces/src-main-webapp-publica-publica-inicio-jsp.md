---
version: 1
slug: "src-main-webapp-publica-publica-inicio-jsp"
primary_target: "src/main/webapp/publica/publica-inicio.jsp"
related_targets: ["src/main/webapp/css/tokens.css","src/main/webapp/shared/header.jsp","src/main/webapp/shared/footer.jsp"]
---

# Surface Brief: Portal da Robótica IFMS (Public Showcase & Core System)

- **Scope:** Public portal (`publica-inicio.jsp`, `publica-atividades.jsp`, `publica-atividade-detalhes.jsp`, `publica-conquistas.jsp`, `publica-estudantes.jsp`, `publica-sobre.jsp`), shared chrome (`shared/header.jsp`, `shared/footer.jsp`, `shared/head.jsp`, `css/tokens.css`), and auth/admin surfaces (`login.jsp`, `admin/*.jsp`).
- **Visitor Mode:** Persuade (public home/showcase) + Operate (filters, login, admin CRUD).
- **Audience & Job:** IFMS students, school community, and external partners exploring real robotics projects, workshops, awards, and team members; coordinators maintaining the database.
- **Constraints:** Preserve Java Servlet/JSP/JSTL routes, PostgreSQL data integrity (zero fabricated metrics), 4-language i18n (`pt_BR`, `en_US`, `es_ES`, `fr_FR`), IFMS green/red institutional tie, WCAG 2.1 AA contrast and keyboard accessibility.

## Direction contract

- **THESIS:** Replace generic AI card-grid school portals with an authentic Brazilian engineering lab specification sheet — "Caderno de Bancada & Folha Técnica" — where real IFMS robotics projects, semesters, students, and OBR records read like a crisp, authoritative laboratory ledger instead of floating SaaS cards.
- **OWN-WORLD:** Mineral-botanical uncoated drafting paper (`#EFF3F0`, tuned cooler from initial `#F4F3EE` to tie into IFMS green and clear `cream-palette`) and bright specification sheets (`#FAFCFB`), 1px mineral-stone drafting hairlines (`#C5D2CA`), committed IFMS forest green (`#0B5D3B`) owning the opening structural band and footer, IFMS crimson (`#B91C1C`) reserved strictly for primary action and management stamps, `Archivo` bold display headlines, `Source Sans 3` body, and `JetBrains Mono` strictly for real semesters (`2026/1`), dates, and record IDs.
- **STORY:** Within seconds a student or teacher sees this is a real, active IFMS Campus Campo Grande robotics laboratory, inspects the current featured project pulled directly from the database, scans real project/student/award counts, and clicks straight into active projects, workshops, or lab details.
- **FIRST VIEWPORT:** Crisp 64px sticky single-row drafting header (brand emblem + 5 links + language menu + Gestão button, collapsible on mobile), followed immediately by a full-bleed `#0B5D3B` institutional header band split asymmetrically (7 cols display `<h1>`, concise lead, red primary CTA `Explorar Atividades` + outlined `Conheça o Lab`; 5 cols live database specification plate for the latest real project), anchored directly into a flush ruled 3-column Specification Register Strip with real tabular counts (no floating cards).
- **FORM:** Caderno de Bancada & Folha Técnica, position 1 on the ordered grounded list (chosen via `model-pick` on the decision page), `seed:ff6f9186503ad42e`. Signature interaction: hairline-ruled project ledger rows whose background tints subtly on hover/focus while shifting the index arrow and highlighting semester tags cleanly, with `prefers-reduced-motion` respected.
- **FINISH:** unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance.
