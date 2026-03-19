package dao;

import config.Conexion;
import modelo.Permiso;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PermisoDAO {

    public List<Permiso> listar() throws SQLException {
        List<Permiso> lista = new ArrayList<>();
        String sql = """
            SELECT p.*, CONCAT(e.nombres,' ',e.apellidos) AS emp_nombre
            FROM permisos p
            JOIN empleados e ON p.empleado_id = e.id
            ORDER BY p.created_at DESC
            """;
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) lista.add(mapear(rs));
        }
        return lista;
    }

    public List<Permiso> listarPorEmpleado(int empleadoId) throws SQLException {
        List<Permiso> lista = new ArrayList<>();
        String sql = """
            SELECT p.*, CONCAT(e.nombres,' ',e.apellidos) AS emp_nombre
            FROM permisos p
            JOIN empleados e ON p.empleado_id = e.id
            WHERE p.empleado_id = ?
            ORDER BY p.created_at DESC
            """;
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, empleadoId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) lista.add(mapear(rs));
            }
        }
        return lista;
    }

    public void insertar(Permiso p) throws SQLException {
        String sql = """
            INSERT INTO permisos
              (empleado_id, tipo, fecha_inicio, fecha_fin, dias, justificacion, estado)
            VALUES (?,?,?,?,?,?,'pendiente')
            """;
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, p.getEmpleadoId());
            ps.setString(2, p.getTipo());
            ps.setDate(3, p.getFechaInicio());
            ps.setDate(4, p.getFechaFin());
            ps.setInt(5, p.getDias());
            ps.setString(6, p.getJustificacion());
            ps.executeUpdate();
        }
    }

    public void cambiarEstado(int id, String estado, int aprobadoPor) throws SQLException {
        String sql = "UPDATE permisos SET estado=?, aprobado_por=? WHERE id=?";
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, estado);
            ps.setInt(2, aprobadoPor);
            ps.setInt(3, id);
            ps.executeUpdate();
        }
    }

    public int contarPendientes() throws SQLException {
        String sql = "SELECT COUNT(*) FROM permisos WHERE estado='pendiente'";
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    private Permiso mapear(ResultSet rs) throws SQLException {
        Permiso p = new Permiso();
        p.setId(rs.getInt("id"));
        p.setEmpleadoId(rs.getInt("empleado_id"));
        p.setEmpleadoNombre(rs.getString("emp_nombre"));
        p.setTipo(rs.getString("tipo"));
        p.setFechaInicio(rs.getDate("fecha_inicio"));
        p.setFechaFin(rs.getDate("fecha_fin"));
        p.setDias(rs.getInt("dias"));
        p.setJustificacion(rs.getString("justificacion"));
        p.setEstado(rs.getString("estado"));
        p.setCreatedAt(rs.getTimestamp("created_at"));
        return p;
    }
}
