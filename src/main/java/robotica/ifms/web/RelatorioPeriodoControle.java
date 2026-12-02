package robotica.ifms.web;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import robotica.ifms.dao.AtividadeDAO;
import robotica.ifms.dao.PeriodoLetivoDAO;
import robotica.ifms.model.Atividade;
import robotica.ifms.model.PeriodoLetivo;

@WebServlet("/admin/relatorio-periodo")
public class RelatorioPeriodoControle extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private AtividadeDAO atividadeDAO;
	private PeriodoLetivoDAO periodoLetivoDAO;

	@Override
	public void init() {
		atividadeDAO = new AtividadeDAO();
		periodoLetivoDAO = new PeriodoLetivoDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		try {
			List<PeriodoLetivo> periodos = periodoLetivoDAO.listarTodos();
			request.setAttribute("periodos", periodos);

			Set<Integer> anosSet = new LinkedHashSet<>();
			for (PeriodoLetivo p : periodos) {
				if (p.getAno() != null) {
					anosSet.add(p.getAno());
				}
			}

			String anoParam = request.getParameter("ano");
			String semestreParam = request.getParameter("semestre");
			String periodoParam = request.getParameter("periodo");

			Integer anoSelecionado = null;
			Integer semestreSelecionado = null;
			boolean filtroInformado = (anoParam != null && !anoParam.isBlank())
					|| (semestreParam != null && !semestreParam.isBlank())
					|| (periodoParam != null && !periodoParam.isBlank());

			if (periodoParam != null && !periodoParam.isBlank()
					&& (anoParam == null || anoParam.isBlank())
					&& (semestreParam == null || semestreParam.isBlank())) {
				String[] partes = periodoParam.trim().split("[-/]");
				if (partes.length == 2) {
					anoParam = partes[0];
					semestreParam = partes[1];
				}
			}

			if (filtroInformado) {
				try {
					anoSelecionado = Integer.parseInt(anoParam != null ? anoParam.trim() : "");
					semestreSelecionado = Integer.parseInt(semestreParam != null ? semestreParam.trim() : "");
					if (anoSelecionado < 1900 || anoSelecionado > 2100
							|| (semestreSelecionado != 1 && semestreSelecionado != 2)) {
						request.setAttribute("mensagemErro", "admin.relatorio.erro.periodo_invalido");
						anoSelecionado = null;
						semestreSelecionado = null;
					}
				} catch (NumberFormatException e) {
					request.setAttribute("mensagemErro", "admin.relatorio.erro.periodo_invalido");
					anoSelecionado = null;
					semestreSelecionado = null;
				}
			} else if (!periodos.isEmpty()) {
				PeriodoLetivo maisRecente = periodos.get(0);
				anoSelecionado = maisRecente.getAno();
				semestreSelecionado = maisRecente.getSemestre();
			}

			if (anoSelecionado != null) {
				anosSet.add(anoSelecionado);
			}
			List<Integer> anosDisponiveis = new ArrayList<>(anosSet);
			anosDisponiveis.sort(Collections.reverseOrder());
			request.setAttribute("anosDisponiveis", anosDisponiveis);

			List<Atividade> listaAtividades = Collections.emptyList();
			int totalParticipacoes = 0;
			int totalConquistas = 0;

			if (anoSelecionado != null && semestreSelecionado != null) {
				listaAtividades = atividadeDAO.listarRelatorioPorPeriodo(anoSelecionado, semestreSelecionado);
				for (Atividade ativ : listaAtividades) {
					totalParticipacoes += ativ.getParticipacoes().size();
					totalConquistas += ativ.getConquistas().size();
				}
				request.setAttribute("anoSelecionado", anoSelecionado);
				request.setAttribute("semestreSelecionado", semestreSelecionado);
				request.setAttribute("periodoRotulo", anoSelecionado + "/" + semestreSelecionado);
			}

			request.setAttribute("listaAtividades", listaAtividades);
			request.setAttribute("totalAtividades", listaAtividades.size());
			request.setAttribute("totalParticipacoes", totalParticipacoes);
			request.setAttribute("totalConquistas", totalConquistas);

			request.getRequestDispatcher("/admin/admin-relatorio-periodo.jsp").forward(request, response);
		} catch (SQLException e) {
			throw new ServletException("Erro ao gerar relatório de atividades por período letivo", e);
		}
	}
}
