package robotica.ifms.config;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;

public final class PostgreSQLConnectionFactory {

	private static final Logger LOGGER = Logger.getLogger(PostgreSQLConnectionFactory.class.getName());
	private static final String JNDI_ENV_NAME = "java:comp/env";
	private static final String JNDI_DATASOURCE_NAME = "jdbc/portalRobotica";

	private static volatile DataSource dataSource;

	private PostgreSQLConnectionFactory() {
	}

	public static Connection getConnection() throws SQLException {
		return getDataSource().getConnection();
	}

	private static DataSource getDataSource() throws SQLException {
		DataSource ds = dataSource;
		if (ds != null) {
			return ds;
		}
		synchronized (PostgreSQLConnectionFactory.class) {
			if (dataSource == null) {
				try {
					Context initialContext = new InitialContext();
					Context envContext = (Context) initialContext.lookup(JNDI_ENV_NAME);
					dataSource = (DataSource) envContext.lookup(JNDI_DATASOURCE_NAME);
					LOGGER.log(Level.INFO, "Pool de conexoes JNDI carregado com sucesso: {0}/{1}",
							new Object[] { JNDI_ENV_NAME, JNDI_DATASOURCE_NAME });
				} catch (NamingException e) {
					throw new SQLException(
							"Erro ao localizar DataSource JNDI (" + JNDI_ENV_NAME + "/" + JNDI_DATASOURCE_NAME + "). "
									+ "Verifique META-INF/context.xml, WEB-INF/web.xml e o driver PostgreSQL em $CATALINA_HOME/lib.",
							e);
				}
			}
			return dataSource;
		}
	}
}
