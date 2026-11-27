<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="${sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR'}">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title><fmt:message key="senhas.titulo" /> — <fmt:message key="app.nome" /></title>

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
			<h1><i class="fa-solid fa-key me-2"></i><fmt:message key="senhas.titulo" /></h1>
			<p><fmt:message key="senhas.subtitulo" /></p>
		</div>
	</section>

	<main class="main-content pb-5">
		<div class="container" style="max-width: 780px;">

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

			<!-- Navegação dos Dois Fluxos ("Uma página, dois fluxos") -->
			<ul class="nav nav-pills nav-fill gap-2 mb-4" id="senhasTabs" role="tablist">
				<li class="nav-item" role="presentation">
					<button class="nav-link active fw-bold py-2" id="alterar-tab" data-bs-toggle="pill" data-bs-target="#fluxo-alterar" type="button" role="tab" aria-controls="fluxo-alterar" aria-selected="true" style="border-radius: var(--radius-md);">
						<i class="fa-solid fa-lock me-2"></i>
						<fmt:message key="senhas.tab.alterar" />
					</button>
				</li>
				<li class="nav-item" role="presentation">
					<button class="nav-link fw-bold py-2 border" id="esqueci-tab" data-bs-toggle="pill" data-bs-target="#fluxo-esqueci" type="button" role="tab" aria-controls="fluxo-esqueci" aria-selected="false" style="border-radius: var(--radius-md);">
						<i class="fa-solid fa-envelope-open-text me-2"></i>
						<fmt:message key="senhas.tab.esqueci" />
					</button>
				</li>
			</ul>

			<div class="tab-content" id="senhasTabsContent">
				<!-- Fluxo 1: Alterar Senha (conhecendo a senha atual) -->
				<div class="tab-pane fade show active" id="fluxo-alterar" role="tabpanel" aria-labelledby="alterar-tab">
					<div class="card-portal p-4 p-md-5">
						<div class="d-flex align-items-center gap-3 mb-4">
							<div class="stat-icon green" style="width: 44px; height: 44px; font-size: 20px;">
								<i class="fa-solid fa-shield-halved"></i>
							</div>
							<div>
								<h3 class="fw-bold m-0" style="color: var(--color-secondary);">
									<fmt:message key="senhas.alterar.titulo" />
								</h3>
								<span class="small text-muted">
									<fmt:message key="senhas.alterar.subtitulo" />
								</span>
							</div>
						</div>

						<form action="${pageContext.request.contextPath}/alterar-senha" method="post">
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
							<div class="mb-3">
								<label for="email" class="form-label-portal">
									<fmt:message key="senhas.form.email" /> *
								</label>
								<input type="email" class="form-control-portal" id="email" name="email" required
								       value="<c:out value='${emailInformado}' />"
								       placeholder="usuario@ifms.edu.br">
							</div>

							<!-- Senha Atual -->
							<div class="mb-3">
								<label for="senhaAtual" class="form-label-portal">
									<fmt:message key="senhas.form.senha_atual" /> *
								</label>
								<input type="password" class="form-control-portal" id="senhaAtual" name="senhaAtual" required
								       placeholder="••••••••">
							</div>

							<div class="row g-3 mb-4">
								<!-- Nova Senha -->
								<div class="col-md-6">
									<label for="novaSenha" class="form-label-portal">
										<fmt:message key="senhas.form.nova_senha" /> *
									</label>
									<input type="password" class="form-control-portal" id="novaSenha" name="novaSenha" required minlength="6"
									       placeholder="••••••••">
									<div class="form-text small text-muted">
										<fmt:message key="senhas.form.nova_senha.ajuda" />
									</div>
								</div>

								<!-- Confirmar Nova Senha -->
								<div class="col-md-6">
									<label for="confirmarSenha" class="form-label-portal">
										<fmt:message key="senhas.form.confirmar_senha" /> *
									</label>
									<input type="password" class="form-control-portal" id="confirmarSenha" name="confirmarSenha" required minlength="6"
									       placeholder="••••••••">
								</div>
							</div>

							<!-- Ações -->
							<div class="d-flex align-items-center justify-content-between flex-wrap gap-2 pt-3 border-top">
								<a href="${pageContext.request.contextPath}/login" class="btn-portal-outline text-decoration-none">
									<i class="fa-solid fa-arrow-left"></i>
									<fmt:message key="senhas.link.login" />
								</a>
								<button type="submit" class="btn-portal-primary">
									<i class="fa-solid fa-check"></i>
									<fmt:message key="senhas.btn.alterar" />
								</button>
							</div>
						</form>
					</div>
				</div>

				<!-- Fluxo 2: Esqueci Minha Senha (Redefinição via E-mail / Token) -->
				<div class="tab-pane fade" id="fluxo-esqueci" role="tabpanel" aria-labelledby="esqueci-tab">
					<div class="card-portal p-4 p-md-5 text-center">
						<div class="stat-icon orange mx-auto mb-3" style="width: 56px; height: 56px; font-size: 24px;">
							<i class="fa-solid fa-envelope-circle-check"></i>
						</div>
						<h3 class="fw-bold mb-2" style="color: var(--color-secondary);">
							<fmt:message key="senhas.esqueci.titulo" />
						</h3>
						<p class="text-secondary small mx-auto mb-4" style="max-width: 520px; line-height: 1.6;">
							<fmt:message key="senhas.esqueci.descricao" />
						</p>
						<div class="d-flex justify-content-center gap-2 flex-wrap">
							<a href="${pageContext.request.contextPath}/esqueci-senha" class="btn-portal-secondary text-decoration-none">
								<i class="fa-solid fa-paper-plane"></i>
								<fmt:message key="senhas.esqueci.btn" />
							</a>
							<a href="${pageContext.request.contextPath}/login" class="btn-portal-outline text-decoration-none">
								<i class="fa-solid fa-arrow-left"></i>
								<fmt:message key="senhas.link.login" />
							</a>
						</div>
					</div>
				</div>
			</div>

		</div>
	</main>

	<jsp:include page="/shared/footer.jsp" />

</body>
</html>
