package robotica.ifms.web;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import robotica.ifms.dao.CoordenadorDAO;
import robotica.ifms.model.Coordenador;

@WebFilter("/admin/*")
public class FiltroAutenticacao implements Filter {

	private CoordenadorDAO coordenadorDAO;

	@Override
	public void init(FilterConfig filterConfig) {
		this.coordenadorDAO = new CoordenadorDAO();
	}

	@Override
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
			throws IOException, ServletException {

		HttpServletRequest httpRequest = (HttpServletRequest) request;
		HttpServletResponse httpResponse = (HttpServletResponse) response;
		HttpSession session = httpRequest.getSession(false);

		Coordenador coordenadorSessao = null;
		if (session != null) {
			Object attr = session.getAttribute("coordenadorLogado");
			if (attr instanceof Coordenador) {
				coordenadorSessao = (Coordenador) attr;
			}
		}

		if (coordenadorSessao == null || coordenadorSessao.getId() == null) {
			httpResponse.sendRedirect(httpRequest.getContextPath() + "/login?erro=acesso");
			return;
		}

		try {
			Coordenador coordenadorAtual = coordenadorDAO.buscarPorId(coordenadorSessao.getId());
			if (coordenadorAtual == null || !coordenadorAtual.isAtivo()) {
				session.invalidate();
				httpResponse.sendRedirect(httpRequest.getContextPath() + "/login?erro=inativo");
				return;
			}
			coordenadorAtual.setSenhaHash(null);
			session.setAttribute("coordenadorLogado", coordenadorAtual);
		} catch (SQLException e) {
			throw new ServletException("Erro ao verificar status do coordenador autenticado", e);
		}

		httpResponse.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
		httpResponse.setHeader("Pragma", "no-cache");
		httpResponse.setDateHeader("Expires", 0);

		chain.doFilter(request, response);
	}
}
