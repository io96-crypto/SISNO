package config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Clase de conexión a la base de datos MySQL.
 * CONFIGURAR: cambiar URL, USER y PASSWORD según tu entorno.
 */
public class Conexion {

    // ── CONFIGURA AQUÍ TUS DATOS ──────────────────────────────
    private static final String URL  = "jdbc:mysql://localhost:3306/sisnom_db"
                                     + "?useSSL=false&serverTimezone=America/Bogota"
                                     + "&allowPublicKeyRetrieval=true";
    private static final String USER = "root";       // <- tu usuario MySQL
    private static final String PASS = "root";       // <- tu contraseña MySQL
    // ──────────────────────────────────────────────────────────

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("Driver MySQL no encontrado", e);
        }
    }

    /**
     * Retorna una nueva conexión a la base de datos.
     * Úsala siempre dentro de un try-with-resources para cerrarla.
     */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
