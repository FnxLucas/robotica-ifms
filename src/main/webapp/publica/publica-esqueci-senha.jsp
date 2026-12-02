<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="${sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR'}">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title><fmt:message key="redefinir.esqueci.titulo" /> — <fmt:message key="app.nome" /></title>

	<!-- Bootstrap & Ícones -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/css/bootstrap.min.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

	<!-- Tokens CSS (Figma portal-robo) -->
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/tokens.css">
</head>
<body>

	<jsp:include page="/shared/header.jsp">
		<jsp:param name="pagina" value="senhas" />
	</jsp:include>

	<!-- Hero da Página -->
	<section class="page-hero-portal">
		<div class="container">
			<h1><i class="fa-solid fa-envelope-open-text me-2"></i><fmt:message key="redefinir.esqueci.titulo" /></h1>
			<p><fmt:message key="redefinir.esqueci.subtitulo" /></p>
		</div>
	</section>

	<main class="main-content pb-5">
		<div class="container" style="max-width: 720px;">

			<!-- Alertas -->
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

			<div class="card-portal p-4 p-md-5">
				<div class="d-flex align-items-center gap-3 mb-4">
					<div class="stat-icon orange" style="width: 44px; height: 44px; font-size: 20px;">
						<i class="fa-solid fa-paper-plane"></i>
					</div>
					<div>
						<h3 class="fw-bold m-0" style="color: var(--color-secondary);">
							<fmt:message key="redefinir.esqueci.card.titulo" />
						</h3>
						<span class="small text-muted">
							<fmt:message key="redefinir.esqueci.card.subtitulo" />
						</span>
					</div>
				</div>

				<form action="${pageContext.request.contextPath}/esqueci-senha" method="post">
					<!-- Perfil -->
					<div class="mb-3">
						<label for="tipoUsuario" class="form-label-portal">
							<fmt:message key="senhas.form.perfil" /> *
						</label>
						<select class="form-select-portal" id="tipoUsuario" name="tipoUsuario" required>
							<option value="ESTUDANTE" ${tipoUsuarioSelecionado == 'ESTUDANTE' ? 'selected' : ''}>
								<fmt:message key="senhas.perfil.estudante" />
							</option>
							<option value="COORDENADOR" ${tipoUsuarioSelecionado == 'COORDENADOR' ? 'selected' : ''}>
								<fmt:message key="senhas.perfil.coordenador" />
							</option>
						</select>
					</div>

					<!-- E-mail -->
					<div class="mb-4">
						<label for="email" class="form-label-portal">
							<fmt:message key="senhas.form.email" /> *
						</label>
						<input type="email" class="form-control-portal" id="email" name="email" required maxlength="254"
						       value="<c:out value='${emailInformado}' />"
						       placeholder="usuario@ifms.edu.br">
						<div class="form-text small text-muted">
							<fmt:message key="redefinir.esqueci.ajuda" />
						</div>
					</div>

					<!-- Ações -->
					<div class="d-flex align-items-center justify-content-between flex-wrap gap-2 pt-3 border-top">
						<div class="d-flex gap-2 flex-wrap">
							<a href="${pageContext.request.contextPath}/alterar-senha" class="btn-portal-outline text-decoration-none">
								<i class="fa-solid fa-key"></i>
								<fmt:message key="redefinir.link.senhas" />
							</a>
							<a href="${pageContext.request.contextPath}/login" class="btn-portal-outline text-decoration-none">
								<i class="fa-solid fa-arrow-left"></i>
								<fmt:message key="senhas.link.login" />
							</a>
						</div>
						<button type="submit" class="btn-portal-primary">
							<i class="fa-solid fa-paper-plane"></i>
							<fmt:message key="redefinir.esqueci.btn" />
						</button>
					</div>
				</form>
			</div>

		</div>
	</main>

	<jsp:include page="/shared/footer.jsp" />

</body>
</html>
