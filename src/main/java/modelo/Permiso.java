package modelo;

import java.sql.Date;
import java.sql.Timestamp;

public class Permiso {
    private int id;
    private int empleadoId;
    private String empleadoNombre;
    private String tipo;
    private Date fechaInicio;
    private Date fechaFin;
    private int dias;
    private String justificacion;
    private String estado;
    private Timestamp createdAt;

    public Permiso() {}

    public int getId()                          { return id; }
    public void setId(int id)                   { this.id = id; }

    public int getEmpleadoId()                  { return empleadoId; }
    public void setEmpleadoId(int e)            { this.empleadoId = e; }

    public String getEmpleadoNombre()           { return empleadoNombre; }
    public void setEmpleadoNombre(String n)     { this.empleadoNombre = n; }

    public String getTipo()                     { return tipo; }
    public void setTipo(String t)               { this.tipo = t; }

    public Date getFechaInicio()                { return fechaInicio; }
    public void setFechaInicio(Date f)          { this.fechaInicio = f; }

    public Date getFechaFin()                   { return fechaFin; }
    public void setFechaFin(Date f)             { this.fechaFin = f; }

    public int getDias()                        { return dias; }
    public void setDias(int d)                  { this.dias = d; }

    public String getJustificacion()            { return justificacion; }
    public void setJustificacion(String j)      { this.justificacion = j; }

    public String getEstado()                   { return estado; }
    public void setEstado(String e)             { this.estado = e; }

    public Timestamp getCreatedAt()             { return createdAt; }
    public void setCreatedAt(Timestamp t)       { this.createdAt = t; }
}
