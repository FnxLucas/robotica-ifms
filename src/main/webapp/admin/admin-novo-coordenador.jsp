<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<c:set var="modoEdicao" value="${not empty coordenador && not empty coordenador.id}" />

<!DOCTYPE html>
<html lang="${sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR'}">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>
		<c:choose>
			<c:when test="${modoEdicao}"><fmt:message key="admin.coordenadores.form.editar.titulo" /></c:when>
			<c:otherwise><fmt:message key="admin.coordenadores.form.titulo" /></c:otherwise>
		</c:choose>
		— <fmt:message key="app.nome" />
	</title>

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
				<a href="${pageContext.request.contextPath}/admin/coordenadores?acao=listar" class="btn-portal-outline btn-sm text-decoration-none">
					<i class="fa-solid fa-arrow-left"></i>
					<fmt:message key="btn.voltar" />
				</a>
			</div>

			<!-- Card com Formulário -->
			<div class="card-portal p-4 p-md-5">
				<div class="d-flex align-items-center gap-3 mb-4">
					<div class="stat-icon blue" style="width: 44px; height: 44px; font-size: 20px;">
						<i class="fa-solid ${modoEdicao ? 'fa-user-pen' : 'fa-user-plus'}"></i>
					</div>
					<div>
						<h3 class="fw-bold m-0" style="color: var(--color-secondary);">
							<c:choose>
								<c:when test="${modoEdicao}"><fmt:message key="admin.coordenadores.form.editar.titulo" /></c:when>
								<c:otherwise><fmt:message key="admin.coordenadores.form.titulo" /></c:otherwise>
							</c:choose>
						</h3>
						<span class="small text-muted">
							<c:choose>
								<c:when test="${modoEdicao}"><fmt:message key="admin.coordenadores.form.editar.subtitulo" /></c:when>
								<c:otherwise><fmt:message key="admin.coordenadores.form.subtitulo" /></c:otherwise>
							</c:choose>
						</span>
					</div>
				</div>

				<c:if test="${not empty mensagemErro}">
					<div class="alert-portal alert-portal-danger">
						<i class="fa-solid fa-triangle-exclamation fa-lg"></i>
						<span><fmt:message key="${mensagemErro}" /></span>
					</div>
				</c:if>

				<form action="${pageContext.request.contextPath}/admin/coordenadores" method="post">
					<input type="hidden" name="acao" value="${modoEdicao ? 'atualizar' : 'inserir'}" />
					<c:if test="${modoEdicao}">
						<input type="hidden" name="id" value="${coordenador.id}" />
					</c:if>

					<!-- Nome -->
					<div class="mb-3">
						<label for="nome" class="form-label-portal">
							<fmt:message key="admin.coordenadores.form.nome" /> *
						</label>
						<input type="text" class="form-control-portal" id="nome" name="nome" required
						       value="<c:out value='${coordenador.nome}' />"
						       placeholder="Ex: Prof. Fábio Luiz Faria da Silva">
					</div>

					<!-- E-mail -->
					<div class="mb-3">
						<label for="email" class="form-label-portal">
							<fmt:message key="admin.coordenadores.form.email" /> *
						</label>
						<input type="email" class="form-control-portal" id="email" name="email" required
						       value="<c:out value='${coordenador.email}' />"
						       placeholder="coordenador@ifms.edu.br">
					</div>

					<!-- Senha Inicial (somente no cadastro) -->
					<c:choose>
						<c:when test="${not modoEdicao}">
							<div class="mb-3">
								<label for="senha" class="form-label-portal">
									<fmt:message key="admin.coordenadores.form.senha" /> *
								</label>
								<input type="password" class="form-control-portal" id="senha" name="senha" required minlength="6"
								       placeholder="••••••••">
								<div class="form-text small text-muted">
									<fmt:message key="admin.coordenadores.form.senha.ajuda" />
								</div>
							</div>
						</c:when>
						<c:otherwise>
							<div class="alert alert-light border small text-secondary mb-3">
								<i class="fa-solid fa-shield-halved me-1 text-success"></i>
								<fmt:message key="admin.coordenadores.form.senha.edicao_aviso" />
							</div>
						</c:otherwise>
					</c:choose>

					<!-- Minibio -->
					<div class="mb-3">
						<label for="minibio" class="form-label-portal">
							<fmt:message key="admin.coordenadores.form.minibio" />
						</label>
						<textarea class="form-control-portal" id="minibio" name="minibio" rows="3"><c:out value="${coordenador.minibio}" /></textarea>
					</div>

					<!-- Foto -->
					<div class="mb-4">
						<label for="foto" class="form-label-portal">
							<fmt:message key="admin.coordenadores.form.foto" />
						</label>
						<input type="text" class="form-control-portal" id="foto" name="foto"
						       value="<c:out value='${coordenador.foto}' />"
						       placeholder="https://exemplo.com/foto.jpg ou nome_arquivo.jpg">
					</div>

					<!-- Botões de Ação -->
					<div class="d-flex align-items-center justify-content-end gap-2 pt-3 border-top">
						<a href="${pageContext.request.contextPath}/admin/coordenadores?acao=listar" class="btn-portal-outline text-decoration-none">
							<fmt:message key="btn.cancelar" />
						</a>
						<button type="submit" class="btn-portal-primary">
							<i class="fa-solid fa-check"></i>
							<fmt:message key="admin.coordenadores.form.salvar" />
						</button>
					</div>
				</form>
			</div>
		</div>
	</main>

	<jsp:include page="/shared/footer.jsp" />

</body>
</html>
