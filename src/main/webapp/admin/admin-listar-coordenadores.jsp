<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="${sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR'}">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title><fmt:message key="admin.coordenadores.titulo" /> — <fmt:message key="app.nome" /></title>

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
						<fmt:message key="admin.coordenadores.titulo" />
					</h2>
				</div>
				<a href="${pageContext.request.contextPath}/admin/coordenadores?acao=novo" class="btn-portal-primary text-decoration-none">
					<i class="fa-solid fa-user-plus"></i>
					<fmt:message key="admin.coordenadores.novo" />
				</a>
			</div>

			<!-- Mensagens de Alerta -->
			<c:if test="${not empty mensagemSucesso}">
				<div class="alert-portal alert-portal-success">
					<i class="fa-solid fa-circle-check fa-lg"></i>
					<span><fmt:message key="${mensagemSucesso}" /></span>
				</div>
			</c:if>
			<c:if test="${not empty mensagemErro}">
				<div class="alert-portal alert-portal-danger">
					<i class="fa-solid fa-triangle-exclamation fa-lg"></i>
					<span><fmt:message key="${mensagemErro}" /></span>
				</div>
			</c:if>

			<!-- Tabela de Coordenadores -->
			<div class="card-portal overflow-hidden">
				<div class="table-responsive">
					<table class="table-portal mb-0">
						<thead>
							<tr>
								<th style="width: 70px;">ID</th>
								<th style="width: 76px;"><fmt:message key="admin.coordenadores.tabela.foto" /></th>
								<th><fmt:message key="admin.coordenadores.tabela.nome" /></th>
								<th><fmt:message key="admin.coordenadores.tabela.email" /></th>
								<th><fmt:message key="admin.coordenadores.tabela.minibio" /></th>
								<th style="width: 110px;"><fmt:message key="admin.coordenadores.tabela.status" /></th>
								<th class="text-end" style="width: 230px;"><fmt:message key="admin.coordenadores.tabela.acoes" /></th>
							</tr>
						</thead>
						<tbody>
							<c:choose>
								<c:when test="${empty listaCoordenadores}">
									<tr>
										<td colspan="7" class="text-center py-4 text-muted">
											<fmt:message key="admin.coordenadores.nenhum" />
										</td>
									</tr>
								</c:when>
								<c:otherwise>
									<c:forEach var="coord" items="${listaCoordenadores}">
										<tr class="${coord.ativo ? '' : 'table-light text-muted'}">
											<td class="text-muted fw-bold">#<c:out value="${coord.id}" /></td>
											<td>
												<c:choose>
													<c:when test="${not empty coord.foto && coord.foto.startsWith('http')}">
														<img src="<c:out value='${coord.foto}' />" alt="<c:out value='${coord.nome}' />" class="avatar-student" style="width: 44px; height: 44px;">
													</c:when>
													<c:otherwise>
														<div class="avatar-placeholder">
															<i class="fa-solid fa-user-tie"></i>
														</div>
													</c:otherwise>
												</c:choose>
											</td>
											<td>
												<strong class="${coord.ativo ? 'text-dark' : 'text-secondary'}">
													<c:out value="${coord.nome}" />
												</strong>
											</td>
											<td class="small">
												<c:out value="${coord.email}" />
											</td>
											<td class="text-secondary small" style="max-width: 320px;">
												<c:out value="${coord.minibio}" />
											</td>
											<td>
												<c:choose>
													<c:when test="${coord.ativo}">
														<span class="badge-portal badge-situacao-andamento">
															<i class="fa-solid fa-circle-check fa-xs"></i>
															<fmt:message key="status.ativo" />
														</span>
													</c:when>
													<c:otherwise>
														<span class="badge-portal" style="background-color: var(--color-danger-subtle); color: var(--color-danger-dark);">
															<i class="fa-solid fa-circle-xmark fa-xs"></i>
															<fmt:message key="status.inativo" />
														</span>
													</c:otherwise>
												</c:choose>
											</td>
											<td class="text-end">
												<div class="d-inline-flex align-items-center gap-2">
													<a class="btn-portal-outline text-decoration-none py-1 px-2 small"
													   href="${pageContext.request.contextPath}/admin/coordenadores?acao=editar&id=${coord.id}">
														<i class="fa-solid fa-pen-to-square"></i>
														<fmt:message key="btn.editar" />
													</a>
													<c:choose>
														<c:when test="${coord.ativo}">
															<form action="${pageContext.request.contextPath}/admin/coordenadores" method="post" class="d-inline"
															      onsubmit="return confirm('<fmt:message key="admin.coordenadores.confirmar.inativar" />');">
																<input type="hidden" name="acao" value="alterarStatus" />
																<input type="hidden" name="id" value="${coord.id}" />
																<input type="hidden" name="ativo" value="false" />
																<button type="submit" class="btn-portal-danger py-1 px-2">
																	<i class="fa-solid fa-user-slash"></i>
																	<fmt:message key="btn.inativar" />
																</button>
															</form>
														</c:when>
														<c:otherwise>
															<form action="${pageContext.request.contextPath}/admin/coordenadores" method="post" class="d-inline"
															      onsubmit="return confirm('<fmt:message key="admin.coordenadores.confirmar.reativar" />');">
																<input type="hidden" name="acao" value="alterarStatus" />
																<input type="hidden" name="id" value="${coord.id}" />
																<input type="hidden" name="ativo" value="true" />
																<button type="submit" class="btn-portal-primary py-1 px-2 small">
																	<i class="fa-solid fa-user-check"></i>
																	<fmt:message key="btn.reativar" />
																</button>
															</form>
														</c:otherwise>
													</c:choose>
												</div>
											</td>
										</tr>
									</c:forEach>
								</c:otherwise>
							</c:choose>
						</tbody>
					</table>
				</div>
			</div>
		</div>
	</main>

	<jsp:include page="/shared/footer.jsp" />

</body>
</html>
