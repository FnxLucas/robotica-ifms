<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html>
<html lang="${fn:replace(sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR', '_', '-')}">
<head>
	<jsp:include page="/shared/head.jsp" />
	<title><fmt:message key="admin.relatorio.titulo" /> — <fmt:message key="app.nome" /></title>
</head>
<body>

	<jsp:include page="/shared/header.jsp">
		<jsp:param name="pagina" value="admin" />
	</jsp:include>

	<main id="main-content" class="main-content py-5">
		<div class="container">
			<div class="d-flex justify-content-between align-items-end flex-wrap gap-3 pb-3 mb-4" style="border-bottom: 2px solid var(--ink-primary);">
				<div>
					<h1 class="mb-1" style="font-size: var(--text-h1); font-weight: 800;">
						<fmt:message key="admin.relatorio.titulo" />
					</h1>
					<p class="small mb-0" style="color: var(--ink-secondary);">
						<fmt:message key="admin.relatorio.subtitulo" />
					</p>
				</div>
				<a href="${pageContext.request.contextPath}/admin/atividades?acao=listar" class="lab-btn lab-btn-outline lab-btn-sm">
					<fmt:message key="nav.admin.atividades" />
				</a>
			</div>

			<c:if test="${not empty mensagemErro}">
				<div class="lab-alert lab-alert-danger mb-4" role="alert">
					<i class="fa-solid fa-triangle-exclamation" aria-hidden="true"></i>
					<span><fmt:message key="${mensagemErro}" /></span>
				</div>
			</c:if>

			<section class="lab-spec-sheet mb-4" aria-label="<fmt:message key='admin.relatorio.titulo' />">
				<form action="${pageContext.request.contextPath}/admin/relatorio-periodo" method="get" class="row g-3 align-items-end">
					<div class="col-md-4">
						<label for="ano" class="lab-form-label">
							<fmt:message key="admin.relatorio.filtro.ano" /> *
						</label>
						<select class="lab-select" id="ano" name="ano" required>
							<c:forEach var="a" items="${anosDisponiveis}">
								<option value="${a}" ${anoSelecionado == a ? 'selected' : ''}><c:out value="${a}" /></option>
							</c:forEach>
						</select>
					</div>

					<div class="col-md-4">
						<label for="semestre" class="lab-form-label">
							<fmt:message key="admin.relatorio.filtro.semestre" /> *
						</label>
						<select class="lab-select" id="semestre" name="semestre" required>
							<option value="1" ${semestreSelecionado == 1 ? 'selected' : ''}>
								<fmt:message key="admin.relatorio.semestre.1" />
							</option>
							<option value="2" ${semestreSelecionado == 2 ? 'selected' : ''}>
								<fmt:message key="admin.relatorio.semestre.2" />
							</option>
						</select>
					</div>

					<div class="col-md-4">
						<button type="submit" class="lab-btn lab-btn-primary w-100">
							<fmt:message key="admin.relatorio.btn.gerar" />
						</button>
					</div>
				</form>

				<c:if test="${not empty periodos}">
					<div class="mt-3 pt-3 d-flex align-items-center flex-wrap gap-2" style="border-top: 1px solid var(--surface-rule);">
						<span class="small fw-semibold me-1" style="color: var(--ink-muted);">
							<fmt:message key="admin.relatorio.periodos_cadastrados" />:
						</span>
						<c:forEach var="p" items="${periodos}">
							<c:set var="periodoAtivo" value="${anoSelecionado == p.ano && semestreSelecionado == p.semestre}" />
							<a href="${pageContext.request.contextPath}/admin/relatorio-periodo?ano=${p.ano}&amp;semestre=${p.semestre}"
							   class="text-decoration-none lab-stamp lab-stamp-period"
							   style="${periodoAtivo ? 'background-color: var(--ifms-green); color: var(--ink-inverse); border-color: var(--ifms-green);' : ''}">
								<c:out value="${p.rotulo}" />
							</a>
						</c:forEach>
					</div>
				</c:if>
			</section>

			<c:if test="${not empty periodoRotulo}">
				<section class="mb-4" style="background-color: var(--surface-sheet); border: 1px solid var(--surface-rule); padding: 0.5rem 1.5rem;">
					<div class="lab-register-grid">
						<div class="lab-register-cell">
							<span class="lab-register-label">
								<fmt:message key="admin.relatorio.resumo.atividades" />
								(<span class="lab-mono"><c:out value="${periodoRotulo}" /></span>)
							</span>
							<span class="lab-register-value"><c:out value="${totalAtividades}" /></span>
						</div>
						<div class="lab-register-cell">
							<span class="lab-register-label"><fmt:message key="admin.relatorio.resumo.participacoes" /></span>
							<span class="lab-register-value"><c:out value="${totalParticipacoes}" /></span>
						</div>
						<div class="lab-register-cell">
							<span class="lab-register-label"><fmt:message key="admin.relatorio.resumo.conquistas" /></span>
							<span class="lab-register-value"><c:out value="${totalConquistas}" /></span>
						</div>
					</div>
				</section>
			</c:if>

			<c:choose>
				<c:when test="${empty listaAtividades}">
					<div class="lab-empty">
						<h2 class="h5 fw-bold mb-2">
							<fmt:message key="admin.relatorio.sem_atividades.titulo" />
						</h2>
						<p class="mb-0">
							<fmt:message key="admin.relatorio.sem_atividades" />
						</p>
					</div>
				</c:when>
				<c:otherwise>
					<div class="d-flex flex-column gap-4">
						<c:forEach var="ativ" items="${listaAtividades}">
							<article class="lab-spec-sheet">
								<div class="d-flex justify-content-between align-items-start flex-wrap gap-3 pb-3 mb-4" style="border-bottom: 1px solid var(--surface-rule);">
									<div>
										<h2 class="h4 fw-bold mb-2">
											<a href="${pageContext.request.contextPath}/atividade-detalhes?id=${ativ.id}" class="text-decoration-none" style="color: var(--ink-primary);">
												<c:out value="${ativ.titulo}" />
											</a>
										</h2>
										<div class="d-flex align-items-center flex-wrap gap-2 mb-2">
											<span class="lab-stamp lab-stamp-type">
												<c:out value="${ativ.tipo}" />
											</span>
											<span class="lab-stamp ${ativ.situacao == 'Concluída' ? 'lab-stamp-concluida' : (ativ.situacao == 'Em andamento' ? 'lab-stamp-andamento' : 'lab-stamp-planejada')}">
												<c:out value="${ativ.situacao}" />
											</span>
										</div>
										<div class="small d-flex flex-wrap gap-3" style="color: var(--ink-secondary);">
											<span>
												<strong style="color: var(--ink-primary);"><fmt:message key="admin.relatorio.coordenador" />:</strong>
												<c:choose>
													<c:when test="${not empty ativ.coordenador}">
														<c:out value="${ativ.coordenador.nome}" />
													</c:when>
													<c:otherwise>—</c:otherwise>
												</c:choose>
											</span>
											<span>
												<strong style="color: var(--ink-primary);"><fmt:message key="detalhes.datas" />:</strong>
												<span class="lab-mono">
													<c:out value="${ativ.dataInicio}" />
													<c:if test="${not empty ativ.dataFim}">
														&nbsp;→&nbsp;<c:out value="${ativ.dataFim}" />
													</c:if>
												</span>
											</span>
										</div>
									</div>
									<a href="${pageContext.request.contextPath}/atividade-detalhes?id=${ativ.id}" class="lab-btn lab-btn-outline lab-btn-sm">
										<fmt:message key="btn.detalhes" />
									</a>
								</div>

								<div class="mb-4">
									<h3 class="h6 fw-bold mb-2">
										<fmt:message key="admin.relatorio.secao.estudantes" />
									</h3>
									<c:choose>
										<c:when test="${empty ativ.participacoes}">
											<p class="small mb-0 py-2" style="color: var(--ink-muted); border-top: 1px solid var(--surface-rule);">
												<fmt:message key="admin.relatorio.sem_estudantes" />
											</p>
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
															<c:forEach var="part" items="${ativ.participacoes}">
																<tr>
																	<td>
																		<strong><c:out value="${part.estudante.nome}" /></strong>
																		<c:if test="${not part.estudante.ativo}">
																			<span class="lab-stamp ms-1" style="background-color: var(--ifms-red-tint); color: var(--ifms-red-deep);">
																				<fmt:message key="status.inativo" />
																			</span>
																		</c:if>
																	</td>
																	<td>
																		<span class="lab-stamp lab-stamp-type">
																			<c:out value="${part.funcao}" default="—" />
																		</span>
																	</td>
																	<td style="color: var(--ink-secondary);">
																		<c:out value="${part.descricaoContribuicao}" default="—" />
																	</td>
																</tr>
															</c:forEach>
														</tbody>
													</table>
												</div>
											</div>
										</c:otherwise>
									</c:choose>
								</div>

								<div>
									<h3 class="h6 fw-bold mb-2">
										<fmt:message key="admin.relatorio.secao.conquistas" />
									</h3>
									<c:choose>
										<c:when test="${empty ativ.conquistas}">
											<p class="small mb-0 py-2" style="color: var(--ink-muted); border-top: 1px solid var(--surface-rule);">
												<fmt:message key="admin.relatorio.sem_conquistas" />
											</p>
										</c:when>
										<c:otherwise>
											<div style="border-top: 1px solid var(--surface-rule);">
												<c:forEach var="conq" items="${ativ.conquistas}">
													<div class="py-3" style="border-bottom: 1px solid var(--surface-rule);">
														<div class="d-flex justify-content-between align-items-baseline flex-wrap gap-2 mb-1">
															<strong><c:out value="${conq.titulo}" /></strong>
															<c:if test="${not empty conq.data}">
																<span class="lab-mono small" style="color: var(--ink-muted);">
																	<c:out value="${conq.data}" />
																</span>
															</c:if>
														</div>
														<c:if test="${not empty conq.descricao}">
															<p class="small mb-0" style="color: var(--ink-secondary);"><c:out value="${conq.descricao}" /></p>
														</c:if>
													</div>
												</c:forEach>
											</div>
										</c:otherwise>
									</c:choose>
								</div>
							</article>
						</c:forEach>
					</div>
				</c:otherwise>
			</c:choose>
		</div>
	</main>

	<jsp:include page="/shared/footer.jsp" />

</body>
</html>
