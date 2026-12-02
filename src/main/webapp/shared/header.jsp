<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<a class="lab-skip-link" href="#main-content">
	<fmt:message key="nav.skip" />
</a>

<header class="lab-header">
	<nav class="navbar navbar-expand-lg lab-navbar" aria-label="<fmt:message key='nav.principal' />">
		<div class="container">
			<a class="lab-brand" href="${pageContext.request.contextPath}/inicio">
				<span class="lab-brand-mark" aria-hidden="true">
					<svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="square">
						<rect x="4" y="4" width="16" height="16" rx="1"/>
						<path d="M9 1v3M15 1v3M9 20v3M15 20v3M1 9h3M1 15h3M20 9h3M20 15h3"/>
						<rect x="9" y="9" width="6" height="6" fill="currentColor" stroke="none"/>
					</svg>
				</span>
				<span>
					<span class="lab-brand-title"><fmt:message key="app.nome" /></span>
					<span class="lab-brand-campus">IFMS CG</span>
				</span>
			</a>

			<button class="lab-toggler d-lg-none" type="button" data-bs-toggle="collapse" data-bs-target="#labNavbarMenu" aria-controls="labNavbarMenu" aria-expanded="false" aria-label="<fmt:message key='nav.menu' />">
				<i class="fa-solid fa-bars" aria-hidden="true"></i>
			</button>

			<div class="collapse navbar-collapse" id="labNavbarMenu">
				<ul class="lab-nav-list mx-lg-auto">
					<li>
						<a class="lab-nav-link ${param.pagina == 'inicio' ? 'active' : ''}" href="${pageContext.request.contextPath}/inicio" ${param.pagina == 'inicio' ? 'aria-current="page"' : ''}>
							<fmt:message key="nav.inicio" />
						</a>
					</li>
					<li>
						<a class="lab-nav-link ${param.pagina == 'sobre' ? 'active' : ''}" href="${pageContext.request.contextPath}/sobre" ${param.pagina == 'sobre' ? 'aria-current="page"' : ''}>
							<fmt:message key="nav.sobre" />
						</a>
					</li>
					<li>
						<a class="lab-nav-link ${param.pagina == 'atividades' ? 'active' : ''}" href="${pageContext.request.contextPath}/atividades" ${param.pagina == 'atividades' ? 'aria-current="page"' : ''}>
							<fmt:message key="nav.atividades" />
						</a>
					</li>
					<li>
						<a class="lab-nav-link ${param.pagina == 'conquistas' ? 'active' : ''}" href="${pageContext.request.contextPath}/conquistas" ${param.pagina == 'conquistas' ? 'aria-current="page"' : ''}>
							<fmt:message key="nav.conquistas" />
						</a>
					</li>
					<li>
						<a class="lab-nav-link ${param.pagina == 'estudantes' ? 'active' : ''}" href="${pageContext.request.contextPath}/estudantes" ${param.pagina == 'estudantes' ? 'aria-current="page"' : ''}>
							<fmt:message key="nav.estudantes" />
						</a>
					</li>
				</ul>

				<div class="lab-nav-actions d-flex align-items-center gap-2 flex-wrap">
					<div class="dropdown">
						<button class="lab-lang-btn dropdown-toggle" type="button" id="langDropdown" data-bs-toggle="dropdown" aria-expanded="false" aria-label="<fmt:message key='nav.idioma' />">
							<i class="fa-solid fa-globe" aria-hidden="true"></i>
							<span>
								<c:choose>
									<c:when test="${sessionScope.currentLocale == 'en_US'}">EN</c:when>
									<c:when test="${sessionScope.currentLocale == 'es_ES'}">ES</c:when>
									<c:when test="${sessionScope.currentLocale == 'fr_FR'}">FR</c:when>
									<c:otherwise>PT</c:otherwise>
								</c:choose>
							</span>
						</button>
						<ul class="dropdown-menu dropdown-menu-end lab-dropdown-menu" aria-labelledby="langDropdown">
							<li>
								<a class="dropdown-item ${sessionScope.currentLocale == null || sessionScope.currentLocale == 'pt_BR' ? 'active-lang' : ''}" href="${pageContext.request.contextPath}/I18nControle?lingua=pt_BR">
									<span class="lab-mono">PT</span> <fmt:message key="nav.idioma.pt" />
								</a>
							</li>
							<li>
								<a class="dropdown-item ${sessionScope.currentLocale == 'en_US' ? 'active-lang' : ''}" href="${pageContext.request.contextPath}/I18nControle?lingua=en_US">
									<span class="lab-mono">EN</span> <fmt:message key="nav.idioma.en" />
								</a>
							</li>
							<li>
								<a class="dropdown-item ${sessionScope.currentLocale == 'es_ES' ? 'active-lang' : ''}" href="${pageContext.request.contextPath}/I18nControle?lingua=es_ES">
									<span class="lab-mono">ES</span> <fmt:message key="nav.idioma.es" />
								</a>
							</li>
							<li>
								<a class="dropdown-item ${sessionScope.currentLocale == 'fr_FR' ? 'active-lang' : ''}" href="${pageContext.request.contextPath}/I18nControle?lingua=fr_FR">
									<span class="lab-mono">FR</span> <fmt:message key="nav.idioma.fr" />
								</a>
							</li>
						</ul>
					</div>

					<c:choose>
						<c:when test="${not empty sessionScope.coordenadorLogado}">
							<div class="btn-group">
								<a href="${pageContext.request.contextPath}/admin/atividades?acao=listar" class="lab-btn lab-btn-crimson lab-btn-sm lab-btn-split-left">
									<i class="fa-solid fa-lock-open" aria-hidden="true"></i>
									<span><fmt:message key="nav.admin" /></span>
								</a>
								<button type="button" class="lab-btn lab-btn-crimson lab-btn-sm lab-btn-split-right dropdown-toggle dropdown-toggle-split" data-bs-toggle="dropdown" aria-expanded="false" aria-label="<fmt:message key='admin.area' />">
									<span class="visually-hidden"><fmt:message key="admin.area" /></span>
								</button>
								<ul class="dropdown-menu dropdown-menu-end lab-dropdown-menu">
									<li class="dropdown-header small fw-bold" style="color: var(--ink-secondary);">
										<i class="fa-solid fa-user-shield me-1" style="color: var(--ifms-green);" aria-hidden="true"></i>
										<c:out value="${sessionScope.coordenadorLogado.nome}" />
									</li>
									<li><hr class="dropdown-divider"></li>
									<li>
										<a class="dropdown-item" href="${pageContext.request.contextPath}/admin/coordenadores?acao=listar">
											<i class="fa-solid fa-user-tie" aria-hidden="true"></i>
											<span><fmt:message key="nav.admin.coordenadores" /></span>
										</a>
									</li>
									<li>
										<a class="dropdown-item" href="${pageContext.request.contextPath}/admin/estudantes?acao=listar">
											<i class="fa-solid fa-users" aria-hidden="true"></i>
											<span><fmt:message key="nav.admin.estudantes" /></span>
										</a>
									</li>
									<li>
										<a class="dropdown-item" href="${pageContext.request.contextPath}/admin/atividades?acao=listar">
											<i class="fa-solid fa-list-check" aria-hidden="true"></i>
											<span><fmt:message key="nav.admin.atividades" /></span>
										</a>
									</li>
									<li>
										<a class="dropdown-item" href="${pageContext.request.contextPath}/admin/participacoes?acao=listar">
											<i class="fa-solid fa-handshake" aria-hidden="true"></i>
											<span><fmt:message key="nav.admin.participacoes" /></span>
										</a>
									</li>
									<li>
										<a class="dropdown-item" href="${pageContext.request.contextPath}/admin/conquistas">
											<i class="fa-solid fa-trophy" aria-hidden="true"></i>
											<span><fmt:message key="nav.admin.conquistas" /></span>
										</a>
									</li>
									<li>
										<a class="dropdown-item" href="${pageContext.request.contextPath}/admin/relatorio-periodo">
											<i class="fa-solid fa-file-lines" aria-hidden="true"></i>
											<span><fmt:message key="nav.admin.relatorio" /></span>
										</a>
									</li>
									<li><hr class="dropdown-divider"></li>
									<li>
										<a class="dropdown-item fw-bold" style="color: var(--ifms-red-deep);" href="${pageContext.request.contextPath}/login?acao=logout">
											<i class="fa-solid fa-right-from-bracket" aria-hidden="true"></i>
											<span><fmt:message key="nav.admin.sair" /></span>
										</a>
									</li>
								</ul>
							</div>
						</c:when>
						<c:otherwise>
							<a href="${pageContext.request.contextPath}/login" class="lab-btn lab-btn-crimson lab-btn-sm">
								<i class="fa-solid fa-lock" aria-hidden="true"></i>
								<span><fmt:message key="nav.admin" /></span>
							</a>
						</c:otherwise>
					</c:choose>
				</div>
			</div>
		</div>
	</nav>
</header>
