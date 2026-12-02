<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html>
<html lang="${fn:replace(sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR', '_', '-')}">
<head>
	<jsp:include page="/shared/head.jsp" />
	<title><fmt:message key="estudantes.titulo" /> — <fmt:message key="app.nome" /></title>
</head>
<body>

	<jsp:include page="/shared/header.jsp">
		<jsp:param name="pagina" value="estudantes" />
	</jsp:include>

	<main id="main-content" class="main-content">
		<section class="lab-page-band">
			<div class="container">
				<h1><fmt:message key="estudantes.titulo" /></h1>
				<p><fmt:message key="estudantes.subtitulo" /></p>
			</div>
		</section>

		<section class="pb-5">
			<div class="container">
				<div class="lab-section-head">
					<h2><fmt:message key="estudantes.secao.membros" /></h2>
				</div>

				<c:choose>
					<c:when test="${empty estudantes}">
						<div class="lab-empty">
							<p class="m-0"><fmt:message key="estudantes.nenhum" /></p>
						</div>
					</c:when>
					<c:otherwise>
						<div class="row g-4">
							<c:forEach var="est" items="${estudantes}">
								<div class="col-md-6 col-lg-4">
									<article class="lab-plate">
										<div>
											<div class="lab-student-head">
												<c:choose>
													<c:when test="${not empty est.foto && (fn:startsWith(est.foto, 'http://') || fn:startsWith(est.foto, 'https://'))}">
														<img src="<c:out value='${est.foto}' />" alt="<c:out value='${est.nome}' />" class="lab-avatar" width="64" height="64" loading="lazy" decoding="async" onerror="this.style.display='none';this.nextElementSibling.style.display='inline-flex';">
														<span class="lab-avatar-initials" style="display: none;" aria-hidden="true">
															<c:out value="${fn:substring(est.nome, 0, 1)}" />
														</span>
													</c:when>
													<c:otherwise>
														<span class="lab-avatar-initials" aria-hidden="true">
															<c:out value="${fn:substring(est.nome, 0, 1)}" />
														</span>
													</c:otherwise>
												</c:choose>

												<h3 class="lab-plate-title mb-0">
													<c:out value="${est.nome}" />
												</h3>
											</div>

											<p class="lab-plate-desc">
												<c:choose>
													<c:when test="${not empty est.minibio}">
														<c:out value="${est.minibio}" />
													</c:when>
													<c:otherwise>
														<fmt:message key="estudantes.minibio.padrao" />
													</c:otherwise>
												</c:choose>
											</p>
										</div>

										<div class="lab-plate-relation">
											<span class="small fw-bold" style="font-family: var(--font-display); color: var(--ink-muted);">
												<fmt:message key="estudantes.participacoes.label" />
											</span>
											<c:choose>
												<c:when test="${not empty est.participacoes}">
													<div class="mt-1">
														<c:forEach var="part" items="${est.participacoes}">
															<a href="${pageContext.request.contextPath}/atividade-detalhes?id=${part.atividade.id}" class="lab-chip-link" title="<c:out value='${part.funcao}' />">
																<c:out value="${part.atividade.titulo}" />
															</a>
														</c:forEach>
													</div>
												</c:when>
												<c:otherwise>
													<span class="small" style="color: var(--ink-muted);">
														<fmt:message key="estudantes.sem.atividades" />
													</span>
												</c:otherwise>
											</c:choose>
										</div>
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
