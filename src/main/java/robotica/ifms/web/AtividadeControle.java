package robotica.ifms.web;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import robotica.ifms.dao.AtividadeDAO;
import robotica.ifms.dao.CoordenadorDAO;
import robotica.ifms.dao.PeriodoLetivoDAO;
import robotica.ifms.model.Atividade;
import robotica.ifms.model.Coordenador;
import robotica.ifms.model.PeriodoLetivo;

@WebServlet("/admin/atividades")
public class AtividadeControle extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private AtividadeDAO atividadeDAO;
	private CoordenadorDAO coordenadorDAO;
	private PeriodoLetivoDAO periodoLetivoDAO;

	@Override
	public void init() {
		atividadeDAO = new AtividadeDAO();
		coordenadorDAO = new CoordenadorDAO();
		periodoLetivoDAO = new PeriodoLetivoDAO();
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
				listarAtividades(request, response);
				break;
			case "novo":
				novaAtividade(request, response);
				break;
			case "inserir":
				gravarAtividade(request, response);
				break;
			case "editar":
				editarAtividade(request, response);
				break;
			case "atualizar":
				atualizarAtividade(request, response);
				break;
			case "apagar":
				apagarAtividade(request, response);
				break;
			default:
				listarAtividades(request, response);
				break;
			}
		} catch (Exception ex) {
			throw new ServletException(ex);
		}
	}

	private void listarAtividades(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, ServletException, IOException {
		List<Atividade> atividades = atividadeDAO.listarTodas();
		request.setAttribute("listaAtividades", atividades);

		String sucesso = request.getParameter("sucesso");
		String atualizado = request.getParameter("atualizado");
		String excluido = request.getParameter("excluido");
		String erro = request.getParameter("erro");

		if ("true".equals(sucesso)) {
			request.setAttribute("mensagemSucesso", "admin.atividades.msg.sucesso");
		} else if ("true".equals(atualizado)) {
			request.setAttribute("mensagemSucesso", "admin.atividades.msg.atualizada");
		} else if ("true".equals(excluido)) {
			request.setAttribute("mensagemSucesso", "admin.atividades.msg.excluida");
		}

		if ("nao_encontrada".equals(erro)) {
			request.setAttribute("mensagemErro", "admin.atividades.msg.nao_encontrada");
		}

		RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/admin-listar-atividades.jsp");
		dispatcher.forward(request, response);
	}

	private void novaAtividade(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, ServletException, IOException {
		List<Coordenador> coordenadores = coordenadorDAO.listarAtivos();
		List<PeriodoLetivo> periodos = periodoLetivoDAO.listarTodos();

		request.setAttribute("coordenadores", coordenadores);
		request.setAttribute("periodos", periodos);

		RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/admin-nova-atividade.jsp");
		dispatcher.forward(request, response);
	}

	private void editarAtividade(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, ServletException, IOException {
		String idParam = request.getParameter("id");
		if (idParam == null || idParam.isBlank()) {
			response.sendRedirect(request.getContextPath() + "/admin/atividades?acao=listar&erro=nao_encontrada");
			return;
		}

		Long id;
		try {
			id = Long.parseLong(idParam.trim());
		} catch (NumberFormatException e) {
			response.sendRedirect(request.getContextPath() + "/admin/atividades?acao=listar&erro=nao_encontrada");
			return;
		}

		Atividade atividade = atividadeDAO.buscarPorId(id);
		if (atividade == null) {
			response.sendRedirect(request.getContextPath() + "/admin/atividades?acao=listar&erro=nao_encontrada");
			return;
		}

		carregarFormularioEdicao(request, atividade);
		RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/admin-nova-atividade.jsp");
		dispatcher.forward(request, response);
	}

	private void gravarAtividade(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, ServletException, IOException {
		Atividade atividade = extrairAtividade(request);
		List<Long> periodosIds = extrairPeriodosIds(request);

		String erroValidacao = validarAtividade(atividade, periodosIds);
		if (erroValidacao != null) {
			request.setAttribute("atividade", atividade);
			request.setAttribute("periodosSelecionados", new HashSet<>(periodosIds));
			request.setAttribute("coordenadores", coordenadorDAO.listarAtivos());
			request.setAttribute("periodos", periodoLetivoDAO.listarTodos());
			request.setAttribute("mensagemErro", erroValidacao);
			request.getRequestDispatcher("/admin/admin-nova-atividade.jsp").forward(request, response);
			return;
		}

		atividadeDAO.salvar(atividade, periodosIds);
		response.sendRedirect(request.getContextPath() + "/admin/atividades?acao=listar&sucesso=true");
	}

	private void atualizarAtividade(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, ServletException, IOException {
		String idParam = request.getParameter("id");
		if (idParam == null || idParam.isBlank()) {
			response.sendRedirect(request.getContextPath() + "/admin/atividades?acao=listar&erro=nao_encontrada");
			return;
		}

		Long id;
		try {
			id = Long.parseLong(idParam.trim());
		} catch (NumberFormatException e) {
			response.sendRedirect(request.getContextPath() + "/admin/atividades?acao=listar&erro=nao_encontrada");
			return;
		}

		Atividade atividade = extrairAtividade(request);
		atividade.setId(id);
		List<Long> periodosIds = extrairPeriodosIds(request);
		boolean simularFalha = "true".equals(request.getParameter("simularFalha"));

		String erroValidacao = validarAtividade(atividade, periodosIds);
		if (erroValidacao != null) {
			request.setAttribute("atividade", atividade);
			request.setAttribute("periodosSelecionados", new HashSet<>(periodosIds));
			request.setAttribute("coordenadores", coordenadorDAO.listarTodos());
			request.setAttribute("periodos", periodoLetivoDAO.listarTodos());
			request.setAttribute("mensagemErro", erroValidacao);
			request.getRequestDispatcher("/admin/admin-nova-atividade.jsp").forward(request, response);
			return;
		}

		try {
			atividadeDAO.atualizar(atividade, periodosIds, simularFalha);
			response.sendRedirect(request.getContextPath() + "/admin/atividades?acao=listar&atualizado=true");
		} catch (SQLException e) {
			Atividade estadoPersistido = atividadeDAO.buscarPorId(id);
			if (estadoPersistido == null) {
				response.sendRedirect(request.getContextPath() + "/admin/atividades?acao=listar&erro=nao_encontrada");
				return;
			}
			carregarFormularioEdicao(request, estadoPersistido);
			request.setAttribute("mensagemErro",
					simularFalha ? "admin.atividades.msg.rollback" : "admin.atividades.msg.erro_transacao");
			request.getRequestDispatcher("/admin/admin-nova-atividade.jsp").forward(request, response);
		}
	}

	private void apagarAtividade(HttpServletRequest request, HttpServletResponse response)
			throws SQLException, IOException {
		String idParam = request.getParameter("id");
		if (idParam != null && !idParam.isBlank()) {
			long id = Long.parseLong(idParam);
			atividadeDAO.excluir(id);
		}
		response.sendRedirect(request.getContextPath() + "/admin/atividades?acao=listar&excluido=true");
	}

	private void carregarFormularioEdicao(HttpServletRequest request, Atividade atividade) throws SQLException {
		Set<Long> periodosSelecionados = new HashSet<>();
		if (atividade.getPeriodos() != null) {
			for (PeriodoLetivo p : atividade.getPeriodos()) {
				periodosSelecionados.add(p.getId());
			}
		}
		request.setAttribute("atividade", atividade);
		request.setAttribute("periodosSelecionados", periodosSelecionados);
		request.setAttribute("coordenadores", coordenadorDAO.listarTodos());
		request.setAttribute("periodos", periodoLetivoDAO.listarTodos());
	}

	private Atividade extrairAtividade(HttpServletRequest request) {
		String titulo = request.getParameter("titulo");
		String tipo = request.getParameter("tipo");
		String descricao = request.getParameter("descricao");
		String dataInicioStr = request.getParameter("dataInicio");
		String dataFimStr = request.getParameter("dataFim");
		String situacao = request.getParameter("situacao");
		String coordenadorIdStr = request.getParameter("coordenadorId");

		Atividade atividade = new Atividade();
		atividade.setTitulo(titulo != null ? titulo.trim() : null);
		atividade.setTipo(tipo != null && !tipo.isBlank() ? tipo.trim() : "Projeto");
		atividade.setDescricao(descricao != null ? descricao.trim() : "");
		atividade.setSituacao(situacao != null && !situacao.isBlank() ? situacao.trim() : "Planejada");

		if (dataInicioStr != null && !dataInicioStr.isBlank()) {
			atividade.setDataInicio(parseData(dataInicioStr.trim()));
		}
		if (dataFimStr != null && !dataFimStr.isBlank()) {
			atividade.setDataFim(parseData(dataFimStr.trim()));
		}
		if (coordenadorIdStr != null && !coordenadorIdStr.isBlank()) {
			Coordenador coord = new Coordenador();
			coord.setId(Long.parseLong(coordenadorIdStr.trim()));
			atividade.setCoordenador(coord);
		}
		return atividade;
	}

	private List<Long> extrairPeriodosIds(HttpServletRequest request) {
		String[] periodosParams = request.getParameterValues("periodos");
		List<Long> periodosIds = new ArrayList<>();
		if (periodosParams != null) {
			for (String pId : periodosParams) {
				if (pId != null && !pId.isBlank()) {
					periodosIds.add(Long.parseLong(pId.trim()));
				}
			}
		}
		return periodosIds;
	}

	private String validarAtividade(Atividade atividade, List<Long> periodosIds) {
		if (atividade.getTitulo() == null || atividade.getTitulo().isBlank()
				|| atividade.getDescricao() == null || atividade.getDescricao().isBlank()
				|| atividade.getDataInicio() == null
				|| atividade.getCoordenador() == null || atividade.getCoordenador().getId() == null) {
			return "admin.atividades.msg.obrigatorio";
		}
		if (periodosIds == null || periodosIds.isEmpty()) {
			return "admin.atividades.msg.erro_periodos";
		}
		if (atividade.getDataFim() != null && atividade.getDataFim().isBefore(atividade.getDataInicio())) {
			return "admin.atividades.msg.erro_datas";
		}
		return null;
	}

	private LocalDate parseData(String dataStr) {
		try {
			if (dataStr.contains("-")) {
				return LocalDate.parse(dataStr);
			} else if (dataStr.contains("/")) {
				DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
				return LocalDate.parse(dataStr, formatter);
			}
		} catch (Exception e) {
			return null;
		}
		return null;
	}
}
