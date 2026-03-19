package dao;

import config.Conexion;
import modelo.Nomina;
import util.Calculadora;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class NominaDAO {

    /** Listar nóminas de un período */
    public List<Nomina> listarPorPeriodo(String periodo) throws SQLException {
        List<Nomina> lista = new ArrayList<>();
        String sql = """
            SELECT n.*, CONCAT(e.nombres,' ',e.apellidos) AS emp_nombre, e.cargo
            FROM nomina n
            JOIN empleados e ON n.empleado_id = e.id
            WHERE n.periodo = ?
            ORDER BY emp_nombre
            """;
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, periodo);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) lista.add(mapear(rs));
            }
        }
        return lista;
    }

    /** Historial de pagos de un empleado */
    public List<Nomina> historialEmpleado(int empleadoId) throws SQLException {
        List<Nomina> lista = new ArrayList<>();
        String sql = """
            SELECT n.*, CONCAT(e.nombres,' ',e.apellidos) AS emp_nombre, e.cargo
            FROM nomina n
            JOIN empleados e ON n.empleado_id = e.id
            WHERE n.empleado_id = ?
            ORDER BY n.periodo DESC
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

    /** Calcular y guardar nómina de todos los empleados activos para un período.
     *  Si ya existe el período, lo actualiza. */
    public int calcularPeriodo(String periodo) throws SQLException {
        // Obtener empleados activos
        String sqlEmp = "SELECT id, salario_base FROM empleados WHERE estado='activo'";
        int procesados = 0;

        try (Connection cn = Conexion.getConnection();
             PreparedStatement psEmp = cn.prepareStatement(sqlEmp);
             ResultSet rs = psEmp.executeQuery()) {

            while (rs.next()) {
                int empId = rs.getInt("id");
                BigDecimal salario = rs.getBigDecimal("salario_base");

                Calculadora.Resultado calc = Calculadora.calcular(salario);

                // ¿ya existe este período para este empleado?
                String sqlCheck = "SELECT id FROM nomina WHERE empleado_id=? AND periodo=?";
                try (PreparedStatement psCheck = cn.prepareStatement(sqlCheck)) {
                    psCheck.setInt(1, empId);
                    psCheck.setString(2, periodo);
                    try (ResultSet rsCheck = psCheck.executeQuery()) {
                        if (rsCheck.next()) {
                            // actualizar
                            String sqlUpd = """
                                UPDATE nomina SET salario_base=?, aux_transporte=?,
                                  ded_salud=?, ded_pension=?, ded_otros=0,
                                  neto=?, estado='pendiente'
                                WHERE empleado_id=? AND periodo=?
                                """;
                            try (PreparedStatement psUpd = cn.prepareStatement(sqlUpd)) {
                                psUpd.setBigDecimal(1, salario);
                                psUpd.setBigDecimal(2, calc.auxTransporte);
                                psUpd.setBigDecimal(3, calc.dedSalud);
                                psUpd.setBigDecimal(4, calc.dedPension);
                                psUpd.setBigDecimal(5, calc.neto);
                                psUpd.setInt(6, empId);
                                psUpd.setString(7, periodo);
                                psUpd.executeUpdate();
                            }
                        } else {
                            // insertar
                            String sqlIns = """
                                INSERT INTO nomina
                                  (empleado_id, periodo, salario_base, aux_transporte,
                                   ded_salud, ded_pension, ded_otros, neto, estado)
                                VALUES (?,?,?,?,?,?,0,?,'pendiente')
                                """;
                            try (PreparedStatement psIns = cn.prepareStatement(sqlIns)) {
                                psIns.setInt(1, empId);
                                psIns.setString(2, periodo);
                                psIns.setBigDecimal(3, salario);
                                psIns.setBigDecimal(4, calc.auxTransporte);
                                psIns.setBigDecimal(5, calc.dedSalud);
                                psIns.setBigDecimal(6, calc.dedPension);
                                psIns.setBigDecimal(7, calc.neto);
                                psIns.executeUpdate();
                            }
                        }
                    }
                }
                procesados++;
            }
        }
        return procesados;
    }

    /** Marcar período como pagado */
    public void marcarPagado(String periodo) throws SQLException {
        String sql = "UPDATE nomina SET estado='pagado', fecha_pago=CURDATE() WHERE periodo=?";
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, periodo);
            ps.executeUpdate();
        }
    }

    /** Suma neto del período */
    public BigDecimal totalNeto(String periodo) throws SQLException {
        String sql = "SELECT COALESCE(SUM(neto),0) FROM nomina WHERE periodo=?";
        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, periodo);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getBigDecimal(1);
            }
        }
        return BigDecimal.ZERO;
    }

    private Nomina mapear(ResultSet rs) throws SQLException {
        Nomina n = new Nomina();
        n.setId(rs.getInt("id"));
        n.setEmpleadoId(rs.getInt("empleado_id"));
        n.setEmpleadoNombre(rs.getString("emp_nombre"));
        n.setCargo(rs.getString("cargo"));
        n.setPeriodo(rs.getString("periodo"));
        n.setSalarioBase(rs.getBigDecimal("salario_base"));
        n.setAuxTransporte(rs.getBigDecimal("aux_transporte"));
        n.setBonificaciones(rs.getBigDecimal("bonificaciones"));
        n.setDedSalud(rs.getBigDecimal("ded_salud"));
        n.setDedPension(rs.getBigDecimal("ded_pension"));
        n.setDedOtros(rs.getBigDecimal("ded_otros"));
        n.setNeto(rs.getBigDecimal("neto"));
        n.setEstado(rs.getString("estado"));
        n.setFechaPago(rs.getDate("fecha_pago"));
        return n;
    }
}
