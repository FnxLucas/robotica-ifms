package robotica.ifms.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import robotica.ifms.config.PostgreSQLConnectionFactory;
import robotica.ifms.model.Coordenador;
import robotica.ifms.util.SenhaUtil;

public class CoordenadorDAO {

	private static final String SELECT_ALL =
			"SELECT id, nome, minibio, foto, email, senha_hash, ativo FROM coordenador ORDER BY ativo DESC, nome ASC";
	private static final String SELECT_ATIVOS =
			"SELECT id, nome, minibio, foto, email, senha_hash, ativo FROM coordenador WHERE ativo = TRUE ORDER BY nome ASC";
	private static final String SELECT_BY_ID =
			"SELECT id, nome, minibio, foto, email, senha_hash, ativo FROM coordenador WHERE id = ?";
	private static final String SELECT_BY_EMAIL =
			"SELECT id, nome, minibio, foto, email, senha_hash, ativo FROM coordenador WHERE lower(btrim(email)) = lower(btrim(?))";
	private static final String SELECT_ACTIVE_BY_EMAIL =
			"SELECT id, nome, minibio, foto, email, senha_hash, ativo FROM coordenador WHERE lower(btrim(email)) = lower(btrim(?)) AND ativo = TRUE";
	private static final String INSERT =
			"INSERT INTO coordenador (nome, minibio, foto, email, senha_hash, ativo) VALUES (?, ?, ?, ?, ?, ?)";
	private static final String UPDATE =
			"UPDATE coordenador SET nome = ?, minibio = ?, foto = ?, email = ? WHERE id = ?";
	private static final String UPDATE_STATUS =
			"UPDATE coordenador SET ativo = ? WHERE id = ?";
	private static final String UPDATE_SENHA_HASH =
			"UPDATE coordenador SET senha_hash = ? WHERE id = ?";

	public List<Coordenador> listarTodos() throws SQLException {
		List<Coordenador> coordenadores = new ArrayList<>();
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(SELECT_ALL);
		     ResultSet resultSet = statement.executeQuery()) {
			while (resultSet.next()) {
				coordenadores.add(mapear(resultSet));
			}
		}
		return coordenadores;
	}

	public List<Coordenador> listarAtivos() throws SQLException {
		List<Coordenador> coordenadores = new ArrayList<>();
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(SELECT_ATIVOS);
		     ResultSet resultSet = statement.executeQuery()) {
			while (resultSet.next()) {
				coordenadores.add(mapear(resultSet));
			}
		}
		return coordenadores;
	}

	public Coordenador buscarPorId(Long id) throws SQLException {
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(SELECT_BY_ID)) {
			statement.setLong(1, id);
			try (ResultSet resultSet = statement.executeQuery()) {
				if (resultSet.next()) {
					return mapear(resultSet);
				}
			}
		}
		return null;
	}

	public Coordenador buscarPorEmail(String email) throws SQLException {
		if (email == null || email.isBlank()) {
			return null;
		}
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(SELECT_BY_EMAIL)) {
			statement.setString(1, email.trim());
			try (ResultSet resultSet = statement.executeQuery()) {
				if (resultSet.next()) {
					return mapear(resultSet);
				}
			}
		}
		return null;
	}

	public boolean emailExiste(String email, Long ignorarId) throws SQLException {
		Coordenador existente = buscarPorEmail(email);
		if (existente == null) {
			return false;
		}
		return ignorarId == null || !existente.getId().equals(ignorarId);
	}

	public Coordenador fazerLogin(String email, String senha) throws SQLException {
		if (email == null || email.isBlank() || senha == null || senha.isBlank()) {
			return null;
		}
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(SELECT_ACTIVE_BY_EMAIL)) {
			statement.setString(1, email.trim());
			try (ResultSet resultSet = statement.executeQuery()) {
				if (resultSet.next()) {
					Coordenador coordenador = mapear(resultSet);
					if (SenhaUtil.verificarSenha(senha, coordenador.getSenhaHash())) {
						return coordenador;
					}
				}
			}
		}
		return null;
	}

	public Coordenador salvar(Coordenador coordenador) throws SQLException {
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(INSERT, Statement.RETURN_GENERATED_KEYS)) {
			statement.setString(1, coordenador.getNome());
			statement.setString(2, coordenador.getMinibio());
			statement.setString(3, coordenador.getFoto());
			statement.setString(4, coordenador.getEmail() != null ? coordenador.getEmail().trim().toLowerCase() : null);
			statement.setString(5, coordenador.getSenhaHash());
			statement.setBoolean(6, coordenador.isAtivo());
			statement.executeUpdate();
			try (ResultSet keys = statement.getGeneratedKeys()) {
				if (keys.next()) {
					coordenador.setId(keys.getLong(1));
				}
			}
		}
		return coordenador;
	}

	public void atualizar(Coordenador coordenador) throws SQLException {
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(UPDATE)) {
			statement.setString(1, coordenador.getNome());
			statement.setString(2, coordenador.getMinibio());
			statement.setString(3, coordenador.getFoto());
			statement.setString(4, coordenador.getEmail() != null ? coordenador.getEmail().trim().toLowerCase() : null);
			statement.setLong(5, coordenador.getId());
			statement.executeUpdate();
		}
	}

	public void alterarStatusAtivo(Long id, boolean ativo) throws SQLException {
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(UPDATE_STATUS)) {
			statement.setBoolean(1, ativo);
			statement.setLong(2, id);
			statement.executeUpdate();
		}
	}

	public void atualizarSenhaHash(Long id, String novoSenhaHash) throws SQLException {
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement statement = connection.prepareStatement(UPDATE_SENHA_HASH)) {
			statement.setString(1, novoSenhaHash);
			statement.setLong(2, id);
			statement.executeUpdate();
		}
	}

	private Coordenador mapear(ResultSet resultSet) throws SQLException {
		return new Coordenador(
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
