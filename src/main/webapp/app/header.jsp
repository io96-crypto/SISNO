<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    // Protección: si no hay sesión, redirige al login
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    modelo.Usuario usuarioActual = (modelo.Usuario) session.getAttribute("usuario");
    String rol = usuarioActual.getRol();
    String email = usuarioActual.getEmail();
    String inicial = email.substring(0,1).toUpperCase();

    // Detectar página activa
    String uri = request.getRequestURI();
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>SISNOM – <%= pageTitle != null ? pageTitle : "Sistema de Nómina" %></title>
<link rel="stylesheet" href="<%= request.getContextPath() %>/css/sisnom.css">
</head>
<body>

<!-- SIDEBAR -->
<aside class="sidebar">
  <div class="sb-top">
    <div class="sb-brand">SIS<span>NOM</span><small>Sistema de Nómina</small></div>
  </div>
  <div class="sb-user">
    <div class="sb-avatar"><%= inicial %></div>
    <div>
      <div class="sb-name"><%= email.split("@")[0] %></div>
      <div class="sb-role"><%= rol %></div>
    </div>
  </div>
  <nav class="sb-nav">
    <div class="sb-section">Principal</div>
    <a href="<%= request.getContextPath() %>/app/dashboard.jsp"
       class="sb-item <%= uri.contains("dashboard") ? "active" : "" %>">
      <span class="sb-icon">🏠</span> Inicio
    </a>

    <% if (!rol.equals("empleado")) { %>
    <div class="sb-section">Empleados</div>
    <a href="<%= request.getContextPath() %>/app/empleados"
       class="sb-item <%= uri.contains("empleados") ? "active" : "" %>">
      <span class="sb-icon">👥</span> Registro Empleados
    </a>
    <% } %>

    <div class="sb-section">Nómina</div>
    <a href="<%= request.getContextPath() %>/app/nomina"
       class="sb-item <%= uri.contains("/nomina") ? "active" : "" %>">
      <span class="sb-icon">💰</span> Gestión Nómina
    </a>
    <a href="<%= request.getContextPath() %>/app/historial.jsp"
       class="sb-item <%= uri.contains("historial") ? "active" : "" %>">
      <span class="sb-icon">📋</span> Historial Pagos
    </a>

    <% if (rol.equals("administrador") || rol.equals("contador")) { %>
    <a href="<%= request.getContextPath() %>/app/deducciones.jsp"
       class="sb-item <%= uri.contains("deduccion") ? "active" : "" %>">
      <span class="sb-icon">📊</span> Deducciones
    </a>
    <% } %>

    <div class="sb-section">Gestión</div>
    <a href="<%= request.getContextPath() %>/app/asistencia.jsp"
       class="sb-item <%= uri.contains("asistencia") ? "active" : "" %>">
      <span class="sb-icon">📅</span> Asistencia
    </a>
    <a href="<%= request.getContextPath() %>/app/permisos"
       class="sb-item <%= uri.contains("permisos") ? "active" : "" %>">
      <span class="sb-icon">🗒️</span> Permisos
    </a>

    <% if (rol.equals("administrador") || rol.equals("contador")) { %>
    <div class="sb-section">Reportes</div>
    <a href="<%= request.getContextPath() %>/app/reportes.jsp"
       class="sb-item <%= uri.contains("reportes") ? "active" : "" %>">
      <span class="sb-icon">📈</span> Reportes
    </a>
    <% } %>

    <% if (rol.equals("administrador")) { %>
    <div class="sb-section">Admin</div>
    <a href="<%= request.getContextPath() %>/app/usuarios.jsp"
       class="sb-item <%= uri.contains("usuarios") ? "active" : "" %>">
      <span class="sb-icon">🔐</span> Usuarios y Roles
    </a>
    <a href="<%= request.getContextPath() %>/app/configuracion.jsp"
       class="sb-item <%= uri.contains("configuracion") ? "active" : "" %>">
      <span class="sb-icon">⚙️</span> Configuración
    </a>
    <% } %>

    <div class="sb-section">Ayuda</div>
    <a href="<%= request.getContextPath() %>/app/soporte.jsp"
       class="sb-item <%= uri.contains("soporte") ? "active" : "" %>">
      <span class="sb-icon">💬</span> Soporte
    </a>
  </nav>
</aside>

<!-- MAIN -->
<div class="main">
  <div class="topbar">
    <div>
      <div class="topbar-title"><%= pageTitle != null ? pageTitle : "Inicio" %></div>
      <div class="topbar-sub">SISNOM / <%= pageTitle != null ? pageTitle : "Inicio" %></div>
    </div>
    <div class="topbar-right">
      <a href="<%= request.getContextPath() %>/LoginServlet" class="btn-logout">Cerrar sesión</a>
    </div>
  </div>
  <div class="page">
