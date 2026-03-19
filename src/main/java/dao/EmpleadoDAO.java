package dao;

import config.Conexion;
import modelo.Empleado;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EmpleadoDAO {

    /** Listar todos los empleados con nombre de departamento */
    public List<Empleado> listar() throws SQLException {
        List<Empleado> lista = new ArrayList<>();
        String sql = """
            SELECT e.*, d.nombre AS depto_nombre
            FROM empleados e
            LEFT JOIN departamentos d ON e.depto_id = d.id
            ORDER BY e.nombres, e.apellidos
            """;
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) lista.add(mapear(rs));
        }
        return lista;
    }

    /** Buscar por ID */
    public Empleado buscarPorId(int id) throws SQLException {
        String sql = """
            SELECT e.*, d.nombre AS depto_nombre
            FROM empleados e
            LEFT JOIN departamentos d ON e.depto_id = d.id
            WHERE e.id = ?
            """;
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapear(rs);
            }
        }
        return null;
    }

    /** Insertar nuevo empleado — retorna el ID generado */
    public int insertar(Empleado e) throws SQLException {
        String sql = """
            INSERT INTO empleados
              (cedula, nombres, apellidos, cargo, depto_id, salario_base,
               tipo_contrato, fecha_ingreso, email, eps, estado)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'activo')
            """;
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, e.getCedula());
            ps.setString(2, e.getNombres());
            ps.setString(3, e.getApellidos());
            ps.setString(4, e.getCargo());
            ps.setInt(5, e.getDeptoId());
            ps.setBigDecimal(6, e.getSalarioBase());
            ps.setString(7, e.getTipoContrato());
            ps.setDate(8, e.getFechaIngreso());
            ps.setString(9, e.getEmail());
            ps.setString(10, e.getEps());
            ps.executeUpdate();
            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (keys.next()) return keys.getInt(1);
            }
        }
        return -1;
    }

    /** Actualizar empleado */
    public void actualizar(Empleado e) throws SQLException {
        String sql = """
            UPDATE empleados SET
              cedula=?, nombres=?, apellidos=?, cargo=?, depto_id=?,
              salario_base=?, tipo_contrato=?, fecha_ingreso=?,
              email=?, eps=?, estado=?
            WHERE id=?
            """;
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, e.getCedula());
            ps.setString(2, e.getNombres());
            ps.setString(3, e.getApellidos());
            ps.setString(4, e.getCargo());
            ps.setInt(5, e.getDeptoId());
            ps.setBigDecimal(6, e.getSalarioBase());
            ps.setString(7, e.getTipoContrato());
            ps.setDate(8, e.getFechaIngreso());
            ps.setString(9, e.getEmail());
            ps.setString(10, e.getEps());
            ps.setString(11, e.getEstado());
            ps.setInt(12, e.getId());
            ps.executeUpdate();
        }
    }

    /** Desactivar empleado (no eliminar físicamente) */
    public void desactivar(int id) throws SQLException {
        String sql = "UPDATE empleados SET estado='inactivo' WHERE id=?";
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    /** Verificar si la cédula ya existe */
    public boolean existeCedula(String cedula, int excludeId) throws SQLException {
        String sql = "SELECT id FROM empleados WHERE cedula=? AND id!=?";
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, cedula);
            ps.setInt(2, excludeId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    /** Contar empleados activos */
    public int contarActivos() throws SQLException {
        String sql = "SELECT COUNT(*) FROM empleados WHERE estado='activo'";
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    // ── Mapear ResultSet → Empleado ──
    private Empleado mapear(ResultSet rs) throws SQLException {
        Empleado e = new Empleado();
        e.setId(rs.getInt("id"));
        e.setCedula(rs.getString("cedula"));
        e.setNombres(rs.getString("nombres"));
        e.setApellidos(rs.getString("apellidos"));
        e.setCargo(rs.getString("cargo"));
        e.setDeptoId(rs.getInt("depto_id"));
        e.setDeptoNombre(rs.getString("depto_nombre"));
        e.setSalarioBase(rs.getBigDecimal("salario_base"));
        e.setTipoContrato(rs.getString("tipo_contrato"));
        e.setFechaIngreso(rs.getDate("fecha_ingreso"));
        e.setEmail(rs.getString("email"));
        e.setEps(rs.getString("eps"));
        e.setEstado(rs.getString("estado"));
        return e;
    }
}
