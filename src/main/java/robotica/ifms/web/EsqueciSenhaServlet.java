package robotica.ifms.web;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Locale;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.regex.Pattern;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import jakarta.mail.MessagingException;
import robotica.ifms.dao.CoordenadorDAO;
import robotica.ifms.dao.EstudanteDAO;
import robotica.ifms.dao.TokenRedefinicaoDAO;
import robotica.ifms.dao.TokenRedefinicaoDAO.TokenCriado;
import robotica.ifms.model.Coordenador;
import robotica.ifms.model.Estudante;
import robotica.ifms.service.EmailService;

@WebServlet("/esqueci-senha")
public class EsqueciSenhaServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final Logger LOGGER = Logger.getLogger(EsqueciSenhaServlet.class.getName());
	private static final Pattern PADRAO_EMAIL = Pattern.compile("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$");

	private CoordenadorDAO coordenadorDAO;
	private EstudanteDAO estudanteDAO;
	private TokenRedefinicaoDAO tokenDAO;
	private EmailService emailService;

	@Override
	public void init() {
		coordenadorDAO = new CoordenadorDAO();
		estudanteDAO = new EstudanteDAO();
		tokenDAO = new TokenRedefinicaoDAO();
		emailService = new EmailService();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.getRequestDispatcher("/publica/publica-esqueci-senha.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String tipoUsuario = request.getParameter("tipoUsuario");
		String email = request.getParameter("email");
		String emailLimpo = email != null ? email.trim() : "";

		request.setAttribute("tipoUsuarioSelecionado", tipoUsuario);
		request.setAttribute("emailInformado", emailLimpo);

		if (isBlank(tipoUsuario) || isBlank(emailLimpo)) {
			request.setAttribute("mensagemErro", "redefinir.erro.obrigatorio");
			request.getRequestDispatcher("/publica/publica-esqueci-senha.jsp").forward(request, response);
			return;
		}

		String perfil = tipoUsuario.trim().toUpperCase();
		if (!TokenRedefinicaoDAO.perfilValido(perfil)) {
			request.setAttribute("mensagemErro", "senhas.erro.perfil");
			request.getRequestDispatcher("/publica/publica-esqueci-senha.jsp").forward(request, response);
			return;
		}

		if (emailLimpo.length() > 254 || !PADRAO_EMAIL.matcher(emailLimpo).matches()) {
			request.setAttribute("mensagemErro", "redefinir.erro.email_invalido");
			request.getRequestDispatcher("/publica/publica-esqueci-senha.jsp").forward(request, response);
			return;
		}

		try {
			Long usuarioId = null;
			String nomeUsuario = null;
			String emailDestino = null;

			if ("COORDENADOR".equals(perfil)) {
				Coordenador coordenador = coordenadorDAO.buscarPorEmail(emailLimpo);
				if (coordenador != null && coordenador.isAtivo()) {
					usuarioId = coordenador.getId();
					nomeUsuario = coordenador.getNome();
					emailDestino = coordenador.getEmail();
				}
			} else {
				Estudante estudante = estudanteDAO.buscarPorEmail(emailLimpo);
				if (estudante != null && estudante.isAtivo()) {
					usuarioId = estudante.getId();
					nomeUsuario = estudante.getNome();
					emailDestino = estudante.getEmail();
				}
			}

			if (usuarioId != null) {
				TokenCriado token = tokenDAO.criarToken(perfil, usuarioId);
				Locale locale = resolverLocale(request);
				try {
					emailService.enviarLinkRedefinicao(emailDestino, nomeUsuario, perfil, token.getTokenBruto(), locale,
							request.getContextPath());
				} catch (MessagingException e) {
					LOGGER.log(Level.SEVERE, "Falha ao enviar e-mail de redefinicao de senha; invalidando token recem-criado.", e);
					try {
						tokenDAO.invalidarToken(token.getId());
					} catch (SQLException invEx) {
						LOGGER.log(Level.SEVERE, "Falha ao invalidar token apos erro SMTP", invEx);
					}
				}
			}

			request.setAttribute("mensagemSucesso", "redefinir.esqueci.msg.enviado");
			request.setAttribute("emailInformado", "");
			request.getRequestDispatcher("/publica/publica-esqueci-senha.jsp").forward(request, response);
		} catch (SQLException e) {
			throw new ServletException("Erro ao processar solicitação de redefinição de senha", e);
		}
	}

	private Locale resolverLocale(HttpServletRequest request) {
		HttpSession session = request.getSession(false);
		if (session != null) {
			Object attr = session.getAttribute("currentLocale");
			if (attr instanceof String) {
				String loc = (String) attr;
				if (loc.contains("_")) {
					String[] partes = loc.split("_", 2);
					return new Locale(partes[0], partes[1]);
				}
			}
		}
		return new Locale("pt", "BR");
	}

	private boolean isBlank(String value) {
		return value == null || value.isBlank();
	}
}
