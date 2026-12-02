<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html>
<html lang="${fn:replace(sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR', '_', '-')}">
<head>
	<jsp:include page="/shared/head.jsp" />
	<title><fmt:message key="app.nome" /> — <fmt:message key="app.instituicao" /></title>
</head>
<body>

	<jsp:include page="/shared/header.jsp">
		<jsp:param name="pagina" value="inicio" />
	</jsp:include>

	<main id="main-content" class="main-content">
		<section class="lab-band-hero">
			<div class="container">
				<div class="row align-items-center gy-4 gx-lg-5">
					<div class="col-lg-7">
						<h1><fmt:message key="inicio.titulo" /></h1>
						<p class="lab-hero-lead"><fmt:message key="inicio.subtitulo" /></p>
						<div class="d-flex align-items-center gap-3 flex-wrap">
							<a href="${pageContext.request.contextPath}/atividades" class="lab-btn lab-btn-crimson">
								<i class="fa-solid fa-compass" aria-hidden="true"></i>
								<span><fmt:message key="inicio.btn.explorar" /></span>
							</a>
							<a href="${pageContext.request.contextPath}/sobre" class="lab-btn lab-btn-outline-inverse">
								<span><fmt:message key="inicio.btn.sobre" /></span>
								<i class="fa-solid fa-arrow-right" aria-hidden="true"></i>
							</a>
						</div>
					</div>

					<c:if test="${not empty destaques}">
						<c:set var="principal" value="${destaques[0]}" />
						<div class="col-lg-5">
							<aside class="lab-dossier-plate" aria-label="<fmt:message key='inicio.destaque.badge' />">
								<div class="lab-dossier-head">
									<span class="lab-dossier-label">
										<span class="lab-live-dot" aria-hidden="true"></span>
										<fmt:message key="inicio.destaque.badge" />
									</span>
									<c:if test="${not empty principal.periodos}">
										<span class="lab-stamp lab-stamp-period">
											<c:out value="${principal.periodos[0].rotulo}" />
										</span>
									</c:if>
								</div>

								<h2 class="lab-dossier-title">
									<c:out value="${principal.titulo}" />
								</h2>
								<div class="d-flex flex-wrap gap-2 mb-3">
									<span class="lab-stamp lab-stamp-type"><c:out value="${principal.tipo}" /></span>
									<span class="lab-stamp ${principal.situacao == 'Concluída' ? 'lab-stamp-concluida' : (principal.situacao == 'Em andamento' ? 'lab-stamp-andamento' : 'lab-stamp-planejada')}">
										<c:out value="${principal.situacao}" />
									</span>
								</div>
								<p class="lab-dossier-desc">
									<c:out value="${principal.descricao}" />
								</p>

								<div class="lab-dossier-foot">
									<c:if test="${not empty principal.coordenador}">
										<span class="small" style="color: var(--ink-secondary);">
											<c:out value="${principal.coordenador.nome}" />
										</span>
									</c:if>
									<a href="${pageContext.request.contextPath}/atividade-detalhes?id=${principal.id}" class="lab-btn lab-btn-primary lab-btn-sm">
										<span><fmt:message key="btn.detalhes" /></span>
										<i class="fa-solid fa-arrow-right" aria-hidden="true"></i>
									</a>
								</div>
							</aside>
						</div>
					</c:if>
				</div>
			</div>
		</section>

		<section class="lab-register-strip" aria-label="<fmt:message key='app.nome' />">
			<div class="container">
				<div class="lab-register-grid">
					<div class="lab-register-cell">
						<span class="lab-register-label"><fmt:message key="inicio.stats.projetos.ativos" /></span>
						<span class="lab-register-value"><c:out value="${totalAtividades}" /></span>
					</div>
					<div class="lab-register-cell">
						<span class="lab-register-label"><fmt:message key="inicio.stats.estudantes.envolvidos" /></span>
						<span class="lab-register-value"><c:out value="${totalEstudantes}" /></span>
					</div>
					<div class="lab-register-cell">
						<span class="lab-register-label"><fmt:message key="inicio.stats.premiacoes" /></span>
						<span class="lab-register-value"><c:out value="${totalConquistas}" /></span>
					</div>
				</div>
			</div>
		</section>

		<section class="lab-section">
			<div class="container">
				<div class="lab-section-head">
					<div>
						<h2><fmt:message key="inicio.secao.atividades.titulo" /></h2>
						<p class="lab-section-sub"><fmt:message key="inicio.destaques.subtitulo" /></p>
					</div>
					<a href="${pageContext.request.contextPath}/atividades" class="lab-btn lab-btn-outline lab-btn-sm">
						<span><fmt:message key="inicio.ver.todas" /></span>
						<i class="fa-solid fa-arrow-right" aria-hidden="true"></i>
					</a>
				</div>

				<c:choose>
					<c:when test="${empty destaques}">
						<div class="lab-empty">
							<p class="m-0"><fmt:message key="atividades.nenhuma" /></p>
						</div>
					</c:when>
					<c:otherwise>
						<div class="lab-ledger">
							<c:forEach var="ativ" items="${destaques}" varStatus="st">
								<article class="lab-ledger-row">
									<div class="lab-ledger-index">
										<c:out value="${st.count < 10 ? '0' : ''}${st.count}" />
									</div>

									<div>
										<h3 class="lab-ledger-title">
											<a href="${pageContext.request.contextPath}/atividade-detalhes?id=${ativ.id}">
												<c:out value="${ativ.titulo}" />
											</a>
										</h3>
										<div class="d-flex flex-wrap gap-2">
											<span class="lab-stamp lab-stamp-type"><c:out value="${ativ.tipo}" /></span>
											<span class="lab-stamp ${ativ.situacao == 'Concluída' ? 'lab-stamp-concluida' : (ativ.situacao == 'Em andamento' ? 'lab-stamp-andamento' : 'lab-stamp-planejada')}">
												<c:out value="${ativ.situacao}" />
											</span>
										</div>
									</div>

									<div>
										<p class="lab-ledger-desc"><c:out value="${ativ.descricao}" /></p>
										<c:if test="${not empty ativ.periodos}">
											<div class="lab-ledger-meta">
												<c:forEach var="p" items="${ativ.periodos}">
													<span class="lab-stamp lab-stamp-period">
														<c:out value="${p.rotulo}" />
													</span>
												</c:forEach>
											</div>
										</c:if>
									</div>

									<div>
										<a href="${pageContext.request.contextPath}/atividade-detalhes?id=${ativ.id}" class="lab-ledger-action">
											<span><fmt:message key="btn.detalhes" /></span>
											<i class="fa-solid fa-arrow-right" aria-hidden="true"></i>
										</a>
									</div>
								</article>
							</c:forEach>
						</div>
					</c:otherwise>
				</c:choose>
			</div>
		</section>

		<section id="trajetoria" class="lab-section lab-section-tinted">
			<div class="container">
				<div class="lab-section-head">
					<h2><fmt:message key="inicio.timeline.titulo" /></h2>
				</div>

				<div class="lab-chronicle">
					<article class="lab-chronicle-row">
						<div class="lab-chronicle-date"><fmt:message key="inicio.timeline.1.data" /></div>
						<div>
							<h3 class="lab-chronicle-title"><fmt:message key="inicio.timeline.1.titulo" /></h3>
							<p class="lab-chronicle-desc"><fmt:message key="inicio.timeline.1.desc" /></p>
						</div>
					</article>

					<article class="lab-chronicle-row">
						<div class="lab-chronicle-date"><fmt:message key="inicio.timeline.2.data" /></div>
						<div>
							<h3 class="lab-chronicle-title"><fmt:message key="inicio.timeline.2.titulo" /></h3>
							<p class="lab-chronicle-desc"><fmt:message key="inicio.timeline.2.desc" /></p>
						</div>
					</article>

					<article class="lab-chronicle-row">
						<div class="lab-chronicle-date"><fmt:message key="inicio.timeline.3.data" /></div>
						<div>
							<h3 class="lab-chronicle-title"><fmt:message key="inicio.timeline.3.titulo" /></h3>
							<p class="lab-chronicle-desc"><fmt:message key="inicio.timeline.3.desc" /></p>
						</div>
					</article>
				</div>
			</div>
		</section>

		<section class="lab-section">
			<div class="container">
				<div class="lab-section-head">
					<h2><fmt:message key="inicio.conquistas.titulo" /></h2>
					<a href="${pageContext.request.contextPath}/conquistas" class="lab-btn lab-btn-outline lab-btn-sm">
						<span><fmt:message key="inicio.conquistas.ver.todas" /></span>
						<i class="fa-solid fa-arrow-right" aria-hidden="true"></i>
					</a>
				</div>

				<c:choose>
					<c:when test="${empty conquistas}">
						<div class="lab-empty">
							<p class="m-0"><fmt:message key="conquistas.nenhuma" /></p>
						</div>
					</c:when>
					<c:otherwise>
						<div class="row g-4">
							<c:forEach var="c" items="${conquistas}" end="1">
								<div class="col-md-6">
									<article class="lab-plate lab-plate-ruled-top">
										<div>
											<div class="d-flex justify-content-between align-items-center gap-2 mb-3">
												<span class="lab-stamp lab-stamp-award">
													<i class="fa-solid fa-trophy" aria-hidden="true"></i>
													<span>OBR / IFMS</span>
												</span>
												<c:if test="${not empty c.data}">
													<span class="lab-mono small" style="color: var(--ink-muted);">
														<c:out value="${c.data}" />
													</span>
												</c:if>
											</div>
											<h3 class="lab-plate-title"><c:out value="${c.titulo}" /></h3>
											<p class="lab-plate-desc"><c:out value="${c.descricao}" /></p>
										</div>
									</article>
								</div>
							</c:forEach>
						</div>
					</c:otherwise>
				</c:choose>
			</div>
		</section>

		<section class="pb-5">
			<div class="container">
				<div class="lab-social-strip">
					<div class="row align-items-center gy-3">
						<div class="col-md-8">
							<h2><fmt:message key="inicio.instagram.titulo" /></h2>
							<p><fmt:message key="inicio.instagram.subtitulo" /></p>
						</div>
						<div class="col-md-4 text-md-end">
							<a href="https://www.instagram.com/robotican.cg/" target="_blank" rel="noopener noreferrer" class="lab-btn lab-btn-surface">
								<i class="fa-brands fa-instagram" aria-hidden="true"></i>
								<span>@robotican.cg</span>
							</a>
						</div>
					</div>
				</div>
			</div>
		</section>
	</main>

	<jsp:include page="/shared/footer.jsp" />

</body>
</html>
