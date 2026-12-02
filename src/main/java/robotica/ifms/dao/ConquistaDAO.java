package robotica.ifms.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import robotica.ifms.config.PostgreSQLConnectionFactory;
import robotica.ifms.model.Atividade;
import robotica.ifms.model.Conquista;
import robotica.ifms.model.Coordenador;

public class ConquistaDAO {

	private static final String SELECT_BASE =
		"SELECT c.id, c.titulo, c.data, c.descricao, " +
		"a.id AS ativ_id, a.titulo AS ativ_titulo, a.tipo AS ativ_tipo, " +
		"coord.id AS coord_id, coord.nome AS coord_nome " +
		"FROM conquista c " +
		"LEFT JOIN atividade a ON c.atividade_id = a.id " +
		"LEFT JOIN coordenador coord ON a.coordenador_id = coord.id ";

	private static final String ORDEM = " ORDER BY c.data DESC, c.id DESC";

	private static final String COUNT = "SELECT COUNT(*) FROM conquista";

	public List<Conquista> listarTodas() throws SQLException {
		return consultar("", null);
	}

	public List<Conquista> listarPorAtividade(Long atividadeId) throws SQLException {
		return consultar("WHERE c.atividade_id = ?", atividadeId);
	}

	public Conquista buscarPorId(Long id) throws SQLException {
		List<Conquista> conquistas = consultar("WHERE c.id = ?", id);
		return conquistas.isEmpty() ? null : conquistas.get(0);
	}

	private List<Conquista> consultar(String filtro, Long id) throws SQLException {
		List<Conquista> conquistas = new ArrayList<>();
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(SELECT_BASE + filtro + ORDEM)) {
			if (id != null) {
				statement.setLong(1, id);
			}
			try (ResultSet rs = statement.executeQuery()) {
				while (rs.next()) {
					conquistas.add(mapear(rs));
				}
			}
		}
		return conquistas;
	}

	private Conquista mapear(ResultSet rs) throws SQLException {
		Conquista conquista = new Conquista();
		conquista.setId(rs.getLong("id"));
		conquista.setTitulo(rs.getString("titulo"));
		Date data = rs.getDate("data");
		if (data != null) {
			conquista.setData(data.toLocalDate());
		}
		conquista.setDescricao(rs.getString("descricao"));

		long ativId = rs.getLong("ativ_id");
		if (!rs.wasNull()) {
			Atividade atividade = new Atividade();
			atividade.setId(ativId);
			atividade.setTitulo(rs.getString("ativ_titulo"));
			atividade.setTipo(rs.getString("ativ_tipo"));

			long coordId = rs.getLong("coord_id");
			if (!rs.wasNull()) {
				Coordenador coordenador = new Coordenador();
				coordenador.setId(coordId);
				coordenador.setNome(rs.getString("coord_nome"));
				atividade.setCoordenador(coordenador);
			}
			conquista.setAtividade(atividade);
		}
		return conquista;
	}

	public void salvar(Conquista conquista) throws SQLException {
		String sql = "INSERT INTO conquista (atividade_id, titulo, data, descricao) VALUES (?, ?, ?, ?)";
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(sql)) {
			preencher(statement, conquista);
			statement.executeUpdate();
		}
	}

	public boolean atualizar(Conquista conquista) throws SQLException {
		String sql = "UPDATE conquista SET atividade_id = ?, titulo = ?, data = ?, descricao = ? WHERE id = ?";
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(sql)) {
			preencher(statement, conquista);
			statement.setLong(5, conquista.getId());
			return statement.executeUpdate() == 1;
		}
	}

	public boolean excluir(Long id) throws SQLException {
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement("DELETE FROM conquista WHERE id = ?")) {
			statement.setLong(1, id);
			return statement.executeUpdate() == 1;
		}
	}

	private void preencher(PreparedStatement statement, Conquista conquista) throws SQLException {
		statement.setLong(1, conquista.getAtividade().getId());
		statement.setString(2, conquista.getTitulo());
		statement.setDate(3, conquista.getData() == null ? null : Date.valueOf(conquista.getData()));
		statement.setString(4, conquista.getDescricao());
	}

	public long contarConquistas() throws SQLException {
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(COUNT);
		     ResultSet rs = statement.executeQuery()) {
			if (rs.next()) {
				return rs.getLong(1);
			}
		}
		return 0;
	}
}
