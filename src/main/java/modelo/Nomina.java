package modelo;

import java.math.BigDecimal;
import java.sql.Date;

public class Nomina {
    private int id;
    private int empleadoId;
    private String empleadoNombre;
    private String cargo;
    private String periodo;
    private BigDecimal salarioBase;
    private BigDecimal auxTransporte;
    private BigDecimal bonificaciones;
    private BigDecimal dedSalud;
    private BigDecimal dedPension;
    private BigDecimal dedOtros;
    private BigDecimal neto;
    private String estado;
    private Date fechaPago;

    public Nomina() {}

    public int getId()                          { return id; }
    public void setId(int id)                   { this.id = id; }

    public int getEmpleadoId()                  { return empleadoId; }
    public void setEmpleadoId(int e)            { this.empleadoId = e; }

    public String getEmpleadoNombre()           { return empleadoNombre; }
    public void setEmpleadoNombre(String n)     { this.empleadoNombre = n; }

    public String getCargo()                    { return cargo; }
    public void setCargo(String c)              { this.cargo = c; }

    public String getPeriodo()                  { return periodo; }
    public void setPeriodo(String p)            { this.periodo = p; }

    public BigDecimal getSalarioBase()          { return salarioBase; }
    public void setSalarioBase(BigDecimal s)    { this.salarioBase = s; }

    public BigDecimal getAuxTransporte()        { return auxTransporte; }
    public void setAuxTransporte(BigDecimal a)  { this.auxTransporte = a; }

    public BigDecimal getBonificaciones()       { return bonificaciones; }
    public void setBonificaciones(BigDecimal b) { this.bonificaciones = b; }

    public BigDecimal getDedSalud()             { return dedSalud; }
    public void setDedSalud(BigDecimal d)       { this.dedSalud = d; }

    public BigDecimal getDedPension()           { return dedPension; }
    public void setDedPension(BigDecimal d)     { this.dedPension = d; }

    public BigDecimal getDedOtros()             { return dedOtros; }
    public void setDedOtros(BigDecimal d)       { this.dedOtros = d; }

    public BigDecimal getNeto()                 { return neto; }
    public void setNeto(BigDecimal n)           { this.neto = n; }

    public String getEstado()                   { return estado; }
    public void setEstado(String e)             { this.estado = e; }

    public Date getFechaPago()                  { return fechaPago; }
    public void setFechaPago(Date f)            { this.fechaPago = f; }

    /** Total deducciones */
    public BigDecimal getTotalDeducciones() {
        return dedSalud.add(dedPension).add(dedOtros);
    }
}
