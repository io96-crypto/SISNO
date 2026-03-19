package dao;

import config.Conexion;
import modelo.Usuario;

import java.sql.*;

public class UsuarioDAO {

    /** Buscar usuario por email (para login) */
    public Usuario buscarPorEmail(String email) throws SQLException {
        String sql = "SELECT * FROM usuarios WHERE email=? AND activo=1";
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapear(rs);
            }
        }
        return null;
    }

    /** Insertar nuevo usuario */
    public void insertar(Usuario u) throws SQLException {
        String sql = "INSERT INTO usuarios (email, password, rol, empleado_id) VALUES (?,?,?,?)";
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, u.getEmail());
            ps.setString(2, u.getPassword());
            ps.setString(3, u.getRol());
            if (u.getEmpleadoId() > 0) ps.setInt(4, u.getEmpleadoId());
            else ps.setNull(4, Types.INTEGER);
            ps.executeUpdate();
        }
    }

    /** Verificar si el email ya existe */
    public boolean existeEmail(String email) throws SQLException {
        String sql = "SELECT id FROM usuarios WHERE email=?";
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    private Usuario mapear(ResultSet rs) throws SQLException {
        Usuario u = new Usuario();
        u.setId(rs.getInt("id"));
        u.setEmail(rs.getString("email"));
        u.setPassword(rs.getString("password"));
        u.setRol(rs.getString("rol"));
        u.setEmpleadoId(rs.getInt("empleado_id"));
        u.setActivo(rs.getInt("activo") == 1);
        return u;
    }
}
