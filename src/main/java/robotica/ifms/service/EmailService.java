package robotica.ifms.service;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import java.util.Properties;
import java.util.logging.Level;
import java.util.logging.Logger;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.MessagingException;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;
import robotica.ifms.web.i18n.I18nUtil;

public class EmailService {

	private static final Logger LOGGER = Logger.getLogger(EmailService.class.getName());

	private static final String DEFAULT_SMTP_HOST = "localhost";
	private static final String DEFAULT_SMTP_PORT = "1025";
	private static final String DEFAULT_SMTP_FROM = "no-reply@robotica.ifms.edu.br";
	private static final String DEFAULT_APP_BASE_URL = "http://localhost:8080";
	private static final String SMTP_TIMEOUT_MS = "10000";

	private final I18nUtil i18nUtil = new I18nUtil();

	public void enviarLinkRedefinicao(String destinatario, String nomeUsuario, String tipoUsuario,
			String tokenBruto, Locale locale) throws MessagingException {
		enviarLinkRedefinicao(destinatario, nomeUsuario, tipoUsuario, tokenBruto, locale, "");
	}

	public void enviarLinkRedefinicao(String destinatario, String nomeUsuario, String tipoUsuario,
			String tokenBruto, Locale locale, String contextPath) throws MessagingException {
		String link = construirLinkRedefinicao(tipoUsuario, tokenBruto, contextPath);
		Locale idioma = locale != null ? locale : new Locale("pt", "BR");

		String assunto = i18nUtil.getMensagem(idioma, "redefinir.email.assunto");
		String templateCorpo = i18nUtil.getMensagem(idioma, "redefinir.email.corpo");
		String nomeSeguro = (nomeUsuario != null && !nomeUsuario.isBlank()) ? nomeUsuario.trim() : destinatario;
		String corpo = templateCorpo
				.replace("{nome}", nomeSeguro)
				.replace("{link}", link);

		enviarEmailTexto(destinatario, assunto, corpo);
	}

	public String construirLinkRedefinicao(String tipoUsuario, String tokenBruto) {
		return construirLinkRedefinicao(tipoUsuario, tokenBruto, "");
	}

	public String construirLinkRedefinicao(String tipoUsuario, String tokenBruto, String contextPath) {
		String configuredBaseUrl = obterConfig("APP_BASE_URL", null);
		String baseUrl;
		if (configuredBaseUrl != null && !configuredBaseUrl.isBlank()) {
			baseUrl = configuredBaseUrl.trim();
		} else {
			String ctx = (contextPath != null && !contextPath.isBlank()) ? contextPath.trim() : "";
			if (!ctx.isEmpty() && !ctx.startsWith("/")) {
				ctx = "/" + ctx;
			}
			baseUrl = DEFAULT_APP_BASE_URL + ctx;
		}
		while (baseUrl.endsWith("/")) {
			baseUrl = baseUrl.substring(0, baseUrl.length() - 1);
		}
		String tipoCodificado = URLEncoder.encode(tipoUsuario, StandardCharsets.UTF_8);
		String tokenCodificado = URLEncoder.encode(tokenBruto, StandardCharsets.UTF_8);
		return baseUrl + "/redefinir-senha?tipo=" + tipoCodificado + "&token=" + tokenCodificado;
	}

	public void enviarEmailTexto(String destinatario, String assunto, String corpoTexto) throws MessagingException {
		String host = obterConfig("SMTP_HOST", DEFAULT_SMTP_HOST);
		String port = obterConfig("SMTP_PORT", DEFAULT_SMTP_PORT);
		String from = obterConfig("SMTP_FROM", DEFAULT_SMTP_FROM);
		String user = obterConfig("SMTP_USER", "");
		String password = obterConfig("SMTP_PASSWORD", "");
		boolean auth = Boolean.parseBoolean(obterConfig("SMTP_AUTH", "false"));
		boolean startTls = Boolean.parseBoolean(obterConfig("SMTP_STARTTLS", "false"));
		boolean sslEnable = Boolean.parseBoolean(obterConfig("SMTP_SSL", "465".equals(port) ? "true" : "false"));

		Properties props = new Properties();
		props.put("mail.smtp.host", host);
		props.put("mail.smtp.port", port);
		props.put("mail.smtp.auth", String.valueOf(auth));
		props.put("mail.smtp.starttls.enable", String.valueOf(startTls));
		if (startTls) {
			props.put("mail.smtp.starttls.required", "true");
			props.put("mail.smtp.ssl.protocols", "TLSv1.2 TLSv1.3");
		}
		if (sslEnable) {
			props.put("mail.smtp.ssl.enable", "true");
			props.put("mail.smtp.ssl.protocols", "TLSv1.2 TLSv1.3");
		}
		props.put("mail.smtp.connectiontimeout", SMTP_TIMEOUT_MS);
		props.put("mail.smtp.timeout", SMTP_TIMEOUT_MS);
		props.put("mail.smtp.writetimeout", SMTP_TIMEOUT_MS);

		Session session;
		if (auth && !user.isBlank()) {
			session = Session.getInstance(props, new Authenticator() {
				@Override
				protected PasswordAuthentication getPasswordAuthentication() {
					return new PasswordAuthentication(user, password);
				}
			});
		} else {
			session = Session.getInstance(props);
		}

		MimeMessage message = new MimeMessage(session);
		message.setFrom(new InternetAddress(from));
		message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(destinatario, false));
		message.setSubject(assunto, StandardCharsets.UTF_8.name());
		message.setText(corpoTexto, StandardCharsets.UTF_8.name());

		Transport.send(message);
		LOGGER.log(Level.INFO, "E-mail de redefinicao enviado via SMTP ({0}:{1}) para {2}",
				new Object[] { host, port, destinatario });
	}

	private String obterConfig(String chave, String padrao) {
		String valorEnv = System.getenv(chave);
		if (valorEnv != null && !valorEnv.isBlank()) {
			return valorEnv.trim();
		}
		String valorProp = System.getProperty(chave);
		if (valorProp != null && !valorProp.isBlank()) {
			return valorProp.trim();
		}
		return padrao;
	}
}
