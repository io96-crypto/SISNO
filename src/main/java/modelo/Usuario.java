package modelo;

public class Usuario {
    private int id;
    private String email;
    private String password;
    private String rol;
    private int empleadoId;
    private boolean activo;

    public Usuario() {}

    public int getId()                  { return id; }
    public void setId(int id)           { this.id = id; }

    public String getEmail()            { return email; }
    public void setEmail(String e)      { this.email = e; }

    public String getPassword()         { return password; }
    public void setPassword(String p)   { this.password = p; }

    public String getRol()              { return rol; }
    public void setRol(String r)        { this.rol = r; }

    public int getEmpleadoId()          { return empleadoId; }
    public void setEmpleadoId(int e)    { this.empleadoId = e; }

    public boolean isActivo()           { return activo; }
    public void setActivo(boolean a)    { this.activo = a; }
}
