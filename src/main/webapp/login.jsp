<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html>
<html lang="${fn:replace(sessionScope.currentLocale != null ? sessionScope.currentLocale : 'pt-BR', '_', '-')}">
<head>
	<jsp:include page="/shared/head.jsp" />
	<title><fmt:message key="login.titulo" /> — <fmt:message key="app.nome" /></title>
</head>
<body class="lab-auth-body">

	<main id="main-content" class="lab-auth-main">
		<div class="lab-auth-sheet">
			<div class="d-flex align-items-center gap-3 pb-3 mb-3" style="border-bottom: 1px solid var(--surface-rule);">
				<span class="lab-brand-mark" aria-hidden="true">
					<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="square">
						<rect x="4" y="4" width="16" height="16" rx="1"/>
						<path d="M9 1v3M15 1v3M9 20v3M15 20v3M1 9h3M1 15h3M20 9h3M20 15h3"/>
						<rect x="9" y="9" width="6" height="6" fill="currentColor" stroke="none"/>
					</svg>
				</span>
				<div>
					<span class="lab-brand-title"><fmt:message key="app.nome" /></span>
					<span class="lab-brand-campus">IFMS CG</span>
				</div>
			</div>

			<h1><fmt:message key="login.titulo" /></h1>
			<p class="small mb-4" style="color: var(--ink-secondary); line-height: 1.55;">
				<fmt:message key="login.subtitulo" />
			</p>

			<c:if test="${not empty erro}">
				<div class="lab-alert lab-alert-danger" role="alert">
					<i class="fa-solid fa-triangle-exclamation" aria-hidden="true"></i>
					<span><fmt:message key="${erro}" /></span>
				</div>
			</c:if>

			<c:if test="${not empty mensagemSucesso}">
				<div class="lab-alert lab-alert-success" role="status">
					<i class="fa-solid fa-circle-check" aria-hidden="true"></i>
					<span><fmt:message key="${mensagemSucesso}" /></span>
				</div>
			</c:if>

			<form action="${pageContext.request.contextPath}/login" method="post">
				<div class="mb-3">
					<label for="email" class="lab-form-label">
						<fmt:message key="login.label.email" />
					</label>
					<input type="email" id="email" name="email" class="lab-input" autocomplete="email" placeholder="usuario@ifms.edu.br" value="<c:out value='${param.email}' />" required>
				</div>

				<div class="mb-4">
					<label for="senha" class="lab-form-label">
						<fmt:message key="login.label.senha" />
					</label>
					<input type="password" id="senha" name="senha" class="lab-input" autocomplete="current-password" placeholder="••••••••" required>
				</div>

				<button type="submit" class="lab-btn lab-btn-crimson w-100 mb-3">
					<i class="fa-solid fa-arrow-right-to-bracket" aria-hidden="true"></i>
					<span><fmt:message key="login.btn.entrar" /></span>
				</button>
			</form>

			<div class="pt-3 pb-3 text-center" style="border-top: 1px solid var(--surface-rule);">
				<a href="${pageContext.request.contextPath}/alterar-senha" class="small fw-semibold text-decoration-none d-inline-flex align-items-center gap-2">
					<i class="fa-solid fa-key" aria-hidden="true"></i>
					<span><fmt:message key="login.link.senhas" /></span>
				</a>
			</div>

			<div class="pt-3 text-center" style="border-top: 1px solid var(--surface-rule);">
				<a href="${pageContext.request.contextPath}/inicio" class="small fw-semibold text-decoration-none d-inline-flex align-items-center gap-2" style="color: var(--ink-secondary);">
					<i class="fa-solid fa-arrow-left" aria-hidden="true"></i>
					<span><fmt:message key="login.link.voltar" /></span>
				</a>
			</div>
		</div>
	</main>

</body>
</html>
