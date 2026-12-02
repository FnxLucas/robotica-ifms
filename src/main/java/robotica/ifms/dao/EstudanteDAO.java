package robotica.ifms.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import robotica.ifms.config.PostgreSQLConnectionFactory;
import robotica.ifms.model.Atividade;
import robotica.ifms.model.Estudante;
import robotica.ifms.model.Participacao;

public class EstudanteDAO {

	private static final String SELECT_ALL = "SELECT id, nome, minibio, foto, email, ativo FROM estudante ORDER BY ativo DESC, nome ASC";
	private static final String SELECT_BY_ID = "SELECT id, nome, minibio, foto, email, senha_hash, ativo FROM estudante WHERE id = ?";
	private static final String SELECT_BY_EMAIL = "SELECT id, nome, minibio, foto, email, senha_hash, ativo FROM estudante WHERE lower(btrim(email)) = lower(btrim(?))";
	private static final String UPDATE_SENHA_HASH = "UPDATE estudante SET senha_hash = ? WHERE id = ?";
	private static final String INSERT = "INSERT INTO estudante (nome, minibio, foto, email, senha_hash, ativo) VALUES (?, ?, ?, ?, ?, TRUE)";
	private static final String UPDATE = "UPDATE estudante SET nome = ?, minibio = ?, foto = ?, email = ?, senha_hash = COALESCE(senha_hash, ?) WHERE id = ?";
	private static final String UPDATE_STATUS = "UPDATE estudante SET ativo = ? WHERE id = ?";
	private static final String COUNT = "SELECT COUNT(*) FROM estudante";

	public List<Estudante> listarTodos() throws SQLException {
		List<Estudante> estudantes = new ArrayList<>();
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(SELECT_ALL);
		     ResultSet resultSet = statement.executeQuery()) {
			while (resultSet.next()) {
				estudantes.add(new Estudante(
					resultSet.getLong("id"),
					resultSet.getString("nome"),
					resultSet.getString("minibio"),
					resultSet.getString("foto"),
					resultSet.getString("email"),
					null,
					resultSet.getBoolean("ativo")
				));
			}
		}
		return estudantes;
	}

	public Estudante buscarPorId(Long id) throws SQLException {
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(SELECT_BY_ID)) {
			statement.setLong(1, id);
			try (ResultSet resultSet = statement.executeQuery()) {
				if (resultSet.next()) {
					return new Estudante(
						resultSet.getLong("id"),
						resultSet.getString("nome"),
						resultSet.getString("minibio"),
						resultSet.getString("foto"),
						resultSet.getString("email"),
						resultSet.getString("senha_hash"),
						resultSet.getBoolean("ativo")
					);
				}
			}
		}
		return null;
	}

	public Estudante salvar(Estudante estudante) throws SQLException {
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(INSERT, Statement.RETURN_GENERATED_KEYS)) {
			statement.setString(1, estudante.getNome());
			statement.setString(2, estudante.getMinibio());
			statement.setString(3, estudante.getFoto());
			statement.setString(4, estudante.getEmail());
			statement.setString(5, estudante.getSenhaHash());
			statement.executeUpdate();
			try (ResultSet keys = statement.getGeneratedKeys()) {
				if (keys.next()) {
					estudante.setId(keys.getLong(1));
				}
			}
		}
		return estudante;
	}

	public boolean emailExiste(String email, Long ignorarId) throws SQLException {
		String sql = "SELECT 1 FROM estudante WHERE lower(btrim(email)) = lower(btrim(?))";
		if (ignorarId != null) {
			sql += " AND id <> ?";
		}
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(sql)) {
			statement.setString(1, email);
			if (ignorarId != null) {
				statement.setLong(2, ignorarId);
			}
			try (ResultSet resultSet = statement.executeQuery()) {
				return resultSet.next();
			}
		}
	}

	public boolean atualizar(Estudante estudante, String senhaHashSeFaltante) throws SQLException {
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(UPDATE)) {
			statement.setString(1, estudante.getNome());
			statement.setString(2, estudante.getMinibio());
			statement.setString(3, estudante.getFoto());
			statement.setString(4, estudante.getEmail());
			statement.setString(5, senhaHashSeFaltante);
			statement.setLong(6, estudante.getId());
			return statement.executeUpdate() == 1;
		}
	}

	public boolean alterarStatusAtivo(Long id, boolean ativo) throws SQLException {
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(UPDATE_STATUS)) {
			statement.setBoolean(1, ativo);
			statement.setLong(2, id);
			return statement.executeUpdate() == 1;
		}
	}

	public Estudante buscarPorEmail(String email) throws SQLException {
		if (email == null || email.isBlank()) {
			return null;
		}
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(SELECT_BY_EMAIL)) {
			statement.setString(1, email.trim());
			try (ResultSet resultSet = statement.executeQuery()) {
				if (resultSet.next()) {
					return new Estudante(
						resultSet.getLong("id"),
						resultSet.getString("nome"),
						resultSet.getString("minibio"),
						resultSet.getString("foto"),
						resultSet.getString("email"),
						resultSet.getString("senha_hash"),
						resultSet.getBoolean("ativo")
					);
				}
			}
		}
		return null;
	}

	public void atualizarSenhaHash(Long id, String novoSenhaHash) throws SQLException {
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(UPDATE_SENHA_HASH)) {
			statement.setString(1, novoSenhaHash);
			statement.setLong(2, id);
			statement.executeUpdate();
		}
	}

	public long contarEstudantes() throws SQLException {
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(COUNT);
		     ResultSet rs = statement.executeQuery()) {
			if (rs.next()) {
				return rs.getLong(1);
			}
		}
		return 0;
	}

	public List<Estudante> listarTodosComParticipacoes() throws SQLException {
		String sql = "SELECT e.id AS est_id, e.nome AS est_nome, e.minibio AS est_minibio, e.foto AS est_foto, " +
		             "p.funcao, p.descricao_contribuicao, " +
		             "a.id AS ativ_id, a.titulo AS ativ_titulo, a.tipo AS ativ_tipo, a.situacao AS ativ_situacao " +
		             "FROM estudante e " +
		             "LEFT JOIN participacao p ON e.id = p.estudante_id " +
		             "LEFT JOIN atividade a ON p.atividade_id = a.id " +
		             "WHERE e.ativo = TRUE " +
		             "ORDER BY e.nome ASC, a.titulo ASC";

		Map<Long, Estudante> mapa = new LinkedHashMap<>();
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(sql);
		     ResultSet rs = statement.executeQuery()) {
			while (rs.next()) {
				Long id = rs.getLong("est_id");
				Estudante estudante = mapa.get(id);
				if (estudante == null) {
					estudante = new Estudante(
						id,
						rs.getString("est_nome"),
						rs.getString("est_minibio"),
						rs.getString("est_foto")
					);
					mapa.put(id, estudante);
				}
				long ativId = rs.getLong("ativ_id");
				if (!rs.wasNull()) {
					Atividade atividade = new Atividade();
					atividade.setId(ativId);
					atividade.setTitulo(rs.getString("ativ_titulo"));
					atividade.setTipo(rs.getString("ativ_tipo"));
					atividade.setSituacao(rs.getString("ativ_situacao"));

					Participacao participacao = new Participacao(
						estudante,
						atividade,
						rs.getString("funcao"),
						rs.getString("descricao_contribuicao")
					);
					estudante.getParticipacoes().add(participacao);
				}
			}
		}
		return new ArrayList<>(mapa.values());
	}
}
