<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html>
<html lang="${fn:replace(sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR', '_', '-')}">
<head>
	<jsp:include page="/shared/head.jsp" />
	<title><c:out value="${atividade.titulo}" /> — <fmt:message key="app.nome" /></title>
</head>
<body>

	<jsp:include page="/shared/header.jsp">
		<jsp:param name="pagina" value="atividades" />
	</jsp:include>

	<main id="main-content" class="main-content py-5">
		<div class="container">
			<div class="mb-4">
				<a href="${pageContext.request.contextPath}/atividades" class="lab-btn lab-btn-outline lab-btn-sm">
					<i class="fa-solid fa-arrow-left" aria-hidden="true"></i>
					<span><fmt:message key="detalhes.voltar" /></span>
				</a>
			</div>

			<article class="lab-spec-sheet mb-5">
				<div class="d-flex justify-content-between align-items-start flex-wrap gap-3">
					<div>
						<h1 class="mb-2" style="font-size: var(--text-h1); font-weight: 800;">
							<c:out value="${atividade.titulo}" />
						</h1>
						<div class="d-flex flex-wrap gap-2">
							<span class="lab-stamp lab-stamp-type"><c:out value="${atividade.tipo}" /></span>
							<span class="lab-stamp ${atividade.situacao == 'Concluída' ? 'lab-stamp-concluida' : (atividade.situacao == 'Em andamento' ? 'lab-stamp-andamento' : 'lab-stamp-planejada')}">
								<c:out value="${atividade.situacao}" />
							</span>
						</div>
					</div>
				</div>

				<dl class="lab-spec-dl">
					<div class="lab-spec-item">
						<dt><fmt:message key="detalhes.periodos" /></dt>
						<dd>
							<c:choose>
								<c:when test="${not empty atividade.periodos}">
									<div class="d-flex flex-wrap gap-1">
										<c:forEach var="p" items="${atividade.periodos}">
											<span class="lab-stamp lab-stamp-period"><c:out value="${p.rotulo}" /></span>
										</c:forEach>
									</div>
								</c:when>
								<c:otherwise>—</c:otherwise>
							</c:choose>
						</dd>
					</div>

					<div class="lab-spec-item">
						<dt><fmt:message key="detalhes.datas" /></dt>
						<dd class="lab-mono">
							<c:out value="${atividade.dataInicio}" />
							<c:if test="${not empty atividade.dataFim}">
								&nbsp;→&nbsp;<c:out value="${atividade.dataFim}" />
							</c:if>
						</dd>
					</div>

					<div class="lab-spec-item">
						<dt><fmt:message key="detalhes.coordenador" /></dt>
						<dd>
							<c:choose>
								<c:when test="${not empty atividade.coordenador}">
									<c:out value="${atividade.coordenador.nome}" />
								</c:when>
								<c:otherwise>IFMS</c:otherwise>
							</c:choose>
						</dd>
					</div>
				</dl>

				<section>
					<h2 style="font-size: var(--text-h3); font-weight: 700; margin-bottom: 0.65rem;">
						<fmt:message key="detalhes.descricao" />
					</h2>
					<p class="lab-prose mb-0" style="color: var(--ink-secondary); line-height: 1.7;">
						<c:out value="${atividade.descricao}" />
					</p>
				</section>
			</article>

			<section class="mb-5">
				<div class="lab-section-head">
					<div>
						<h2><fmt:message key="detalhes.participantes.titulo" /></h2>
						<p class="lab-section-sub"><fmt:message key="detalhes.participantes.subtitulo" /></p>
					</div>
				</div>

				<c:choose>
					<c:when test="${empty atividade.participacoes}">
						<div class="lab-empty">
							<p class="m-0"><fmt:message key="detalhes.participantes.nenhum" /></p>
						</div>
					</c:when>
					<c:otherwise>
						<div class="lab-table-wrap">
							<div class="table-responsive">
								<table class="lab-table">
									<thead>
										<tr>
											<th><fmt:message key="detalhes.tabela.estudante" /></th>
											<th><fmt:message key="detalhes.tabela.funcao" /></th>
											<th><fmt:message key="detalhes.tabela.contribuicao" /></th>
										</tr>
									</thead>
									<tbody>
										<c:forEach var="part" items="${atividade.participacoes}">
											<tr>
												<td>
													<div class="d-flex align-items-center gap-3">
														<c:choose>
															<c:when test="${not empty part.estudante.foto && (fn:startsWith(part.estudante.foto, 'http://') || fn:startsWith(part.estudante.foto, 'https://'))}">
																<img src="<c:out value='${part.estudante.foto}' />" alt="<c:out value='${part.estudante.nome}' />" class="lab-avatar-sm" width="44" height="44" loading="lazy" decoding="async" onerror="this.style.display='none';this.nextElementSibling.style.display='inline-flex';">
																<span class="lab-avatar-initials lab-avatar-initials-sm" style="display: none;" aria-hidden="true">
																	<c:out value="${fn:substring(part.estudante.nome, 0, 1)}" />
																</span>
															</c:when>
															<c:otherwise>
																<span class="lab-avatar-initials lab-avatar-initials-sm" aria-hidden="true">
																	<c:out value="${fn:substring(part.estudante.nome, 0, 1)}" />
																</span>
															</c:otherwise>
														</c:choose>
														<div>
															<strong class="d-block"><c:out value="${part.estudante.nome}" /></strong>
															<c:if test="${not empty part.estudante.minibio}">
																<span class="small" style="color: var(--ink-secondary);"><c:out value="${part.estudante.minibio}" /></span>
															</c:if>
														</div>
													</div>
												</td>
												<td>
													<span class="lab-stamp lab-stamp-type"><c:out value="${part.funcao}" /></span>
												</td>
												<td style="color: var(--ink-secondary);">
													<c:out value="${part.descricaoContribuicao}" />
												</td>
											</tr>
										</c:forEach>
									</tbody>
								</table>
							</div>
						</div>
					</c:otherwise>
				</c:choose>
			</section>

			<section aria-labelledby="titulo-conquistas">
				<div class="lab-section-head">
					<h2 id="titulo-conquistas"><fmt:message key="nav.conquistas" /></h2>
				</div>
				<c:choose>
					<c:when test="${empty atividade.conquistas}">
						<div class="lab-empty">
							<p class="m-0"><fmt:message key="atividade.conquistas.vazio" /></p>
						</div>
					</c:when>
					<c:otherwise>
						<div class="row g-4">
							<c:forEach var="conquista" items="${atividade.conquistas}">
								<div class="col-md-6">
									<article class="lab-plate lab-plate-ruled-top">
										<div>
											<div class="d-flex justify-content-between align-items-center gap-2 mb-3">
												<span class="lab-stamp lab-stamp-award">
													<i class="fa-solid fa-trophy" aria-hidden="true"></i>
													<span>OBR / IFMS</span>
												</span>
												<c:if test="${not empty conquista.data}">
													<time class="lab-mono small" style="color: var(--ink-muted);" datetime="${conquista.data}">
														<c:out value="${conquista.data}" />
													</time>
												</c:if>
											</div>
											<h3 class="lab-plate-title"><c:out value="${conquista.titulo}" /></h3>
											<p class="lab-plate-desc"><c:out value="${conquista.descricao}" /></p>
										</div>
									</article>
								</div>
							</c:forEach>
						</div>
					</c:otherwise>
				</c:choose>
			</section>
		</div>
	</main>

	<jsp:include page="/shared/footer.jsp" />

</body>
</html>
