package robotica.ifms.web;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import robotica.ifms.dao.TokenRedefinicaoDAO;
import robotica.ifms.dao.TokenRedefinicaoDAO.StatusToken;
import robotica.ifms.util.SenhaUtil;

@WebServlet("/redefinir-senha")
public class RedefinirSenhaServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final int TAMANHO_MINIMO_SENHA = 6;

	private TokenRedefinicaoDAO tokenDAO;

	@Override
	public void init() {
		tokenDAO = new TokenRedefinicaoDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String tipo = request.getParameter("tipo");
		if (tipo == null || tipo.isBlank()) {
			tipo = request.getParameter("tipoUsuario");
		}
		String token = request.getParameter("token");

		String perfil = tipo != null ? tipo.trim().toUpperCase() : "";
		String tokenLimpo = token != null ? token.trim() : "";

		try {
			StatusToken status = tokenDAO.verificarStatusToken(perfil, tokenLimpo);
			if (status == StatusToken.VALIDO) {
				request.setAttribute("tokenValido", true);
				request.setAttribute("tipoUsuario", perfil);
				request.setAttribute("token", tokenLimpo);
			} else {
				request.setAttribute("tokenValido", false);
				request.setAttribute("mensagemErro", mapearErroStatus(status));
			}
			request.getRequestDispatcher("/publica/publica-redefinir-senha.jsp").forward(request, response);
		} catch (SQLException e) {
			throw new ServletException("Erro ao validar token de redefinição de senha", e);
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String tipo = request.getParameter("tipoUsuario");
		if (tipo == null || tipo.isBlank()) {
			tipo = request.getParameter("tipo");
		}
		String token = request.getParameter("token");
		String novaSenha = request.getParameter("novaSenha");
		String confirmarSenha = request.getParameter("confirmarSenha");

		String perfil = tipo != null ? tipo.trim().toUpperCase() : "";
		String tokenLimpo = token != null ? token.trim() : "";

		request.setAttribute("tipoUsuario", perfil);
		request.setAttribute("token", tokenLimpo);

		try {
			StatusToken statusAtual = tokenDAO.verificarStatusToken(perfil, tokenLimpo);
			if (statusAtual != StatusToken.VALIDO) {
				request.setAttribute("tokenValido", false);
				request.setAttribute("mensagemErro", mapearErroStatus(statusAtual));
				request.getRequestDispatcher("/publica/publica-redefinir-senha.jsp").forward(request, response);
				return;
			}

			if (isBlank(novaSenha) || isBlank(confirmarSenha)) {
				request.setAttribute("tokenValido", true);
				request.setAttribute("mensagemErro", "redefinir.erro.obrigatorio_senha");
				request.getRequestDispatcher("/publica/publica-redefinir-senha.jsp").forward(request, response);
				return;
			}

			if (novaSenha.length() < TAMANHO_MINIMO_SENHA) {
				request.setAttribute("tokenValido", true);
				request.setAttribute("mensagemErro", "senhas.erro.tamanho");
				request.getRequestDispatcher("/publica/publica-redefinir-senha.jsp").forward(request, response);
				return;
			}

			if (!novaSenha.equals(confirmarSenha)) {
				request.setAttribute("tokenValido", true);
				request.setAttribute("mensagemErro", "senhas.erro.confirmacao");
				request.getRequestDispatcher("/publica/publica-redefinir-senha.jsp").forward(request, response);
				return;
			}

			String novoHash = SenhaUtil.gerarHash(novaSenha);
			StatusToken resultado = tokenDAO.consumirTokenERedefinirSenha(perfil, tokenLimpo, novoHash);

			if (resultado == StatusToken.VALIDO) {
				request.setAttribute("redefinicaoConcluida", true);
				request.setAttribute("tokenValido", false);
				request.setAttribute("mensagemSucesso", "redefinir.msg.sucesso");
			} else {
				request.setAttribute("tokenValido", false);
				request.setAttribute("mensagemErro", mapearErroStatus(resultado));
			}

			request.getRequestDispatcher("/publica/publica-redefinir-senha.jsp").forward(request, response);
		} catch (SQLException e) {
			throw new ServletException("Erro ao redefinir senha com token", e);
		}
	}

	private String mapearErroStatus(StatusToken status) {
		switch (status) {
		case EXPIRADO:
			return "redefinir.erro.token_expirado";
		case UTILIZADO:
			return "redefinir.erro.token_utilizado";
		case CONTA_INATIVA:
			return "redefinir.erro.conta_inativa";
		default:
			return "redefinir.erro.token_invalido";
		}
	}

	private boolean isBlank(String value) {
		return value == null || value.isBlank();
	}
}
