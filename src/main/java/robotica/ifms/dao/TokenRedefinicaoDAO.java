package robotica.ifms.dao;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.OffsetDateTime;
import java.time.ZoneOffset;
import java.util.Base64;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.regex.Pattern;

import robotica.ifms.config.PostgreSQLConnectionFactory;

public class TokenRedefinicaoDAO {

	public static final int MINUTOS_EXPIRACAO = 30;
	private static final int TAMANHO_TOKEN_BYTES = 32;
	private static final SecureRandom SECURE_RANDOM = new SecureRandom();
	private static final Pattern PADRAO_TOKEN = Pattern.compile("^[A-Za-z0-9_-]{32,128}$");
	private static final Logger LOGGER = Logger.getLogger(TokenRedefinicaoDAO.class.getName());

	private static final String INSERT_TOKEN =
			"INSERT INTO token_redefinicao_senha (tipo_usuario, usuario_id, token_hash, data_expiracao, utilizado) " +
			"VALUES (?, ?, ?, ?, FALSE)";

	private static final String INVALIDAR_TOKEN_POR_ID =
			"UPDATE token_redefinicao_senha SET utilizado = TRUE WHERE id = ?";

	private static final String SELECT_POR_HASH_E_TIPO =
			"SELECT id, tipo_usuario, usuario_id, data_expiracao, utilizado " +
			"FROM token_redefinicao_senha " +
			"WHERE token_hash = ? AND tipo_usuario = ?";

	private static final String SELECT_POR_HASH_E_TIPO_FOR_UPDATE =
			SELECT_POR_HASH_E_TIPO + " FOR UPDATE";

	private static final String CHECK_ESTUDANTE_ATIVO =
			"SELECT 1 FROM estudante WHERE id = ? AND ativo = TRUE";

	private static final String CHECK_COORDENADOR_ATIVO =
			"SELECT 1 FROM coordenador WHERE id = ? AND ativo = TRUE";

	private static final String UPDATE_SENHA_ESTUDANTE_ATIVO =
			"UPDATE estudante SET senha_hash = ? WHERE id = ? AND ativo = TRUE";

	private static final String UPDATE_SENHA_COORDENADOR_ATIVO =
			"UPDATE coordenador SET senha_hash = ? WHERE id = ? AND ativo = TRUE";

	private static final String CONSUMIR_TOKEN =
			"UPDATE token_redefinicao_senha SET utilizado = TRUE WHERE id = ? AND utilizado = FALSE";

	public enum StatusToken {
		VALIDO,
		INVALIDO,
		EXPIRADO,
		UTILIZADO,
		CONTA_INATIVA
	}

	public static final class TokenCriado {
		private final Long id;
		private final String tokenBruto;
		private final OffsetDateTime dataExpiracao;

		public TokenCriado(Long id, String tokenBruto, OffsetDateTime dataExpiracao) {
			this.id = id;
			this.tokenBruto = tokenBruto;
			this.dataExpiracao = dataExpiracao;
		}

		public Long getId() {
			return id;
		}

		public String getTokenBruto() {
			return tokenBruto;
		}

		public OffsetDateTime getDataExpiracao() {
			return dataExpiracao;
		}
	}

	public static boolean perfilValido(String tipoUsuario) {
		return "ESTUDANTE".equals(tipoUsuario) || "COORDENADOR".equals(tipoUsuario);
	}

	public static boolean formatoTokenValido(String tokenBruto) {
		return tokenBruto != null && PADRAO_TOKEN.matcher(tokenBruto.trim()).matches();
	}

	public static String gerarTokenSeguro() {
		byte[] bytes = new byte[TAMANHO_TOKEN_BYTES];
		SECURE_RANDOM.nextBytes(bytes);
		return Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
	}

	public static String gerarSha256Hex(String tokenBruto) {
		try {
			MessageDigest digest = MessageDigest.getInstance("SHA-256");
			byte[] hash = digest.digest(tokenBruto.getBytes(StandardCharsets.UTF_8));
			StringBuilder hex = new StringBuilder(hash.length * 2);
			for (byte b : hash) {
				hex.append(String.format("%02x", b));
			}
			return hex.toString();
		} catch (NoSuchAlgorithmException e) {
			throw new IllegalStateException("Algoritmo SHA-256 indisponível na JVM", e);
		}
	}

