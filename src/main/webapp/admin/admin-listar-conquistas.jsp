<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="${sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR'}">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title><fmt:message key="nav.conquistas" /> — <fmt:message key="app.nome" /></title>
	<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/css/bootstrap.min.css">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/tokens.css?v=20261202">
</head>
<body>
	<jsp:include page="/shared/header.jsp">
		<jsp:param name="pagina" value="admin" />
	</jsp:include>

	<main class="main-content py-5">
		<div class="container">
			<div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-4">
				<h1 class="h2 fw-bold mb-0"><fmt:message key="nav.conquistas" /></h1>
				<a class="btn-portal-primary" href="${pageContext.request.contextPath}/admin/conquistas?acao=novo">
					<fmt:message key="admin.conquistas.nova" />
				</a>
			</div>
			<c:choose>
				<c:when test="${empty conquistas}">
					<p class="text-muted"><fmt:message key="conquistas.nenhuma" /></p>
				</c:when>
				<c:otherwise>
					<div class="card-portal table-responsive">
						<table class="table-portal mb-0">
							<thead>
								<tr>
									<th scope="col"><fmt:message key="admin.conquistas.titulo" /></th>
									<th scope="col"><fmt:message key="conquistas.box.atividade" /></th>
									<th scope="col"><fmt:message key="admin.conquistas.data" /></th>
									<th scope="col"><fmt:message key="admin.participacoes.tabela.acoes" /></th>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="conquista" items="${conquistas}">
									<tr>
										<td><c:out value="${conquista.titulo}" /></td>
										<td><c:out value="${conquista.atividade.titulo}" /></td>
										<td><c:out value="${conquista.data}" default="—" /></td>
										<td>
											<div class="d-flex flex-wrap gap-2">
												<a class="btn-portal-outline" href="${pageContext.request.contextPath}/admin/conquistas?acao=editar&amp;id=${conquista.id}">
													<fmt:message key="btn.editar" />
												</a>
												<form method="post" action="${pageContext.request.contextPath}/admin/conquistas">
													<input type="hidden" name="acao" value="excluir">
													<input type="hidden" name="id" value="${conquista.id}">
													<fmt:message key="admin.conquistas.confirmar" var="confirmacao" />
													<button type="submit" class="btn-portal-danger"
													        data-confirmacao="<c:out value='${confirmacao}' />"
													        onclick="return confirm(this.dataset.confirmacao);">
														<fmt:message key="btn.excluir" />
													</button>
												</form>
											</div>
										</td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					</div>
				</c:otherwise>
			</c:choose>
		</div>
	</main>

	<jsp:include page="/shared/footer.jsp" />
</body>
</html>
