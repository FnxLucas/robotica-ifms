<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="${sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR'}">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title><fmt:message key="admin.estudantes.titulo" /> — <fmt:message key="app.nome" /></title>
	<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/css/bootstrap.min.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/tokens.css">
</head>
<body>
	<jsp:include page="/shared/header.jsp">
		<jsp:param name="pagina" value="admin" />
	</jsp:include>

	<main class="main-content py-5">
		<div class="container">
			<div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">
				<div>
					<span class="badge-portal badge-tipo mb-1">
						<i class="fa-solid fa-lock-open me-1"></i>
						<fmt:message key="admin.badge.gestao" />
					</span>
					<h2 class="fw-bold m-0" style="color: var(--color-secondary);">
						<fmt:message key="admin.estudantes.titulo" />
					</h2>
				</div>
				<a href="${pageContext.request.contextPath}/admin/estudantes?acao=novo" class="btn-portal-primary text-decoration-none">
					<i class="fa-solid fa-user-plus"></i>
					<fmt:message key="admin.estudantes.novo" />
				</a>
			</div>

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

			<div class="card-portal overflow-hidden">
				<div class="table-responsive">
					<table class="table-portal mb-0">
						<thead>
							<tr>
								<th style="width: 70px;">ID</th>
								<th style="width: 76px;"><fmt:message key="admin.estudantes.tabela.foto" /></th>
								<th><fmt:message key="admin.estudantes.tabela.nome" /></th>
								<th><fmt:message key="admin.estudantes.tabela.email" /></th>
								<th><fmt:message key="admin.estudantes.tabela.minibio" /></th>
								<th style="width: 110px;"><fmt:message key="admin.estudantes.tabela.status" /></th>
								<th class="text-end" style="width: 230px;"><fmt:message key="admin.estudantes.tabela.acoes" /></th>
							</tr>
						</thead>
						<tbody>
							<c:choose>
								<c:when test="${empty listaEstudantes}">
									<tr><td colspan="7" class="text-center py-4 text-muted"><fmt:message key="estudantes.nenhum" /></td></tr>
								</c:when>
								<c:otherwise>
									<c:forEach var="est" items="${listaEstudantes}">
										<tr class="${est.ativo ? '' : 'table-light text-muted'}">
											<td class="text-muted fw-bold">#<c:out value="${est.id}" /></td>
											<td>
												<c:choose>
													<c:when test="${not empty est.foto && est.foto.startsWith('http')}">
														<img src="<c:out value='${est.foto}' />" alt="<c:out value='${est.nome}' />" class="avatar-student" style="width: 44px; height: 44px;">
													</c:when>
													<c:otherwise><div class="avatar-placeholder"><i class="fa-solid fa-user"></i></div></c:otherwise>
												</c:choose>
											</td>
											<td><strong class="${est.ativo ? 'text-dark' : 'text-secondary'}"><c:out value="${est.nome}" /></strong></td>
											<td class="small"><c:out value="${est.email}" /></td>
											<td class="text-secondary small" style="max-width: 320px;"><c:out value="${est.minibio}" /></td>
											<td>
												<c:choose>
													<c:when test="${est.ativo}"><span class="badge-portal badge-situacao-andamento"><fmt:message key="status.ativo" /></span></c:when>
													<c:otherwise><span class="badge-portal" style="background-color: var(--color-danger-subtle); color: var(--color-danger-dark);"><fmt:message key="status.inativo" /></span></c:otherwise>
												</c:choose>
											</td>
											<td class="text-end">
												<div class="d-inline-flex align-items-center gap-2">
													<a class="btn-portal-outline text-decoration-none py-1 px-2 small" href="${pageContext.request.contextPath}/admin/estudantes?acao=editar&amp;id=${est.id}">
														<i class="fa-solid fa-pen-to-square"></i> <fmt:message key="btn.editar" />
													</a>
													<form action="${pageContext.request.contextPath}/admin/estudantes" method="post" class="d-inline" onsubmit="return confirm('<fmt:message key="admin.estudantes.confirmar.status" />');">
														<input type="hidden" name="acao" value="alterarStatus" />
														<input type="hidden" name="id" value="<c:out value='${est.id}' />" />
														<input type="hidden" name="ativo" value="${est.ativo ? 'false' : 'true'}" />
														<c:choose>
															<c:when test="${est.ativo}"><button type="submit" class="btn-portal-danger py-1 px-2"><i class="fa-solid fa-user-slash"></i> <fmt:message key="btn.inativar" /></button></c:when>
															<c:otherwise><button type="submit" class="btn-portal-primary py-1 px-2 small"><i class="fa-solid fa-user-check"></i> <fmt:message key="btn.reativar" /></button></c:otherwise>
														</c:choose>
													</form>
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
