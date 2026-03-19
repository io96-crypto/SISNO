# 🚀 SISNOM – Sistema de Gestión de Nómina Web

Proyecto full-stack Java · Ficha 3070200 · SENA · GA8-220501096-AA1-EV01

---

## 🛠 Tecnologías

| Capa | Tecnología |
|------|-----------|
| Frontend | JSP, HTML5, CSS3, JavaScript |
| Backend | Java Servlets (javax.servlet 4.0) |
| Base de datos | MySQL 8.0 |
| Servidor | Apache Tomcat 9.0 |
| Build | Apache Maven 3.9 |
| Seguridad | BCrypt + HttpSession + RBAC |

---

## ⚡ Pasos para ejecutar (desde cero)

### 1. Base de datos

Abre **MySQL Workbench** o la consola de MySQL y ejecuta:

```sql
-- Desde la consola:
source ruta/sisnom/src/main/resources/sisnom_db.sql
```

O copia y pega el contenido del archivo `sisnom_db.sql` en MySQL Workbench y ejecútalo.

Esto crea la base de datos `sisnom_db` con todas las tablas y datos de prueba.

---

### 2. Configurar credenciales

Abre el archivo:
```
sisnom/src/main/java/config/Conexion.java
```

Cambia las líneas 10 y 11 con tu usuario y contraseña de MySQL:
```java
private static final String USER = "root";   // ← tu usuario
private static final String PASS = "root";   // ← tu contraseña
```

---

### 3. Compilar el proyecto

Abre una terminal en la carpeta raíz del proyecto (donde está el `pom.xml`) y ejecuta:

```bash
mvn clean package
```

Esto genera el archivo `sisnom/target/sisnom.war`

---

### 4. Desplegar en Tomcat (VS Code)

1. En VS Code, abre la vista **Servers** (panel lateral o inferior)
2. Clic derecho → **New Server...** → Apache Tomcat → selecciona tu versión 9.0
3. Indica la ruta donde descomprimiste Tomcat
4. Clic derecho en el servidor → **Add Deployment...**
5. Selecciona `sisnom/target/sisnom.war`
6. Clic derecho → **Start Server**

---

### 5. Abrir en el navegador

```
http://localhost:8080/sisnom
```

---

## 👤 Usuarios de prueba

Todos usan la contraseña: **Admin2024**

| Email | Rol | Acceso |
|-------|-----|--------|
| admin@sisnom.co | Administrador | Todo el sistema |
| rrhh@sisnom.co | RRHH | Empleados, nómina, permisos |
| contador@sisnom.co | Contador | Nómina, deducciones, reportes |
| empleado@sisnom.co | Empleado | Sus pagos y permisos propios |

---

## 📁 Estructura del proyecto

```
sisnom/
├── pom.xml                          ← Dependencias Maven
└── src/main/
    ├── java/
    │   ├── config/
    │   │   └── Conexion.java        ← Conexión MySQL (configura aquí)
    │   ├── modelo/
    │   │   ├── Empleado.java
    │   │   ├── Usuario.java
    │   │   ├── Nomina.java
    │   │   └── Permiso.java
    │   ├── dao/
    │   │   ├── EmpleadoDAO.java     ← CRUD empleados
    │   │   ├── UsuarioDAO.java      ← Autenticación
    │   │   ├── NominaDAO.java       ← Cálculo y consulta nómina
    │   │   └── PermisoDAO.java      ← Solicitudes permisos
    │   ├── servlet/
    │   │   ├── AuthFilter.java      ← Protección de rutas
    │   │   ├── LoginServlet.java    ← Autenticación
    │   │   ├── EmpleadoServlet.java ← CRUD empleados
    │   │   ├── NominaServlet.java   ← Cálculo nómina
    │   │   └── PermisoServlet.java  ← Gestión permisos
    │   └── util/
    │       └── Calculadora.java     ← Lógica de nómina colombiana
    ├── resources/
    │   └── sisnom_db.sql            ← Script base de datos
    └── webapp/
        ├── login.jsp
        ├── css/sisnom.css
        ├── WEB-INF/web.xml
        └── app/
            ├── header.jsp           ← Sidebar + topbar (incluido en cada JSP)
            ├── footer.jsp
            ├── dashboard.jsp        ← Inicio con estadísticas reales
            ├── empleados.jsp        ← Lista empleados
            ├── empleado_form.jsp    ← Formulario registro/edición
            ├── nomina.jsp           ← Cálculo y visualización nómina
            ├── permisos.jsp         ← Solicitudes con aprobación real
            ├── historial.jsp        ← Historial de pagos
            └── soporte.jsp          ← FAQ y tickets
```

---

## 🔒 Seguridad implementada

- **BCrypt**: contraseñas hasheadas, nunca en texto plano
- **HttpSession**: sesión con timeout de 30 minutos
- **AuthFilter**: protege todas las rutas `/app/*`
- **RBAC**: menú y acciones según rol del usuario
- **PreparedStatement**: 100% de consultas protegidas contra SQL Injection

---

## 📐 Arquitectura MVC

```
Navegador → JSP (Vista)
              ↕
         Servlet (Controlador)  ← AuthFilter verifica sesión
              ↕
           DAO (Modelo)
              ↕
           MySQL (BD)
```

---

*SISNOM v1.0 · Jorge Leonardo Mejía Ruiz · Ficha 3070200 · SENA 2024*
