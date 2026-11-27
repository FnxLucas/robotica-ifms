package robotica.ifms.web;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import robotica.ifms.dao.CoordenadorDAO;
import robotica.ifms.model.Coordenador;
import robotica.ifms.util.SenhaUtil;

@WebServlet("/admin/coordenadores")
public class CoordenadorControle extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final int TAMANHO_MINIMO_SENHA = 6;

	private CoordenadorDAO coordenadorDAO;

	@Override
	public void init() {
		coordenadorDAO = new CoordenadorDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		processarRequisicao(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		processarRequisicao(request, response);
	}

	private void processarRequisicao(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String acao = request.getParameter("acao");
		if (acao == null || acao.isBlank()) {
			acao = "listar";
		}

		try {
			switch (acao) {
			case "listar":
				listarCoordenadores(request, response);
				break;
			case "novo":
				novoCoordenador(request, response);
				break;
			case "inserir":
				inserirCoordenador(request, response);
				break;
			case "editar":
				editarCoordenador(request, response);
				break;
			case "atualizar":
				atualizarCoordenador(request, response);
				break;
			case "alterarStatus":
				alterarStatusCoordenador(request, response);
				break;
			default:
				listarCoordenadores(request, response);
				break;
			}
		} catch (Exception ex) {
			throw new ServletException(ex);
		}
	}

	private void listarCoordenadores(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, ServletException, IOException {
		List<Coordenador> coordenadores = coordenadorDAO.listarTodos();
		request.setAttribute("listaCoordenadores", coordenadores);

		String msg = request.getParameter("msg");
		if ("cadastrado".equals(msg)) {
			request.setAttribute("mensagemSucesso", "admin.coordenadores.msg.sucesso");
		} else if ("atualizado".equals(msg)) {
			request.setAttribute("mensagemSucesso", "admin.coordenadores.msg.atualizado");
		} else if ("inativado".equals(msg)) {
			request.setAttribute("mensagemSucesso", "admin.coordenadores.msg.inativado");
		} else if ("reativado".equals(msg)) {
			request.setAttribute("mensagemSucesso", "admin.coordenadores.msg.reativado");
		} else if ("nao_encontrado".equals(msg)) {
			request.setAttribute("mensagemErro", "admin.coordenadores.msg.nao_encontrado");
		}

		RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/admin-listar-coordenadores.jsp");
		dispatcher.forward(request, response);
	}

	private void novoCoordenador(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/admin-novo-coordenador.jsp");
		dispatcher.forward(request, response);
	}

	private void editarCoordenador(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, ServletException, IOException {
		String idParam = request.getParameter("id");
		if (idParam == null || idParam.isBlank()) {
			response.sendRedirect(request.getContextPath() + "/admin/coordenadores?acao=listar&msg=nao_encontrado");
			return;
		}

		Long id;
		try {
			id = Long.parseLong(idParam.trim());
		} catch (NumberFormatException e) {
			response.sendRedirect(request.getContextPath() + "/admin/coordenadores?acao=listar&msg=nao_encontrado");
			return;
		}

		Coordenador coordenador = coordenadorDAO.buscarPorId(id);
		if (coordenador == null) {
			response.sendRedirect(request.getContextPath() + "/admin/coordenadores?acao=listar&msg=nao_encontrado");
			return;
		}

		coordenador.setSenhaHash(null);
		request.setAttribute("coordenador", coordenador);
		RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/admin-novo-coordenador.jsp");
		dispatcher.forward(request, response);
	}

	private void inserirCoordenador(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, ServletException, IOException {
		String nome = trimOrNull(request.getParameter("nome"));
		String email = trimOrNull(request.getParameter("email"));
		String senha = request.getParameter("senha");
		String minibio = trimOrNull(request.getParameter("minibio"));
		String foto = trimOrNull(request.getParameter("foto"));

		Coordenador coordenador = new Coordenador();
		coordenador.setNome(nome);
		coordenador.setEmail(email != null ? email.toLowerCase() : null);
		coordenador.setMinibio(minibio);
		coordenador.setFoto(foto);
		coordenador.setAtivo(true);

		if (nome == null || email == null || senha == null || senha.isBlank()) {
			request.setAttribute("coordenador", coordenador);
			request.setAttribute("mensagemErro", "admin.coordenadores.msg.obrigatorio");
			request.getRequestDispatcher("/admin/admin-novo-coordenador.jsp").forward(request, response);
			return;
		}

		if (senha.length() < TAMANHO_MINIMO_SENHA) {
			request.setAttribute("coordenador", coordenador);
			request.setAttribute("mensagemErro", "admin.coordenadores.msg.senha_curta");
			request.getRequestDispatcher("/admin/admin-novo-coordenador.jsp").forward(request, response);
			return;
		}

		if (coordenadorDAO.emailExiste(email, null)) {
			request.setAttribute("coordenador", coordenador);
			request.setAttribute("mensagemErro", "admin.coordenadores.msg.email_duplicado");
			request.getRequestDispatcher("/admin/admin-novo-coordenador.jsp").forward(request, response);
			return;
		}

		coordenador.setSenhaHash(SenhaUtil.gerarHash(senha));
		coordenadorDAO.salvar(coordenador);

		response.sendRedirect(request.getContextPath() + "/admin/coordenadores?acao=listar&msg=cadastrado");
	}

	private void atualizarCoordenador(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, ServletException, IOException {
		String idParam = request.getParameter("id");
		if (idParam == null || idParam.isBlank()) {
			response.sendRedirect(request.getContextPath() + "/admin/coordenadores?acao=listar&msg=nao_encontrado");
			return;
		}

		Long id;
		try {
			id = Long.parseLong(idParam.trim());
		} catch (NumberFormatException e) {
			response.sendRedirect(request.getContextPath() + "/admin/coordenadores?acao=listar&msg=nao_encontrado");
			return;
		}

		Coordenador existente = coordenadorDAO.buscarPorId(id);
		if (existente == null) {
			response.sendRedirect(request.getContextPath() + "/admin/coordenadores?acao=listar&msg=nao_encontrado");
			return;
		}

		String nome = trimOrNull(request.getParameter("nome"));
		String email = trimOrNull(request.getParameter("email"));
		String minibio = trimOrNull(request.getParameter("minibio"));
		String foto = trimOrNull(request.getParameter("foto"));

		Coordenador coordenador = new Coordenador();
		coordenador.setId(id);
		coordenador.setNome(nome);
		coordenador.setEmail(email != null ? email.toLowerCase() : null);
		coordenador.setMinibio(minibio);
		coordenador.setFoto(foto);
		coordenador.setAtivo(existente.isAtivo());

		if (nome == null || email == null) {
			request.setAttribute("coordenador", coordenador);
			request.setAttribute("mensagemErro", "admin.coordenadores.msg.obrigatorio_edicao");
			request.getRequestDispatcher("/admin/admin-novo-coordenador.jsp").forward(request, response);
			return;
		}

		if (coordenadorDAO.emailExiste(email, id)) {
			request.setAttribute("coordenador", coordenador);
			request.setAttribute("mensagemErro", "admin.coordenadores.msg.email_duplicado");
			request.getRequestDispatcher("/admin/admin-novo-coordenador.jsp").forward(request, response);
			return;
		}

		coordenadorDAO.atualizar(coordenador);

		response.sendRedirect(request.getContextPath() + "/admin/coordenadores?acao=listar&msg=atualizado");
	}

	private void alterarStatusCoordenador(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, IOException {
		String idParam = request.getParameter("id");
		String ativoParam = request.getParameter("ativo");

		if (idParam == null || idParam.isBlank()) {
			response.sendRedirect(request.getContextPath() + "/admin/coordenadores?acao=listar&msg=nao_encontrado");
			return;
		}

		Long id;
		try {
			id = Long.parseLong(idParam.trim());
		} catch (NumberFormatException e) {
			response.sendRedirect(request.getContextPath() + "/admin/coordenadores?acao=listar&msg=nao_encontrado");
			return;
		}

		boolean novoStatus = Boolean.parseBoolean(ativoParam);
		coordenadorDAO.alterarStatusAtivo(id, novoStatus);

		String msg = novoStatus ? "reativado" : "inativado";
		response.sendRedirect(request.getContextPath() + "/admin/coordenadores?acao=listar&msg=" + msg);
	}

	private String trimOrNull(String value) {
		if (value == null) {
			return null;
		}
		String trimmed = value.trim();
		return trimmed.isEmpty() ? null : trimmed;
	}
}
