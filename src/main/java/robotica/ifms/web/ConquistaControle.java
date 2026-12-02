package robotica.ifms.web;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import robotica.ifms.dao.AtividadeDAO;
import robotica.ifms.dao.ConquistaDAO;
import robotica.ifms.model.Atividade;
import robotica.ifms.model.Conquista;

@WebServlet("/admin/conquistas")
public class ConquistaControle extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private final ConquistaDAO conquistaDAO = new ConquistaDAO();
	private final AtividadeDAO atividadeDAO = new AtividadeDAO();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String acao = request.getParameter("acao");
		try {
			if (acao == null || "listar".equals(acao)) {
				request.setAttribute("conquistas", conquistaDAO.listarTodas());
				request.getRequestDispatcher("/admin/admin-listar-conquistas.jsp").forward(request, response);
				return;
			}
			switch (acao) {
			case "novo":
				exibirFormulario(request, response, new Conquista());
				break;
			case "editar":
				Conquista conquista = conquistaDAO.buscarPorId(Long.parseLong(request.getParameter("id")));
				if (conquista == null) {
					response.sendError(HttpServletResponse.SC_NOT_FOUND);
					return;
				}
				exibirFormulario(request, response, conquista);
				break;
			case "inserir":
			case "atualizar":
			case "excluir":
				response.setHeader("Allow", "POST");
				response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
				break;
			default:
				response.sendError(HttpServletResponse.SC_BAD_REQUEST);
			}
		} catch (NumberFormatException ex) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
		} catch (SQLException ex) {
			throw new ServletException(ex);
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		String acao = request.getParameter("acao");
		try {
			if ("excluir".equals(acao)) {
				if (!conquistaDAO.excluir(Long.parseLong(request.getParameter("id")))) {
					response.sendError(HttpServletResponse.SC_NOT_FOUND);
					return;
				}
			} else if ("inserir".equals(acao) || "atualizar".equals(acao)) {
				Conquista conquista = lerFormulario(request);
				if (conquista.getTitulo().isEmpty() ||
						conquista.getTitulo().codePointCount(0, conquista.getTitulo().length()) > 200) {
					response.sendError(HttpServletResponse.SC_BAD_REQUEST);
					return;
				}
				if (conquista.getId() == null) {
					conquistaDAO.salvar(conquista);
				} else if (!conquistaDAO.atualizar(conquista)) {
					response.sendError(HttpServletResponse.SC_NOT_FOUND);
					return;
				}
			} else {
				response.sendError(HttpServletResponse.SC_BAD_REQUEST);
				return;
			}
			response.sendRedirect(request.getContextPath() + "/admin/conquistas");
		} catch (NumberFormatException | DateTimeParseException ex) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
		} catch (SQLException ex) {
			if ("23503".equals(ex.getSQLState())) {
				response.sendError(HttpServletResponse.SC_BAD_REQUEST);
				return;
			}
			throw new ServletException(ex);
		}
	}

	private void exibirFormulario(HttpServletRequest request, HttpServletResponse response, Conquista conquista)
			throws SQLException, ServletException, IOException {
		request.setAttribute("conquista", conquista);
		request.setAttribute("atividades", atividadeDAO.listarTodas());
		request.getRequestDispatcher("/admin/admin-nova-conquista.jsp").forward(request, response);
	}

	private Conquista lerFormulario(HttpServletRequest request) {
		Atividade atividade = new Atividade();
		atividade.setId(Long.parseLong(request.getParameter("atividadeId")));
		Long id = "atualizar".equals(request.getParameter("acao"))
			? Long.valueOf(request.getParameter("id")) : null;
		String titulo = request.getParameter("titulo");
		String data = request.getParameter("data");
		String descricao = request.getParameter("descricao");
		return new Conquista(id, atividade, titulo == null ? "" : titulo.trim(),
			data == null || data.isBlank() ? null : LocalDate.parse(data),
			descricao == null || descricao.isBlank() ? null : descricao.trim());
	}
}
