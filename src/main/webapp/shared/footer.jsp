<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<footer class="lab-footer">
	<div class="container">
		<div class="row gy-4 gx-lg-5">
			<div class="col-lg-4 col-md-6">
				<div class="d-flex align-items-center gap-3 mb-3">
					<span class="lab-brand-mark" style="background-color: var(--ifms-green-deep); border: 1px solid rgba(255,255,255,0.28);" aria-hidden="true">
						<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="square">
							<rect x="4" y="4" width="16" height="16" rx="1"/>
							<path d="M9 1v3M15 1v3M9 20v3M15 20v3M1 9h3M1 15h3M20 9h3M20 15h3"/>
							<rect x="9" y="9" width="6" height="6" fill="currentColor" stroke="none"/>
						</svg>
					</span>
					<div>
						<div class="fw-bold text-white" style="font-family: var(--font-display); font-size: 1.0625rem;">
							<fmt:message key="app.nome" /> — IFMS
						</div>
						<div class="small" style="color: var(--ink-on-green-soft);">
							<fmt:message key="footer.campus" />
						</div>
					</div>
				</div>
				<p class="small mb-3" style="color: var(--ink-on-green-soft); line-height: 1.6;">
					<fmt:message key="footer.instituicao.completa" />
				</p>
				<div class="d-flex align-items-center gap-2 flex-wrap">
					<a href="https://www.instagram.com/robotican.cg/" target="_blank" rel="noopener noreferrer" class="lab-footer-icon-btn">
						<i class="fa-brands fa-instagram" aria-hidden="true"></i>
						<span>@robotican.cg</span>
					</a>
				</div>
			</div>

			<div class="col-lg-2 col-md-6 col-6">
				<p class="lab-footer-heading"><fmt:message key="footer.col.navegacao" /></p>
				<ul class="list-unstyled small mb-0">
					<li><a href="${pageContext.request.contextPath}/inicio"><fmt:message key="nav.inicio" /></a></li>
					<li><a href="${pageContext.request.contextPath}/sobre"><fmt:message key="nav.sobre" /></a></li>
					<li><a href="${pageContext.request.contextPath}/atividades"><fmt:message key="nav.atividades" /></a></li>
					<li><a href="${pageContext.request.contextPath}/conquistas"><fmt:message key="nav.conquistas" /></a></li>
					<li><a href="${pageContext.request.contextPath}/estudantes"><fmt:message key="nav.estudantes" /></a></li>
				</ul>
			</div>

			<div class="col-lg-3 col-md-6 col-6">
				<p class="lab-footer-heading"><fmt:message key="footer.col.academico" /></p>
				<ul class="list-unstyled small mb-0">
					<li class="py-1" style="color: var(--ink-on-green-soft);">TSI — IFMS</li>
					<li class="py-1" style="color: var(--ink-on-green-soft);"><fmt:message key="footer.curso.disciplina" /></li>
					<li><a href="${pageContext.request.contextPath}/sobre#coordenacao"><fmt:message key="footer.link.coordenacao" /></a></li>
					<li>
						<a href="${pageContext.request.contextPath}/login" class="fw-semibold">
							<i class="fa-solid fa-lock me-2" aria-hidden="true"></i>
							<span><fmt:message key="nav.admin" /></span>
						</a>
					</li>
				</ul>
			</div>

			<div class="col-lg-3 col-md-6">
				<p class="lab-footer-heading"><fmt:message key="footer.col.contato" /></p>
				<div class="small d-flex flex-column gap-2" style="color: var(--ink-on-green-soft);">
					<div class="d-flex align-items-start gap-2">
						<i class="fa-solid fa-location-dot mt-1 text-white" aria-hidden="true"></i>
						<span>R. Taquari — Campo Grande, MS</span>
					</div>
					<div class="d-flex align-items-center gap-2">
						<i class="fa-solid fa-envelope text-white" aria-hidden="true"></i>
						<a href="mailto:robotica.cg@ifms.edu.br">robotica.cg@ifms.edu.br</a>
					</div>
					<div class="d-flex align-items-center gap-2">
						<i class="fa-solid fa-building-columns text-white" aria-hidden="true"></i>
						<span><fmt:message key="footer.campus" /></span>
					</div>
				</div>
			</div>
		</div>

		<div class="lab-footer-bottom">
			<span>&copy; 2026 <fmt:message key="app.nome" /> — <fmt:message key="app.instituicao" />. <fmt:message key="footer.direitos" /></span>
			<span><fmt:message key="footer.disciplina" /></span>
		</div>
	</div>
</footer>

<script src="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/js/bootstrap.bundle.min.js" defer></script>
