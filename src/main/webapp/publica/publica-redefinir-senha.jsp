<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="${sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR'}">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title><fmt:message key="redefinir.titulo" /> — <fmt:message key="app.nome" /></title>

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
			<h1><i class="fa-solid fa-lock-open me-2"></i><fmt:message key="redefinir.titulo" /></h1>
			<p><fmt:message key="redefinir.subtitulo" /></p>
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

			<c:choose>
				<c:when test="${redefinicaoConcluida}">
					<div class="card-portal p-4 p-md-5 text-center">
						<div class="stat-icon green mx-auto mb-3" style="width: 56px; height: 56px; font-size: 24px;">
							<i class="fa-solid fa-circle-check"></i>
						</div>
						<h3 class="fw-bold mb-2" style="color: var(--color-secondary);">
							<fmt:message key="redefinir.concluida.titulo" />
						</h3>
						<p class="text-secondary small mx-auto mb-4" style="max-width: 520px; line-height: 1.6;">
							<fmt:message key="redefinir.concluida.descricao" />
						</p>
						<div class="d-flex justify-content-center gap-2 flex-wrap">
							<a href="${pageContext.request.contextPath}/login" class="btn-portal-primary text-decoration-none">
								<i class="fa-solid fa-right-to-bracket"></i>
								<fmt:message key="senhas.link.login" />
							</a>
							<a href="${pageContext.request.contextPath}/alterar-senha" class="btn-portal-outline text-decoration-none">
								<i class="fa-solid fa-key"></i>
								<fmt:message key="redefinir.link.senhas" />
							</a>
						</div>
					</div>
				</c:when>

				<c:when test="${tokenValido}">
					<div class="card-portal p-4 p-md-5">
						<div class="d-flex align-items-center gap-3 mb-4">
							<div class="stat-icon green" style="width: 44px; height: 44px; font-size: 20px;">
								<i class="fa-solid fa-shield-halved"></i>
							</div>
							<div>
								<h3 class="fw-bold m-0" style="color: var(--color-secondary);">
									<fmt:message key="redefinir.form.titulo" />
								</h3>
								<span class="small text-muted">
									<fmt:message key="redefinir.form.subtitulo" />
								</span>
							</div>
						</div>

						<form action="${pageContext.request.contextPath}/redefinir-senha" method="post">
							<input type="hidden" name="tipoUsuario" value="<c:out value='${tipoUsuario}' />" />
							<input type="hidden" name="token" value="<c:out value='${token}' />" />

							<div class="mb-3">
								<span class="badge-portal badge-tipo">
									<i class="fa-solid fa-user-tag me-1"></i>
									<c:choose>
										<c:when test="${tipoUsuario == 'COORDENADOR'}">
											<fmt:message key="senhas.perfil.coordenador" />
										</c:when>
										<c:otherwise>
											<fmt:message key="senhas.perfil.estudante" />
										</c:otherwise>
									</c:choose>
								</span>
							</div>

							<div class="row g-3 mb-4">
								<div class="col-md-6">
									<label for="novaSenha" class="form-label-portal">
										<fmt:message key="senhas.form.nova_senha" /> *
									</label>
									<input type="password" class="form-control-portal" id="novaSenha" name="novaSenha" required minlength="6"
									       autocomplete="new-password" placeholder="••••••••">
									<div class="form-text small text-muted">
										<fmt:message key="senhas.form.nova_senha.ajuda" />
									</div>
								</div>

								<div class="col-md-6">
									<label for="confirmarSenha" class="form-label-portal">
										<fmt:message key="senhas.form.confirmar_senha" /> *
									</label>
									<input type="password" class="form-control-portal" id="confirmarSenha" name="confirmarSenha" required minlength="6"
									       autocomplete="new-password" placeholder="••••••••">
								</div>
							</div>

							<div class="d-flex align-items-center justify-content-between flex-wrap gap-2 pt-3 border-top">
								<a href="${pageContext.request.contextPath}/login" class="btn-portal-outline text-decoration-none">
									<i class="fa-solid fa-arrow-left"></i>
									<fmt:message key="senhas.link.login" />
								</a>
								<button type="submit" class="btn-portal-primary">
									<i class="fa-solid fa-check"></i>
									<fmt:message key="redefinir.btn.salvar" />
								</button>
							</div>
						</form>
					</div>
				</c:when>

				<c:otherwise>
					<div class="card-portal p-4 p-md-5 text-center">
						<div class="stat-icon orange mx-auto mb-3" style="width: 56px; height: 56px; font-size: 24px;">
							<i class="fa-solid fa-link-slash"></i>
						</div>
						<h3 class="fw-bold mb-2" style="color: var(--color-secondary);">
							<fmt:message key="redefinir.invalido.titulo" />
						</h3>
						<p class="text-secondary small mx-auto mb-4" style="max-width: 520px; line-height: 1.6;">
							<fmt:message key="redefinir.invalido.descricao" />
						</p>
						<div class="d-flex justify-content-center gap-2 flex-wrap">
							<a href="${pageContext.request.contextPath}/esqueci-senha" class="btn-portal-secondary text-decoration-none">
								<i class="fa-solid fa-paper-plane"></i>
								<fmt:message key="redefinir.btn.solicitar_novo" />
							</a>
							<a href="${pageContext.request.contextPath}/login" class="btn-portal-outline text-decoration-none">
								<i class="fa-solid fa-arrow-left"></i>
								<fmt:message key="senhas.link.login" />
							</a>
						</div>
					</div>
				</c:otherwise>
			</c:choose>

		</div>
	</main>

	<jsp:include page="/shared/footer.jsp" />

</body>
</html>
