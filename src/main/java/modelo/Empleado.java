package modelo;

import java.math.BigDecimal;
import java.sql.Date;

public class Empleado {
    private int id;
    private String cedula;
    private String nombres;
    private String apellidos;
    private String cargo;
    private int deptoId;
    private String deptoNombre;
    private BigDecimal salarioBase;
    private String tipoContrato;
    private Date fechaIngreso;
    private String email;
    private String eps;
    private String estado;

    public Empleado() {}

    // ── Getters y Setters ──
    public int getId()                      { return id; }
    public void setId(int id)               { this.id = id; }

    public String getCedula()               { return cedula; }
    public void setCedula(String c)         { this.cedula = c; }

    public String getNombres()              { return nombres; }
    public void setNombres(String n)        { this.nombres = n; }

    public String getApellidos()            { return apellidos; }
    public void setApellidos(String a)      { this.apellidos = a; }

    public String getNombreCompleto()       { return nombres + " " + apellidos; }

    public String getCargo()                { return cargo; }
    public void setCargo(String c)          { this.cargo = c; }

    public int getDeptoId()                 { return deptoId; }
    public void setDeptoId(int d)           { this.deptoId = d; }

    public String getDeptoNombre()          { return deptoNombre; }
    public void setDeptoNombre(String d)    { this.deptoNombre = d; }

    public BigDecimal getSalarioBase()      { return salarioBase; }
    public void setSalarioBase(BigDecimal s){ this.salarioBase = s; }

    public String getTipoContrato()         { return tipoContrato; }
    public void setTipoContrato(String t)   { this.tipoContrato = t; }

    public Date getFechaIngreso()           { return fechaIngreso; }
    public void setFechaIngreso(Date f)     { this.fechaIngreso = f; }

    public String getEmail()                { return email; }
    public void setEmail(String e)          { this.email = e; }

    public String getEps()                  { return eps; }
    public void setEps(String e)            { this.eps = e; }

    public String getEstado()               { return estado; }
    public void setEstado(String e)         { this.estado = e; }
}
