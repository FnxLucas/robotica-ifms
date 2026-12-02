package robotica.ifms.util;

import org.mindrot.jbcrypt.BCrypt;

public final class SenhaUtil {

	private static final int WORK_FACTOR = 10;

	private SenhaUtil() {
	}

	public static String gerarHash(String senhaPura) {
		if (senhaPura == null || senhaPura.isBlank()) {
			throw new IllegalArgumentException("A senha não pode ser nula ou vazia.");
		}
		return BCrypt.hashpw(senhaPura, BCrypt.gensalt(WORK_FACTOR));
	}

	public static boolean verificarSenha(String senhaPura, String senhaHash) {
		if (senhaPura == null || senhaPura.isBlank() || senhaHash == null || senhaHash.isBlank()) {
			return false;
		}
		try {
			return BCrypt.checkpw(senhaPura, senhaHash);
		} catch (IllegalArgumentException e) {
			return false;
		}
	}
}
