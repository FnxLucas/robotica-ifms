<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<c:set var="modoEdicao" value="${modoEdicao}" />

<!DOCTYPE html>
<html lang="${sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR'}">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title><c:choose><c:when test="${modoEdicao}"><fmt:message key="admin.estudantes.form.editar.titulo" /></c:when><c:otherwise><fmt:message key="admin.estudantes.form.titulo" /></c:otherwise></c:choose> — <fmt:message key="app.nome" /></title>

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
		<div class="container" style="max-width: 720px;">
			<!-- Botão de Retorno -->
			<div class="mb-3">
				<a href="${pageContext.request.contextPath}/admin/estudantes?acao=listar" class="btn-portal-outline btn-sm">
					<i class="fa-solid fa-arrow-left"></i>
					<fmt:message key="btn.voltar" />
				</a>
			</div>

			<div class="card-portal p-4 p-md-5">
				<div class="d-flex align-items-center gap-3 mb-4">
					<div class="stat-icon green" style="width: 44px; height: 44px; font-size: 20px;">
						<i class="fa-solid ${modoEdicao ? 'fa-user-pen' : 'fa-user-plus'}"></i>
					</div>
					<div>
						<h3 class="fw-bold m-0" style="color: var(--color-secondary);">
							<c:choose><c:when test="${modoEdicao}"><fmt:message key="admin.estudantes.form.editar.titulo" /></c:when><c:otherwise><fmt:message key="admin.estudantes.form.titulo" /></c:otherwise></c:choose>
						</h3>
						<span class="small text-muted">
							<c:choose><c:when test="${modoEdicao}"><fmt:message key="admin.estudantes.form.editar.subtitulo" /></c:when><c:otherwise><fmt:message key="admin.estudantes.form.subtitulo" /></c:otherwise></c:choose>
						</span>
					</div>
				</div>

				<c:if test="${not empty mensagemErro}">
					<div class="alert-portal alert-portal-danger"><i class="fa-solid fa-triangle-exclamation fa-lg"></i> <span><fmt:message key="${mensagemErro}" /></span></div>
				</c:if>

				<form action="${pageContext.request.contextPath}/admin/estudantes" method="post">
					<input type="hidden" name="acao" value="${modoEdicao ? 'atualizar' : 'inserir'}" />
					<c:if test="${modoEdicao}"><input type="hidden" name="id" value="<c:out value='${estudante.id}' />" /></c:if>
					<!-- Nome -->
					<div class="mb-3">
						<label for="nome" class="form-label-portal">
							<fmt:message key="admin.estudantes.form.nome" /> *
						</label>
						<input type="text" class="form-control-portal" id="nome" name="nome" required maxlength="150"
						       value="<c:out value='${estudante.nome}' />">
					</div>

					<div class="mb-3">
						<label for="email" class="form-label-portal"><fmt:message key="admin.estudantes.form.email" /> *</label>
						<input type="email" class="form-control-portal" id="email" name="email" required maxlength="254"
						       pattern="[A-Za-z0-9.!#$%&amp;'*+/=?^_`{|}~-]+@estudantes?\.ifms\.edu\.br"
						       value="<c:out value='${estudante.email}' />" placeholder="nome@estudante.ifms.edu.br">
					</div>

					<c:if test="${exigirSenhaInicial}">
						<div class="mb-3">
							<label for="senhaInicial" class="form-label-portal"><fmt:message key="admin.estudantes.form.senha" /> *</label>
							<input type="password" class="form-control-portal" id="senhaInicial" name="senhaInicial" required minlength="6" autocomplete="new-password">
							<div class="form-text small text-muted"><fmt:message key="admin.estudantes.form.senha.ajuda" /></div>
						</div>
					</c:if>

					<!-- Minibio -->
					<div class="${modoEdicao ? 'mb-4' : 'mb-3'}">
						<label for="minibio" class="form-label-portal">
							<fmt:message key="admin.estudantes.form.minibio" />
						</label>
						<textarea class="form-control-portal" id="minibio" name="minibio" rows="3"><c:out value="${estudante.minibio}" /></textarea>
					</div>

					<c:if test="${not modoEdicao}">
						<!-- Foto -->
						<div class="mb-4">
							<label for="foto" class="form-label-portal">
								<fmt:message key="admin.estudantes.form.foto" />
							</label>
							<input type="text" class="form-control-portal" id="foto" name="foto" maxlength="500"
							       value="<c:out value='${estudante.foto}' />" placeholder="https://exemplo.com/foto.jpg">
						</div>
					</c:if>

					<!-- Botões de Ação -->
					<div class="d-flex align-items-center justify-content-end gap-2 pt-3 border-top">
						<a href="${pageContext.request.contextPath}/admin/estudantes?acao=listar" class="btn-portal-outline">
							<fmt:message key="admin.estudantes.form.cancelar" />
						</a>
						<button type="submit" class="btn-portal-primary">
							<i class="fa-solid fa-check"></i>
							<c:choose><c:when test="${modoEdicao}"><fmt:message key="admin.estudantes.form.atualizar" /></c:when><c:otherwise><fmt:message key="admin.estudantes.form.salvar" /></c:otherwise></c:choose>
						</button>
					</div>
				</form>
			</div>
		</div>
	</main>

	<jsp:include page="/shared/footer.jsp" />

</body>
</html>
