package robotica.ifms.web;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Locale;
import java.util.regex.Pattern;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import robotica.ifms.dao.EstudanteDAO;
import robotica.ifms.model.Estudante;
import robotica.ifms.util.SenhaUtil;

@WebServlet("/admin/estudantes")
public class EstudanteControle extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final int TAMANHO_MINIMO_SENHA = 6;
	private static final int TAMANHO_MAXIMO_NOME = 150;
	private static final int TAMANHO_MAXIMO_EMAIL = 254;
	private static final int TAMANHO_MAXIMO_FOTO = 500;
	private static final Pattern EMAIL_INSTITUCIONAL = Pattern.compile(
			"^[A-Z0-9.!#$%&'*+/=?^_`{|}~-]+@estudantes?\\.ifms\\.edu\\.br$",
			Pattern.CASE_INSENSITIVE);

	private EstudanteDAO estudanteDAO;

	@Override
	public void init() {
		estudanteDAO = new EstudanteDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String acao = obterAcao(request);
		try {
			switch (acao) {
			case "novo":
				novoEstudante(request, response);
				break;
			case "editar":
				editarEstudante(request, response);
				break;
			case "inserir":
			case "atualizar":
			case "alterarStatus":
				response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
				break;
			default:
				listarEstudantes(request, response);
				break;
			}
		} catch (SQLException e) {
			throw new ServletException("Erro ao consultar estudantes", e);
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String acao = obterAcao(request);
		try {
			switch (acao) {
			case "inserir":
				inserirEstudante(request, response);
				break;
			case "atualizar":
				atualizarEstudante(request, response);
				break;
			case "alterarStatus":
				alterarStatusEstudante(request, response);
				break;
			default:
				response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
				break;
			}
		} catch (SQLException e) {
			throw new ServletException("Erro ao salvar estudante", e);
		}
	}

	private void listarEstudantes(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, ServletException, IOException {
		List<Estudante> estudantes = estudanteDAO.listarTodos();
		request.setAttribute("listaEstudantes", estudantes);

		String msg = request.getParameter("msg");
		if ("cadastrado".equals(msg)) {
			request.setAttribute("mensagemSucesso", "admin.estudantes.msg.sucesso");
		} else if ("atualizado".equals(msg)) {
			request.setAttribute("mensagemSucesso", "admin.estudantes.msg.atualizado");
		} else if ("inativado".equals(msg)) {
			request.setAttribute("mensagemSucesso", "admin.estudantes.msg.inativado");
		} else if ("reativado".equals(msg)) {
			request.setAttribute("mensagemSucesso", "admin.estudantes.msg.reativado");
		} else if ("nao_encontrado".equals(msg)) {
			request.setAttribute("mensagemErro", "admin.estudantes.msg.nao_encontrado");
		}

		request.getRequestDispatcher("/admin/admin-listar-estudantes.jsp").forward(request, response);
	}

	private void novoEstudante(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setAttribute("estudante", new Estudante());
		request.setAttribute("modoEdicao", false);
		request.setAttribute("exigirSenhaInicial", true);
		request.getRequestDispatcher("/admin/admin-novo-estudante.jsp").forward(request, response);
	}

	private void editarEstudante(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, ServletException, IOException {
		Long id = parseId(request.getParameter("id"));
		if (id == null) {
			redirecionarLista(response, request, "nao_encontrado");
			return;
		}

		Estudante estudante = estudanteDAO.buscarPorId(id);
		if (estudante == null) {
			redirecionarLista(response, request, "nao_encontrado");
			return;
		}

		boolean exigirSenhaInicial = estudante.getSenhaHash() == null || estudante.getSenhaHash().isBlank();
		estudante.setSenhaHash(null);
		request.setAttribute("estudante", estudante);
		request.setAttribute("modoEdicao", true);
		request.setAttribute("exigirSenhaInicial", exigirSenhaInicial);
		request.getRequestDispatcher("/admin/admin-novo-estudante.jsp").forward(request, response);
	}

	private void inserirEstudante(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, ServletException, IOException {
		Estudante estudante = lerPerfil(request);
		String senha = request.getParameter("senhaInicial");
		String erro = validarPerfil(estudante);
		if (erro == null && (senha == null || senha.length() < TAMANHO_MINIMO_SENHA)) {
			erro = "admin.estudantes.msg.senha_curta";
		}
		if (erro == null && estudanteDAO.emailExiste(estudante.getEmail(), null)) {
			erro = "admin.estudantes.msg.email_duplicado";
		}
		if (erro != null) {
			mostrarFormulario(request, response, estudante, false, true, erro);
			return;
		}

		estudante.setSenhaHash(SenhaUtil.gerarHash(senha));
		estudanteDAO.salvar(estudante);
		redirecionarLista(response, request, "cadastrado");
	}

	private void atualizarEstudante(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, ServletException, IOException {
		Long id = parseId(request.getParameter("id"));
		if (id == null) {
			redirecionarLista(response, request, "nao_encontrado");
			return;
		}

		Estudante existente = estudanteDAO.buscarPorId(id);
		if (existente == null) {
			redirecionarLista(response, request, "nao_encontrado");
			return;
		}

		Estudante estudante = lerPerfil(request);
		estudante.setId(id);
		estudante.setAtivo(existente.isAtivo());
		estudante.setFoto(existente.getFoto());
		boolean exigirSenhaInicial = existente.getSenhaHash() == null || existente.getSenhaHash().isBlank();
		String senha = request.getParameter("senhaInicial");
		String erro = validarPerfil(estudante);
		if (erro == null && exigirSenhaInicial && (senha == null || senha.length() < TAMANHO_MINIMO_SENHA)) {
			erro = "admin.estudantes.msg.senha_curta";
		}
		if (erro == null && estudanteDAO.emailExiste(estudante.getEmail(), id)) {
			erro = "admin.estudantes.msg.email_duplicado";
		}
		if (erro != null) {
			mostrarFormulario(request, response, estudante, true, exigirSenhaInicial, erro);
			return;
		}

		String senhaHashSeFaltante = exigirSenhaInicial ? SenhaUtil.gerarHash(senha) : null;
		if (!estudanteDAO.atualizar(estudante, senhaHashSeFaltante)) {
			redirecionarLista(response, request, "nao_encontrado");
			return;
		}
		redirecionarLista(response, request, "atualizado");
	}

	private void alterarStatusEstudante(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, IOException {
		Long id = parseId(request.getParameter("id"));
		String ativoParam = request.getParameter("ativo");
		if (id == null || !("true".equalsIgnoreCase(ativoParam) || "false".equalsIgnoreCase(ativoParam))) {
			redirecionarLista(response, request, "nao_encontrado");
			return;
		}

		boolean ativo = Boolean.parseBoolean(ativoParam);
		if (!estudanteDAO.alterarStatusAtivo(id, ativo)) {
			redirecionarLista(response, request, "nao_encontrado");
			return;
		}
		redirecionarLista(response, request, ativo ? "reativado" : "inativado");
	}

	private Estudante lerPerfil(HttpServletRequest request) {
		Estudante estudante = new Estudante();
		estudante.setNome(trimOrNull(request.getParameter("nome")));
		estudante.setEmail(normalizarEmail(request.getParameter("email")));
		estudante.setMinibio(trimOrNull(request.getParameter("minibio")));
		estudante.setFoto(trimOrNull(request.getParameter("foto")));
		return estudante;
	}

	private String validarPerfil(Estudante estudante) {
		if (estudante.getNome() == null) {
			return "admin.estudantes.msg.nome_obrigatorio";
		}
		if (estudante.getNome().length() > TAMANHO_MAXIMO_NOME) {
			return "admin.estudantes.msg.nome_longo";
		}
		if (estudante.getFoto() != null && estudante.getFoto().length() > TAMANHO_MAXIMO_FOTO) {
			return "admin.estudantes.msg.foto_longa";
		}
		if (estudante.getEmail() == null) {
			return "admin.estudantes.msg.email_obrigatorio";
		}
		if (!emailInstitucionalValido(estudante.getEmail())) {
			return "admin.estudantes.msg.email_invalido";
		}
		return null;
	}

	private boolean emailInstitucionalValido(String email) {
		if (email == null || email.length() > TAMANHO_MAXIMO_EMAIL || !EMAIL_INSTITUCIONAL.matcher(email).matches()) {
			return false;
		}
		String parteLocal = email.substring(0, email.indexOf('@'));
		return !parteLocal.startsWith(".") && !parteLocal.endsWith(".") && !parteLocal.contains("..");
	}

	private String normalizarEmail(String email) {
		String valor = trimOrNull(email);
		return valor == null ? null : valor.toLowerCase(Locale.ROOT);
	}

	private String trimOrNull(String valor) {
		if (valor == null) {
			return null;
		}
		String trimmed = valor.trim();
		return trimmed.isEmpty() ? null : trimmed;
	}

	private Long parseId(String valor) {
		if (valor == null || valor.isBlank()) {
			return null;
		}
		try {
			long id = Long.parseLong(valor.trim());
			return id > 0 ? id : null;
		} catch (NumberFormatException e) {
			return null;
		}
	}

	private void mostrarFormulario(HttpServletRequest request, HttpServletResponse response,
			Estudante estudante, boolean modoEdicao, boolean exigirSenhaInicial, String mensagemErro)
			throws ServletException, IOException {
		estudante.setSenhaHash(null);
		request.setAttribute("estudante", estudante);
		request.setAttribute("modoEdicao", modoEdicao);
		request.setAttribute("exigirSenhaInicial", exigirSenhaInicial);
		request.setAttribute("mensagemErro", mensagemErro);
		RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/admin-novo-estudante.jsp");
		dispatcher.forward(request, response);
	}

	private String obterAcao(HttpServletRequest request) {
		String acao = request.getParameter("acao");
		return acao == null || acao.isBlank() ? "listar" : acao;
	}

	private void redirecionarLista(HttpServletResponse response, HttpServletRequest request, String mensagem)
			throws IOException {
		response.sendRedirect(request.getContextPath() + "/admin/estudantes?acao=listar&msg=" + mensagem);
	}
}
