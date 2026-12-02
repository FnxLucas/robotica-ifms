<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html>
<html lang="${fn:replace(sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR', '_', '-')}">
<head>
	<jsp:include page="/shared/head.jsp" />
	<title><fmt:message key="nav.conquistas" /> — <fmt:message key="app.nome" /></title>
</head>
<body>

	<jsp:include page="/shared/header.jsp">
		<jsp:param name="pagina" value="conquistas" />
	</jsp:include>

	<main id="main-content" class="main-content">
		<section class="lab-page-band">
			<div class="container">
				<h1><fmt:message key="conquistas.titulo" /></h1>
				<p><fmt:message key="conquistas.subtitulo" /></p>
			</div>
		</section>

		<section class="pb-5">
			<div class="container">
				<div class="lab-section-head">
					<h2><fmt:message key="conquistas.historico.titulo" /></h2>
				</div>

				<c:choose>
					<c:when test="${empty conquistas}">
						<div class="lab-empty">
							<p class="m-0"><fmt:message key="conquistas.nenhuma" /></p>
						</div>
					</c:when>
					<c:otherwise>
						<div class="row g-4">
							<c:forEach var="conq" items="${conquistas}">
								<div class="col-lg-6">
									<article class="lab-plate lab-plate-ruled-top">
										<div>
											<div class="d-flex justify-content-between align-items-center gap-2 mb-3">
												<span class="lab-stamp lab-stamp-award">
													<i class="fa-solid fa-trophy" aria-hidden="true"></i>
													<span>OBR / IFMS</span>
												</span>
												<c:if test="${not empty conq.data}">
													<span class="lab-mono small" style="color: var(--ink-muted);">
														<c:out value="${conq.data}" />
													</span>
												</c:if>
											</div>

											<h3 class="lab-plate-title"><c:out value="${conq.titulo}" /></h3>
											<p class="lab-plate-desc"><c:out value="${conq.descricao}" /></p>
										</div>

										<c:if test="${not empty conq.atividade}">
											<div class="lab-plate-relation">
												<div>
													<strong style="color: var(--ink-primary);"><fmt:message key="conquistas.box.atividade" />:</strong>
													<a href="${pageContext.request.contextPath}/atividade-detalhes?id=${conq.atividade.id}" class="fw-semibold">
														<c:out value="${conq.atividade.titulo}" />
													</a>
												</div>
												<c:if test="${not empty conq.atividade.coordenador}">
													<div>
														<strong style="color: var(--ink-primary);"><fmt:message key="conquistas.box.coordenador" />:</strong>
														<span><c:out value="${conq.atividade.coordenador.nome}" /></span>
													</div>
												</c:if>
											</div>
										</c:if>
									</article>
								</div>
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
