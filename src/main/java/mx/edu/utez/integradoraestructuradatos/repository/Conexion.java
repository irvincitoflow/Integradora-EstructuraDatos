package mx.edu.utez.integradoraestructuradatos.repository;

import java.sql.*;

public class Conexion {
    public static Connection abrir() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException(e);
        }
        return DriverManager.getConnection("jdbc:mysql://localhost:3306/carwash", "root", "root");
    }

    public static long ejecutar(String sql, Object... datos) {
        try (Connection c = abrir(); PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            for (int i = 0; i < datos.length; i++) {
                ps.setObject(i + 1, datos[i]);
            }
            ps.executeUpdate();
            ResultSet r = ps.getGeneratedKeys();
            return r.next() ? r.getLong(1) : 0;
        } catch (SQLException e) {
            throw new RuntimeException("Error en la base de datos", e);
        }
    }
}
