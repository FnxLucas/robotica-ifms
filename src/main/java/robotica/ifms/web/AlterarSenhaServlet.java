package robotica.ifms.web;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import robotica.ifms.dao.CoordenadorDAO;
import robotica.ifms.dao.EstudanteDAO;
import robotica.ifms.model.Coordenador;
import robotica.ifms.model.Estudante;
import robotica.ifms.util.SenhaUtil;

@WebServlet(urlPatterns = { "/alterar-senha", "/senhas" })
public class AlterarSenhaServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final int TAMANHO_MINIMO_SENHA = 6;

	private CoordenadorDAO coordenadorDAO;
	private EstudanteDAO estudanteDAO;

	@Override
	public void init() {
		coordenadorDAO = new CoordenadorDAO();
		estudanteDAO = new EstudanteDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.getRequestDispatcher("/publica/publica-senhas.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String tipoUsuario = request.getParameter("tipoUsuario");
		String email = request.getParameter("email");
		String senhaAtual = request.getParameter("senhaAtual");
		String novaSenha = request.getParameter("novaSenha");
		String confirmarSenha = request.getParameter("confirmarSenha");

		request.setAttribute("tipoUsuarioSelecionado", tipoUsuario);
		request.setAttribute("emailInformado", email != null ? email.trim() : "");

		if (isBlank(tipoUsuario) || isBlank(email) || isBlank(senhaAtual)
				|| isBlank(novaSenha) || isBlank(confirmarSenha)) {
			request.setAttribute("mensagemErro", "senhas.erro.obrigatorio");
			request.getRequestDispatcher("/publica/publica-senhas.jsp").forward(request, response);
			return;
		}

		String perfil = tipoUsuario.trim().toUpperCase();
		if (!"ESTUDANTE".equals(perfil) && !"COORDENADOR".equals(perfil)) {
			request.setAttribute("mensagemErro", "senhas.erro.perfil");
			request.getRequestDispatcher("/publica/publica-senhas.jsp").forward(request, response);
			return;
		}

		if (novaSenha.length() < TAMANHO_MINIMO_SENHA) {
			request.setAttribute("mensagemErro", "senhas.erro.tamanho");
			request.getRequestDispatcher("/publica/publica-senhas.jsp").forward(request, response);
			return;
		}

		if (!novaSenha.equals(confirmarSenha)) {
			request.setAttribute("mensagemErro", "senhas.erro.confirmacao");
			request.getRequestDispatcher("/publica/publica-senhas.jsp").forward(request, response);
			return;
		}

		try {
			if ("COORDENADOR".equals(perfil)) {
				Coordenador coordenador = coordenadorDAO.buscarPorEmail(email.trim());
				if (coordenador == null) {
					request.setAttribute("mensagemErro", "senhas.erro.credenciais");
					request.getRequestDispatcher("/publica/publica-senhas.jsp").forward(request, response);
					return;
				}
				if (!coordenador.isAtivo()) {
					request.setAttribute("mensagemErro", "senhas.erro.inativo");
					request.getRequestDispatcher("/publica/publica-senhas.jsp").forward(request, response);
					return;
				}
				if (!SenhaUtil.verificarSenha(senhaAtual, coordenador.getSenhaHash())) {
					request.setAttribute("mensagemErro", "senhas.erro.credenciais");
					request.getRequestDispatcher("/publica/publica-senhas.jsp").forward(request, response);
					return;
				}

				coordenadorDAO.atualizarSenhaHash(coordenador.getId(), SenhaUtil.gerarHash(novaSenha));
			} else {
				Estudante estudante = estudanteDAO.buscarPorEmail(email.trim());
				if (estudante == null) {
					request.setAttribute("mensagemErro", "senhas.erro.credenciais");
					request.getRequestDispatcher("/publica/publica-senhas.jsp").forward(request, response);
					return;
				}
				if (!estudante.isAtivo()) {
					request.setAttribute("mensagemErro", "senhas.erro.inativo");
					request.getRequestDispatcher("/publica/publica-senhas.jsp").forward(request, response);
					return;
				}
				if (!SenhaUtil.verificarSenha(senhaAtual, estudante.getSenhaHash())) {
					request.setAttribute("mensagemErro", "senhas.erro.credenciais");
					request.getRequestDispatcher("/publica/publica-senhas.jsp").forward(request, response);
					return;
				}

				estudanteDAO.atualizarSenhaHash(estudante.getId(), SenhaUtil.gerarHash(novaSenha));
			}

			request.setAttribute("mensagemSucesso", "senhas.msg.sucesso");
			request.setAttribute("emailInformado", "");
			request.getRequestDispatcher("/publica/publica-senhas.jsp").forward(request, response);
		} catch (SQLException e) {
			throw new ServletException("Erro ao alterar senha no banco de dados", e);
		}
	}

	private boolean isBlank(String value) {
		return value == null || value.isBlank();
	}
}
