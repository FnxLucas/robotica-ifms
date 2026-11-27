package robotica.ifms.web;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import robotica.ifms.dao.CoordenadorDAO;
import robotica.ifms.model.Coordenador;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private CoordenadorDAO coordenadorDAO;

	@Override
	public void init() {
		coordenadorDAO = new CoordenadorDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String acao = request.getParameter("acao");

		if ("logout".equals(acao)) {
			HttpSession session = request.getSession(false);
			if (session != null) {
				session.invalidate();
			}
			response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
			response.setHeader("Pragma", "no-cache");
			response.setDateHeader("Expires", 0);
			response.sendRedirect(request.getContextPath() + "/login?logout=true");
			return;
		}

		String erroParam = request.getParameter("erro");
		if ("inativo".equals(erroParam)) {
			request.setAttribute("erro", "login.erro.inativo");
		} else if ("acesso".equals(erroParam)) {
			request.setAttribute("erro", "login.erro.acesso");
		}

		if ("true".equals(request.getParameter("logout"))) {
			request.setAttribute("mensagemSucesso", "login.msg.logout");
		}

		request.getRequestDispatcher("/login.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String email = request.getParameter("email");
		String senha = request.getParameter("senha");

		if (email == null || email.isBlank() || senha == null || senha.isBlank()) {
			request.setAttribute("erro", "login.erro.obrigatorio");
			request.getRequestDispatcher("/login.jsp").forward(request, response);
			return;
		}

		try {
			Coordenador coordenador = coordenadorDAO.fazerLogin(email.trim(), senha);

			if (coordenador != null) {
				HttpSession sessaoAntiga = request.getSession(false);
				Object idiomaAtual = null;
				Object fmtLocale = null;
				if (sessaoAntiga != null) {
					idiomaAtual = sessaoAntiga.getAttribute("currentLocale");
					fmtLocale = sessaoAntiga.getAttribute("javax.servlet.jsp.jstl.fmt.locale.session");
					sessaoAntiga.invalidate();
				}

				HttpSession session = request.getSession(true);
				if (idiomaAtual != null) {
					session.setAttribute("currentLocale", idiomaAtual);
				}
				if (fmtLocale != null) {
					session.setAttribute("javax.servlet.jsp.jstl.fmt.locale.session", fmtLocale);
				}
				coordenador.setSenhaHash(null);
				session.setAttribute("coordenadorLogado", coordenador);

				response.sendRedirect(request.getContextPath() + "/admin/atividades?acao=listar");
			} else {
				Coordenador existente = coordenadorDAO.buscarPorEmail(email.trim());
				if (existente != null && !existente.isAtivo()) {
					request.setAttribute("erro", "login.erro.inativo");
				} else {
					request.setAttribute("erro", "login.erro.credenciais");
				}
				request.getRequestDispatcher("/login.jsp").forward(request, response);
			}
		} catch (SQLException e) {
			throw new ServletException("Erro ao realizar consulta de login no banco de dados", e);
		}
	}
}
