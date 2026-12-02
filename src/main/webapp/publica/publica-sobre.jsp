<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html>
<html lang="${fn:replace(sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR', '_', '-')}">
<head>
	<jsp:include page="/shared/head.jsp" />
	<title><fmt:message key="sobre.titulo" /> — <fmt:message key="app.nome" /></title>
</head>
<body>

	<jsp:include page="/shared/header.jsp">
		<jsp:param name="pagina" value="sobre" />
	</jsp:include>

	<main id="main-content" class="main-content">
		<section class="lab-page-band">
			<div class="container">
				<h1><fmt:message key="sobre.titulo" /></h1>
				<p><fmt:message key="sobre.subtitulo" /></p>
			</div>
		</section>

		<section class="pb-5">
			<div class="container">
				<div class="lab-section-head">
					<h2><fmt:message key="sobre.missao.secao" /></h2>
				</div>

				<div class="row g-4 mb-5">
					<div class="col-lg-6">
						<article class="lab-plate lab-plate-ruled-top">
							<div>
								<h3 class="lab-plate-title"><fmt:message key="sobre.missao.titulo" /></h3>
								<p class="lab-plate-desc"><fmt:message key="sobre.missao.texto" /></p>
							</div>
						</article>
					</div>

					<div class="col-lg-6">
						<article class="lab-plate lab-plate-ruled-top">
							<div>
								<h3 class="lab-plate-title"><fmt:message key="sobre.visao.titulo" /></h3>
								<p class="lab-plate-desc"><fmt:message key="sobre.visao.texto" /></p>
							</div>
						</article>
					</div>
				</div>

				<div class="lab-pillar-strip">
					<article class="lab-pillar-cell">
						<h3 class="lab-plate-title"><fmt:message key="sobre.ensino.titulo" /></h3>
						<p class="lab-plate-desc"><fmt:message key="sobre.ensino.desc" /></p>
					</article>

					<article class="lab-pillar-cell">
						<h3 class="lab-plate-title"><fmt:message key="sobre.pesquisa.titulo" /></h3>
						<p class="lab-plate-desc"><fmt:message key="sobre.pesquisa.desc" /></p>
					</article>

					<article class="lab-pillar-cell">
						<h3 class="lab-plate-title"><fmt:message key="sobre.extensao.titulo" /></h3>
						<p class="lab-plate-desc"><fmt:message key="sobre.extensao.desc" /></p>
					</article>
				</div>
			</div>
		</section>

		<section id="coordenacao" class="lab-section lab-section-tinted">
			<div class="container">
				<div class="lab-section-head">
					<h2><fmt:message key="sobre.coordenacao.secao" /></h2>
				</div>

				<c:choose>
					<c:when test="${not empty coordenadores}">
						<div class="row g-4">
							<c:forEach var="coord" items="${coordenadores}">
								<div class="col-md-6">
									<article class="lab-plate">
										<div>
											<div class="lab-student-head">
												<span class="lab-avatar-initials" aria-hidden="true">
													<c:out value="${fn:substring(coord.nome, 0, 1)}" />
												</span>
												<div>
													<h3 class="lab-plate-title mb-1"><c:out value="${coord.nome}" /></h3>
													<span class="lab-stamp lab-stamp-type">
														<fmt:message key="sobre.coordenador.papel" />
													</span>
												</div>
											</div>
											<p class="lab-plate-desc"><c:out value="${coord.minibio}" /></p>
										</div>
									</article>
								</div>
							</c:forEach>
						</div>
					</c:when>
					<c:otherwise>
						<div class="lab-empty">
							<p class="m-0"><fmt:message key="sobre.contato.coordenador" /></p>
						</div>
					</c:otherwise>
				</c:choose>
			</div>
		</section>
	</main>

	<jsp:include page="/shared/footer.jsp" />

</body>
</html>
