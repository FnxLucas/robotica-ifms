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

	<c:set var="edicao" value="${not empty conquista.id}" />
	<main class="main-content py-5">
		<div class="container" style="max-width: 720px;">
			<div class="card-portal p-4 p-md-5">
				<h1 class="h3 fw-bold mb-4">
					<fmt:message key="${edicao ? 'admin.conquistas.editar' : 'admin.conquistas.nova'}" />
				</h1>
				<c:if test="${empty atividades}">
					<p class="text-muted"><fmt:message key="admin.conquistas.semAtividades" /></p>
				</c:if>
				<form method="post" action="${pageContext.request.contextPath}/admin/conquistas">
					<input type="hidden" name="acao" value="${edicao ? 'atualizar' : 'inserir'}">
					<c:if test="${edicao}">
						<input type="hidden" name="id" value="${conquista.id}">
					</c:if>
					<div class="mb-3">
						<label for="titulo" class="form-label-portal"><fmt:message key="admin.conquistas.titulo" /> *</label>
						<input class="form-control-portal" id="titulo" name="titulo" maxlength="200" required
						       value="<c:out value='${conquista.titulo}' />">
					</div>
					<div class="mb-3">
						<label for="atividadeId" class="form-label-portal"><fmt:message key="conquistas.box.atividade" /> *</label>
						<select class="form-select-portal" id="atividadeId" name="atividadeId" required>
							<option value=""><fmt:message key="admin.conquistas.selecioneAtividade" /></option>
							<c:forEach var="atividade" items="${atividades}">
								<option value="${atividade.id}" ${atividade.id eq conquista.atividade.id ? 'selected' : ''}><c:out value="${atividade.titulo}" /></option>
							</c:forEach>
						</select>
					</div>
					<div class="mb-3">
						<label for="data" class="form-label-portal"><fmt:message key="admin.conquistas.data" /></label>
						<input class="form-control-portal" type="date" id="data" name="data" value="${conquista.data}">
					</div>
					<div class="mb-4">
						<label for="descricao" class="form-label-portal"><fmt:message key="admin.atividades.form.descricao" /></label>
						<textarea class="form-control-portal" id="descricao" name="descricao" rows="4"><c:out value="${conquista.descricao}" /></textarea>
					</div>
					<div class="d-flex justify-content-end gap-2">
						<a class="btn-portal-outline" href="${pageContext.request.contextPath}/admin/conquistas">
							<fmt:message key="btn.cancelar" />
						</a>
						<button type="submit" class="btn-portal-primary" ${empty atividades ? 'disabled' : ''}>
							<fmt:message key="btn.salvar" />
						</button>
					</div>
				</form>
			</div>
		</div>
	</main>

	<jsp:include page="/shared/footer.jsp" />
</body>
</html>
