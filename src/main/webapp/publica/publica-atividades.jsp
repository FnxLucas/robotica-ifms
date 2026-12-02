<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html>
<html lang="${fn:replace(sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR', '_', '-')}">
<head>
	<jsp:include page="/shared/head.jsp" />
	<title><fmt:message key="atividades.titulo" /> — <fmt:message key="app.nome" /></title>
</head>
<body>

	<jsp:include page="/shared/header.jsp">
		<jsp:param name="pagina" value="atividades" />
	</jsp:include>

	<main id="main-content" class="main-content">
		<section class="lab-page-band">
			<div class="container">
				<h1><fmt:message key="atividades.titulo" /></h1>
				<p><fmt:message key="atividades.subtitulo" /></p>
			</div>
		</section>

		<section class="pb-5">
			<div class="container">
				<div class="lab-filter-bar">
					<div class="lab-filter-pills" role="group" aria-label="<fmt:message key='atividades.titulo' />">
						<a href="${pageContext.request.contextPath}/atividades" class="lab-filter-pill ${empty filtroTipo ? 'active' : ''}">
							<fmt:message key="atividades.filtro.todas" />
						</a>
						<a href="${pageContext.request.contextPath}/atividades?tipo=Projeto" class="lab-filter-pill ${filtroTipo == 'Projeto' ? 'active' : ''}">
							<fmt:message key="atividades.filtro.projetos" />
						</a>
						<a href="${pageContext.request.contextPath}/atividades?tipo=Estágio" class="lab-filter-pill ${filtroTipo == 'Estágio' ? 'active' : ''}">
							<fmt:message key="atividades.filtro.estagios" />
						</a>
						<a href="${pageContext.request.contextPath}/atividades?tipo=Oficina" class="lab-filter-pill ${filtroTipo == 'Oficina' ? 'active' : ''}">
							<fmt:message key="atividades.filtro.oficinas" />
						</a>
					</div>

					<form action="${pageContext.request.contextPath}/atividades" method="get" class="d-flex align-items-center gap-2 flex-wrap">
						<c:if test="${not empty filtroTipo}">
							<input type="hidden" name="tipo" value="${filtroTipo}">
						</c:if>
						<label for="periodoSelect" class="lab-form-label mb-0 text-nowrap">
							<fmt:message key="atividades.filtro.periodo" />
						</label>
						<select id="periodoSelect" name="periodoId" class="lab-select" style="width: auto; min-width: 190px;" onchange="this.form.submit()">
							<option value=""><fmt:message key="atividades.filtro.todos" /></option>
							<c:forEach var="p" items="${periodos}">
								<option value="${p.id}" ${filtroPeriodoId == p.id ? 'selected' : ''}>
									<c:out value="${p.rotulo}" />
								</option>
							</c:forEach>
						</select>
					</form>
				</div>

				<c:choose>
					<c:when test="${empty atividades}">
						<div class="lab-empty">
							<p class="mb-3"><fmt:message key="atividades.nenhuma" /></p>
							<a href="${pageContext.request.contextPath}/atividades" class="lab-btn lab-btn-outline lab-btn-sm">
								<fmt:message key="atividades.limpar.filtros" />
							</a>
						</div>
					</c:when>
					<c:otherwise>
						<div class="lab-ledger">
							<c:forEach var="ativ" items="${atividades}" varStatus="st">
								<article class="lab-ledger-row">
									<div class="lab-ledger-index">
										<c:out value="${st.count < 10 ? '0' : ''}${st.count}" />
									</div>

									<div>
										<h2 class="lab-ledger-title">
											<a href="${pageContext.request.contextPath}/atividade-detalhes?id=${ativ.id}">
												<c:out value="${ativ.titulo}" />
											</a>
										</h2>

										<div class="d-flex flex-wrap gap-2 mb-2">
											<span class="lab-stamp lab-stamp-type"><c:out value="${ativ.tipo}" /></span>
											<span class="lab-stamp ${ativ.situacao == 'Concluída' ? 'lab-stamp-concluida' : (ativ.situacao == 'Em andamento' ? 'lab-stamp-andamento' : 'lab-stamp-planejada')}">
												<c:out value="${ativ.situacao}" />
											</span>
										</div>

										<c:if test="${not empty ativ.coordenador}">
											<div class="small" style="color: var(--ink-muted);">
												<fmt:message key="atividades.card.coordenador" />:
												<strong style="color: var(--ink-secondary);"><c:out value="${ativ.coordenador.nome}" /></strong>
											</div>
										</c:if>
									</div>

									<div>
										<p class="lab-ledger-desc"><c:out value="${ativ.descricao}" /></p>
										<div class="lab-ledger-meta">
											<c:choose>
												<c:when test="${not empty ativ.periodos}">
													<c:forEach var="p" items="${ativ.periodos}">
														<span class="lab-stamp lab-stamp-period"><c:out value="${p.rotulo}" /></span>
													</c:forEach>
												</c:when>
												<c:otherwise>
													<span class="small" style="color: var(--ink-muted);">—</span>
												</c:otherwise>
											</c:choose>
										</div>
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
	</main>

	<jsp:include page="/shared/footer.jsp" />

</body>
</html>
