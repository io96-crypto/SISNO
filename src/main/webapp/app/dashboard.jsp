<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    String pageTitle = "Inicio";
    // Cargar stats directamente
    dao.EmpleadoDAO empDao = new dao.EmpleadoDAO();
    dao.PermisoDAO permDao = new dao.PermisoDAO();
    int totalEmpleados  = empDao.contarActivos();
    int permPendientes  = permDao.contarPendientes();

    dao.NominaDAO nomDao = new dao.NominaDAO();
    java.time.YearMonth ym = java.time.YearMonth.now();
    String periodoActual = ym.toString();
    java.math.BigDecimal totalNomina = nomDao.totalNeto(periodoActual);
%>
<%@ include file="header.jsp" %>

<!-- STATS -->
<div class="g4 mb20">
  <div class="card">
    <div class="stat-icon">👥</div>
    <div class="stat-label">Empleados Activos</div>
    <div class="stat-val"><%= totalEmpleados %></div>
  </div>
  <div class="card">
    <div class="stat-icon">💰</div>
    <div class="stat-label">Nómina del Período</div>
    <div class="stat-val" style="font-size:1.3rem">
      $<%= String.format("%,.0f", totalNomina) %>
    </div>
    <div style="font-size:.74rem;color:var(--text2);margin-top:4px"><%= periodoActual %></div>
  </div>
  <div class="card">
    <div class="stat-icon">⏳</div>
    <div class="stat-label">Permisos Pendientes</div>
    <div class="stat-val" style="color:<%= permPendientes > 0 ? "var(--yellow)" : "var(--green)" %>">
      <%= permPendientes %>
    </div>
  </div>
  <div class="card">
    <div class="stat-icon">✅</div>
    <div class="stat-label">Disponibilidad</div>
    <div class="stat-val" style="color:var(--green)">99.9%</div>
    <div style="font-size:.74rem;color:var(--text2);margin-top:4px">Sistema en línea</div>
  </div>
</div>

<!-- ACCESOS RÁPIDOS -->
<div class="g3 mb20">
  <a href="<%= request.getContextPath() %>/app/empleados" class="card"
     style="text-decoration:none;cursor:pointer;transition:transform .2s"
     onmouseover="this.style.transform='translateY(-3px)'"
     onmouseout="this.style.transform=''">
    <div style="font-size:1.6rem;margin-bottom:8px">👥</div>
    <div style="font-weight:700;margin-bottom:3px">Empleados</div>
    <div style="font-size:.78rem;color:var(--text2)">Registrar o editar empleados</div>
  </a>
  <a href="<%= request.getContextPath() %>/app/nomina" class="card"
     style="text-decoration:none;cursor:pointer;transition:transform .2s"
     onmouseover="this.style.transform='translateY(-3px)'"
     onmouseout="this.style.transform=''">
    <div style="font-size:1.6rem;margin-bottom:8px">💰</div>
    <div style="font-weight:700;margin-bottom:3px">Calcular Nómina</div>
    <div style="font-size:.78rem;color:var(--text2)">Período: <%= periodoActual %></div>
  </a>
  <a href="<%= request.getContextPath() %>/app/permisos" class="card"
     style="text-decoration:none;cursor:pointer;transition:transform .2s"
     onmouseover="this.style.transform='translateY(-3px)'"
     onmouseout="this.style.transform=''">
    <div style="font-size:1.6rem;margin-bottom:8px">🗒️</div>
    <div style="font-weight:700;margin-bottom:3px">Permisos</div>
    <div style="font-size:.78rem;color:var(--text2)">
      <%= permPendientes %> solicitudes pendientes
    </div>
  </a>
</div>

<div class="card">
  <div class="sec-head"><h2>Bienvenido a SISNOM</h2></div>
  <p style="font-size:.85rem;color:var(--text2);line-height:1.7">
    Sistema de Gestión de Nómina – Ficha 3070200 – SENA.<br>
    Usa el menú lateral para navegar entre los módulos del sistema.
    Los datos se guardan en tiempo real en la base de datos MySQL.
  </p>
</div>

<%@ include file="footer.jsp" %>
