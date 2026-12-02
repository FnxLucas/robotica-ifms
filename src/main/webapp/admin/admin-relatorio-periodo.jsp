<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="${sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR'}">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title><fmt:message key="admin.relatorio.titulo" /> — <fmt:message key="app.nome" /></title>

	<!-- Bootstrap & Ícones -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/css/bootstrap.min.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

	<!-- Tokens CSS (Figma portal-robo) -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/tokens.css">
</head>
<body>

	<jsp:include page="/shared/header.jsp">
		<jsp:param name="pagina" value="admin" />
	</jsp:include>

	<main class="main-content py-5">
		<div class="container">
			<!-- Cabeçalho Administrativo -->
			<div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">
				<div>
					<span class="badge-portal badge-tipo mb-1">
						<i class="fa-solid fa-lock-open me-1"></i>
						<fmt:message key="admin.badge.gestao" />
					</span>
					<h2 class="fw-bold m-0" style="color: var(--color-secondary);">
						<i class="fa-solid fa-file-lines me-2 text-primary"></i>
						<fmt:message key="admin.relatorio.titulo" />
					</h2>
					<p class="text-secondary small mb-0 mt-1">
						<fmt:message key="admin.relatorio.subtitulo" />
					</p>
				</div>
				<a href="${pageContext.request.contextPath}/admin/atividades?acao=listar" class="btn-portal-outline text-decoration-none">
					<i class="fa-solid fa-list-check"></i>
					<fmt:message key="nav.admin.atividades" />
				</a>
			</div>

			<!-- Mensagem de Erro -->
			<c:if test="${not empty mensagemErro}">
				<div class="alert-portal alert-portal-danger mb-4">
					<i class="fa-solid fa-triangle-exclamation fa-lg"></i>
					<span><fmt:message key="${mensagemErro}" /></span>
				</div>
			</c:if>

			<!-- Filtro por Ano e Semestre -->
			<div class="card-portal p-4 mb-4">
				<form action="${pageContext.request.contextPath}/admin/relatorio-periodo" method="get" class="row g-3 align-items-end">
					<div class="col-md-4">
						<label for="ano" class="form-label-portal">
							<fmt:message key="admin.relatorio.filtro.ano" /> *
						</label>
						<select class="form-select-portal" id="ano" name="ano" required>
							<c:forEach var="a" items="${anosDisponiveis}">
								<option value="${a}" ${anoSelecionado == a ? 'selected' : ''}><c:out value="${a}" /></option>
							</c:forEach>
						</select>
					</div>

					<div class="col-md-4">
						<label for="semestre" class="form-label-portal">
							<fmt:message key="admin.relatorio.filtro.semestre" /> *
						</label>
						<select class="form-select-portal" id="semestre" name="semestre" required>
							<option value="1" ${semestreSelecionado == 1 ? 'selected' : ''}>
								<fmt:message key="admin.relatorio.semestre.1" />
							</option>
							<option value="2" ${semestreSelecionado == 2 ? 'selected' : ''}>
								<fmt:message key="admin.relatorio.semestre.2" />
							</option>
						</select>
					</div>

					<div class="col-md-4">
						<button type="submit" class="btn-portal-primary w-100 justify-content-center">
							<i class="fa-solid fa-magnifying-glass-chart"></i>
							<fmt:message key="admin.relatorio.btn.gerar" />
						</button>
					</div>
				</form>

				<!-- Atalhos rápidos dos períodos cadastrados -->
				<c:if test="${not empty periodos}">
					<div class="mt-3 pt-3 border-top d-flex align-items-center flex-wrap gap-2">
						<span class="small text-muted fw-semibold me-1">
							<i class="fa-solid fa-calendar-days me-1"></i>
							<fmt:message key="admin.relatorio.periodos_cadastrados" />:
						</span>
						<c:forEach var="p" items="${periodos}">
							<a href="${pageContext.request.contextPath}/admin/relatorio-periodo?ano=${p.ano}&amp;semestre=${p.semestre}"
							   class="text-decoration-none badge-periodo ${anoSelecionado == p.ano && semestreSelecionado == p.semestre ? 'bg-success text-white border-success' : ''}">
								<c:out value="${p.rotulo}" />
							</a>
						</c:forEach>
					</div>
				</c:if>
			</div>

			<!-- Resumo do Período Selecionado -->
			<c:if test="${not empty periodoRotulo}">
				<div class="row g-3 mb-4">
					<div class="col-md-4">
						<div class="card-portal p-3 d-flex align-items-center gap-3">
							<div class="stat-icon green" style="width: 44px; height: 44px; font-size: 18px;">
								<i class="fa-solid fa-diagram-project"></i>
							</div>
							<div>
								<div class="small text-muted"><fmt:message key="admin.relatorio.resumo.atividades" /> (<c:out value="${periodoRotulo}" />)</div>
								<div class="h4 fw-bold mb-0" style="color: var(--color-secondary);"><c:out value="${totalAtividades}" /></div>
							</div>
						</div>
					</div>
					<div class="col-md-4">
						<div class="card-portal p-3 d-flex align-items-center gap-3">
							<div class="stat-icon blue" style="width: 44px; height: 44px; font-size: 18px;">
								<i class="fa-solid fa-users"></i>
							</div>
							<div>
								<div class="small text-muted"><fmt:message key="admin.relatorio.resumo.participacoes" /></div>
								<div class="h4 fw-bold mb-0" style="color: var(--color-secondary);"><c:out value="${totalParticipacoes}" /></div>
							</div>
						</div>
					</div>
					<div class="col-md-4">
						<div class="card-portal p-3 d-flex align-items-center gap-3">
							<div class="stat-icon orange" style="width: 44px; height: 44px; font-size: 18px;">
								<i class="fa-solid fa-trophy"></i>
							</div>
							<div>
								<div class="small text-muted"><fmt:message key="admin.relatorio.resumo.conquistas" /></div>
								<div class="h4 fw-bold mb-0" style="color: var(--color-secondary);"><c:out value="${totalConquistas}" /></div>
							</div>
						</div>
					</div>
				</div>
			</c:if>

			<!-- Resultado Consolidado -->
			<c:choose>
				<c:when test="${empty listaAtividades}">
					<div class="card-portal p-5 text-center">
						<i class="fa-solid fa-folder-open fa-3x text-muted mb-3"></i>
						<h4 class="fw-bold mb-2" style="color: var(--color-secondary);">
							<fmt:message key="admin.relatorio.sem_atividades.titulo" />
						</h4>
						<p class="text-secondary mb-0">
							<fmt:message key="admin.relatorio.sem_atividades" />
						</p>
					</div>
				</c:when>
				<c:otherwise>
					<div class="d-flex flex-column gap-4">
						<c:forEach var="ativ" items="${listaAtividades}">
							<article class="card-portal p-4">
								<!-- Cabeçalho da Atividade -->
								<div class="d-flex justify-content-between align-items-start flex-wrap gap-2 pb-3 mb-3 border-bottom">
									<div>
										<div class="d-flex align-items-center flex-wrap gap-2 mb-1">
											<span class="badge-portal badge-tipo">
												<c:out value="${ativ.tipo}" />
											</span>
											<span class="badge-portal ${ativ.situacao == 'Concluída' ? 'badge-situacao-concluida' : (ativ.situacao == 'Em andamento' ? 'badge-situacao-andamento' : 'badge-situacao-planejada')}">
												<c:out value="${ativ.situacao}" />
											</span>
										</div>
										<h3 class="h4 fw-bold mb-1" style="color: var(--color-secondary);">
											<a href="${pageContext.request.contextPath}/atividade-detalhes?id=${ativ.id}" class="text-decoration-none" style="color: inherit;">
												<c:out value="${ativ.titulo}" />
											</a>
										</h3>
										<div class="small text-secondary d-flex flex-wrap gap-3">
											<span>
												<i class="fa-solid fa-user-tie me-1 text-info"></i>
												<strong><fmt:message key="admin.relatorio.coordenador" />:</strong>
												<c:choose>
													<c:when test="${not empty ativ.coordenador}">
														<c:out value="${ativ.coordenador.nome}" />
													</c:when>
													<c:otherwise>—</c:otherwise>
												</c:choose>
											</span>
											<span>
												<i class="fa-regular fa-calendar me-1 text-success"></i>
												<strong><fmt:message key="detalhes.datas" />:</strong>
												<c:out value="${ativ.dataInicio}" />
												<c:if test="${not empty ativ.dataFim}">
													— <c:out value="${ativ.dataFim}" />
												</c:if>
											</span>
										</div>
									</div>
									<a href="${pageContext.request.contextPath}/atividade-detalhes?id=${ativ.id}" class="btn-portal-outline text-decoration-none py-1 px-2 small">
										<i class="fa-solid fa-eye"></i>
										<fmt:message key="btn.detalhes" />
									</a>
								</div>

								<!-- Estudantes Vinculados -->
								<div class="mb-4">
									<h5 class="fw-bold mb-2 d-flex align-items-center gap-2" style="color: var(--color-secondary);">
										<i class="fa-solid fa-people-group text-primary"></i>
										<span><fmt:message key="admin.relatorio.secao.estudantes" /></span>
									</h5>
									<c:choose>
										<c:when test="${empty ativ.participacoes}">
											<div class="p-3 rounded bg-light border text-muted small">
												<i class="fa-solid fa-user-slash me-2"></i>
												<fmt:message key="admin.relatorio.sem_estudantes" />
											</div>
										</c:when>
										<c:otherwise>
											<div class="table-responsive border rounded">
												<table class="table-portal mb-0">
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
																	<strong class="text-dark"><c:out value="${part.estudante.nome}" /></strong>
																	<c:if test="${not part.estudante.ativo}">
																		<span class="badge-portal ms-1" style="background-color: var(--color-danger-subtle); color: var(--color-danger-dark); font-size: 11px;">
																			<fmt:message key="status.inativo" />
																		</span>
																	</c:if>
																</td>
																<td>
																	<span class="badge bg-light text-dark border">
																		<c:out value="${part.funcao}" default="—" />
																	</span>
																</td>
																<td class="small text-secondary">
																	<c:out value="${part.descricaoContribuicao}" default="—" />
																</td>
															</tr>
														</c:forEach>
													</tbody>
												</table>
											</div>
										</c:otherwise>
									</c:choose>
								</div>

								<!-- Conquistas Registradas -->
								<div>
									<h5 class="fw-bold mb-2 d-flex align-items-center gap-2" style="color: var(--color-secondary);">
										<i class="fa-solid fa-trophy text-warning"></i>
										<span><fmt:message key="admin.relatorio.secao.conquistas" /></span>
									</h5>
									<c:choose>
										<c:when test="${empty ativ.conquistas}">
											<div class="p-3 rounded bg-light border text-muted small">
												<i class="fa-regular fa-star me-2"></i>
												<fmt:message key="admin.relatorio.sem_conquistas" />
											</div>
										</c:when>
										<c:otherwise>
											<div class="row g-3">
												<c:forEach var="conq" items="${ativ.conquistas}">
													<div class="col-md-6">
														<div class="p-3 rounded bg-light border h-100">
															<div class="d-flex justify-content-between align-items-start gap-2 mb-1">
																<strong class="text-dark"><c:out value="${conq.titulo}" /></strong>
																<c:if test="${not empty conq.data}">
																	<span class="badge bg-white text-secondary border small">
																		<i class="fa-regular fa-calendar me-1"></i>
																		<c:out value="${conq.data}" />
																	</span>
																</c:if>
															</div>
															<c:if test="${not empty conq.descricao}">
																<p class="small text-secondary mb-0"><c:out value="${conq.descricao}" /></p>
															</c:if>
														</div>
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