	public TokenCriado criarToken(String tipoUsuario, Long usuarioId) throws SQLException {
		if (!perfilValido(tipoUsuario) || usuarioId == null) {
			throw new IllegalArgumentException("Tipo de usuário ou ID inválido para criação de token.");
		}

		String tokenBruto = gerarTokenSeguro();
		String tokenHash = gerarSha256Hex(tokenBruto);
		OffsetDateTime dataExpiracao = OffsetDateTime.now(ZoneOffset.UTC).plusMinutes(MINUTOS_EXPIRACAO);

		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement stmt = connection.prepareStatement(INSERT_TOKEN, Statement.RETURN_GENERATED_KEYS)) {
			stmt.setString(1, tipoUsuario);
			stmt.setLong(2, usuarioId);
			stmt.setString(3, tokenHash);
			stmt.setObject(4, dataExpiracao);
			stmt.executeUpdate();

			Long idGerado = null;
			try (ResultSet keys = stmt.getGeneratedKeys()) {
				if (keys.next()) {
					idGerado = keys.getLong(1);
				}
			}
			return new TokenCriado(idGerado, tokenBruto, dataExpiracao);
		}
	}

	public void invalidarToken(Long tokenId) throws SQLException {
		if (tokenId == null) {
			return;
		}
		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement stmt = connection.prepareStatement(INVALIDAR_TOKEN_POR_ID)) {
			stmt.setLong(1, tokenId);
			stmt.executeUpdate();
		}
	}

	public StatusToken verificarStatusToken(String tipoUsuario, String tokenBruto) throws SQLException {
		if (!perfilValido(tipoUsuario) || !formatoTokenValido(tokenBruto)) {
			return StatusToken.INVALIDO;
		}

		String tokenHash = gerarSha256Hex(tokenBruto.trim());

		try (Connection connection = PostgreSQLConnectionFactory.getConnection();
		     PreparedStatement stmt = connection.prepareStatement(SELECT_POR_HASH_E_TIPO)) {
			stmt.setString(1, tokenHash);
			stmt.setString(2, tipoUsuario);
			try (ResultSet rs = stmt.executeQuery()) {
				if (!rs.next()) {
					return StatusToken.INVALIDO;
				}
				boolean utilizado = rs.getBoolean("utilizado");
				OffsetDateTime dataExpiracao = rs.getObject("data_expiracao", OffsetDateTime.class);
				long usuarioId = rs.getLong("usuario_id");

				if (utilizado) {
					return StatusToken.UTILIZADO;
				}
				if (dataExpiracao == null || dataExpiracao.isBefore(OffsetDateTime.now(ZoneOffset.UTC))) {
					return StatusToken.EXPIRADO;
				}
				if (!contaEstaAtiva(connection, tipoUsuario, usuarioId)) {
					return StatusToken.CONTA_INATIVA;
				}
				return StatusToken.VALIDO;
			}
		}
	}

	public StatusToken consumirTokenERedefinirSenha(String tipoUsuario, String tokenBruto, String novoSenhaHash)
			throws SQLException {
		if (!perfilValido(tipoUsuario) || !formatoTokenValido(tokenBruto)
				|| novoSenhaHash == null || novoSenhaHash.isBlank()) {
			return StatusToken.INVALIDO;
		}

		String tokenHash = gerarSha256Hex(tokenBruto.trim());

		try (Connection connection = PostgreSQLConnectionFactory.getConnection()) {
			connection.setAutoCommit(false);
			LOGGER.log(Level.INFO, "[TRANSACAO JDBC] BEGIN consumo atomico de token de redefinicao ({0})", tipoUsuario);
			try {
				long tokenId;
				long usuarioId;
				boolean utilizado;
				OffsetDateTime dataExpiracao;

				try (PreparedStatement stmtLock = connection.prepareStatement(SELECT_POR_HASH_E_TIPO_FOR_UPDATE)) {
					stmtLock.setString(1, tokenHash);
					stmtLock.setString(2, tipoUsuario);
					try (ResultSet rs = stmtLock.executeQuery()) {
						if (!rs.next()) {
							connection.rollback();
							return StatusToken.INVALIDO;
						}
						tokenId = rs.getLong("id");
						usuarioId = rs.getLong("usuario_id");
						utilizado = rs.getBoolean("utilizado");
						dataExpiracao = rs.getObject("data_expiracao", OffsetDateTime.class);
					}
				}

				if (utilizado) {
					connection.rollback();
					return StatusToken.UTILIZADO;
				}
				if (dataExpiracao == null || dataExpiracao.isBefore(OffsetDateTime.now(ZoneOffset.UTC))) {
					connection.rollback();
					return StatusToken.EXPIRADO;
				}

				String sqlUpdateSenha = "COORDENADOR".equals(tipoUsuario)
						? UPDATE_SENHA_COORDENADOR_ATIVO
						: UPDATE_SENHA_ESTUDANTE_ATIVO;

				try (PreparedStatement stmtSenha = connection.prepareStatement(sqlUpdateSenha)) {
					stmtSenha.setString(1, novoSenhaHash);
					stmtSenha.setLong(2, usuarioId);
					if (stmtSenha.executeUpdate() != 1) {
						connection.rollback();
						return StatusToken.CONTA_INATIVA;
					}
				}

				try (PreparedStatement stmtConsumir = connection.prepareStatement(CONSUMIR_TOKEN)) {
					stmtConsumir.setLong(1, tokenId);
					if (stmtConsumir.executeUpdate() != 1) {
						connection.rollback();
						return StatusToken.UTILIZADO;
					}
				}

				connection.commit();
				LOGGER.log(Level.INFO, "[TRANSACAO JDBC] COMMIT senha redefinida e token ID={0} consumido ({1} ID={2})",
						new Object[] { tokenId, tipoUsuario, usuarioId });
				return StatusToken.VALIDO;
			} catch (SQLException e) {
				try {
					connection.rollback();
					LOGGER.log(Level.WARNING, "[TRANSACAO JDBC] ROLLBACK na redefinicao de senha: {0}", e.getMessage());
				} catch (SQLException rollbackEx) {
					e.addSuppressed(rollbackEx);
				}
				throw e;
			} finally {
				connection.setAutoCommit(true);
			}
		}
	}

	private boolean contaEstaAtiva(Connection connection, String tipoUsuario, long usuarioId) throws SQLException {
		String sql = "COORDENADOR".equals(tipoUsuario) ? CHECK_COORDENADOR_ATIVO : CHECK_ESTUDANTE_ATIVO;
		try (PreparedStatement stmt = connection.prepareStatement(sql)) {
			stmt.setLong(1, usuarioId);
			try (ResultSet rs = stmt.executeQuery()) {
				return rs.next();
			}
		}
	}
}
