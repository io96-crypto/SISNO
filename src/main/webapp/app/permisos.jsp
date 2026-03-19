<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<% String pageTitle = "Permisos y Ausencias"; %>
<%@ include file="header.jsp" %>

<c:if test="${param.msg == 'solicitado'}">
  <div class="alert alert-success mb16">✅ Solicitud enviada correctamente.</div>
</c:if>
<c:if test="${param.msg == 'aprobado'}">
  <div class="alert alert-success mb16">✅ Permiso aprobado.</div>
</c:if>
<c:if test="${param.msg == 'rechazado'}">
  <div class="alert alert-info mb16">ℹ️ Permiso rechazado.</div>
</c:if>

<div class="g2 mb20">
  <!-- TABLA DE PERMISOS -->
  <div style="grid-column:1/-1">
    <div class="sec-head">
      <div>
        <h2>Solicitudes de Permiso</h2>
        <div class="sec-head-sub">${pendientes} pendientes de aprobación</div>
      </div>
    </div>
    <div class="card">
      <div class="tbl-wrap">
        <table>
          <thead>
            <tr><th>Empleado</th><th>Tipo</th><th>Inicio</th><th>Fin</th><th>Días</th><th>Estado</th><th>Acciones</th></tr>
          </thead>
          <tbody>
            <c:forEach var="p" items="${permisos}">
              <tr>
                <td style="font-weight:600">${p.empleadoNombre}</td>
                <td><span class="badge bb">${p.tipo}</span></td>
                <td>${p.fechaInicio}</td>
                <td>${p.fechaFin}</td>
                <td>${p.dias}</td>
                <td>
                  <span class="badge
                    <c:choose>
                      <c:when test="${p.estado == 'aprobado'}">bg</c:when>
                      <c:when test="${p.estado == 'rechazado'}">br</c:when>
                      <c:otherwise>by</c:otherwise>
                    </c:choose>">
                    ${p.estado}
                  </span>
                </td>
                <td style="display:flex;gap:6px">
                  <c:if test="${p.estado == 'pendiente'}">
                    <a href="${pageContext.request.contextPath}/app/permisos?accion=aprobar&id=${p.id}"
                       class="btn btn-success btn-xs"
                       onclick="return confirm('¿Aprobar permiso de ${p.empleadoNombre}?')">✓</a>
                    <a href="${pageContext.request.contextPath}/app/permisos?accion=rechazar&id=${p.id}"
                       class="btn btn-danger btn-xs"
                       onclick="return confirm('¿Rechazar permiso de ${p.empleadoNombre}?')">✗</a>
                  </c:if>
                  <c:if test="${p.estado != 'pendiente'}">
                    <span style="color:var(--text3);font-size:.76rem">—</span>
                  </c:if>
                </td>
              </tr>
            </c:forEach>
            <c:if test="${empty permisos}">
              <tr><td colspan="7" style="text-align:center;color:var(--text3);padding:24px">
                No hay solicitudes registradas.
              </td></tr>
            </c:if>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>

<!-- NUEVA SOLICITUD -->
<div class="card" style="max-width:600px">
  <div class="sec-head"><h2>Nueva Solicitud de Permiso</h2></div>
  <form action="${pageContext.request.contextPath}/app/permisos" method="post">

    <%-- Si el rol permite seleccionar empleado --%>
    <%
      modelo.Usuario u = (modelo.Usuario) session.getAttribute("usuario");
      if (!u.getRol().equals("empleado")) {
    %>
    <div class="field">
      <label>Empleado</label>
      <select name="empleado_id">
        <%
          java.util.List<modelo.Empleado> emps = new dao.EmpleadoDAO().listar();
          for (modelo.Empleado e : emps) {
        %>
          <option value="<%= e.getId() %>"><%= e.getNombreCompleto() %> – <%= e.getCargo() %></option>
        <% } %>
      </select>
    </div>
    <% } %>

    <div class="field">
      <label>Tipo de Permiso</label>
      <select name="tipo">
        <option value="vacaciones">Vacaciones</option>
        <option value="enfermedad">Enfermedad</option>
        <option value="calamidad">Calamidad Doméstica</option>
        <option value="personal">Permiso Personal</option>
        <option value="cita_medica">Cita Médica</option>
      </select>
    </div>
    <div class="form-grid">
      <div class="fg">
        <label>Fecha Inicio *</label>
        <input type="date" name="fecha_inicio" required>
      </div>
      <div class="fg">
        <label>Fecha Fin *</label>
        <input type="date" name="fecha_fin" required>
      </div>
    </div>
    <div class="field" style="margin-top:14px">
      <label>Justificación</label>
      <textarea name="justificacion" rows="3" placeholder="Motivo del permiso..."></textarea>
    </div>
    <div style="background:rgba(91,143,249,.08);border:1px solid rgba(91,143,249,.2);
                border-radius:9px;padding:10px 12px;font-size:.78rem;color:var(--text2);margin-bottom:14px">
      ℹ️ El supervisor será notificado automáticamente al enviar la solicitud.
    </div>
    <div class="form-actions">
      <button type="submit" class="btn btn-primary">Enviar Solicitud</button>
    </div>
  </form>
</div>

<%@ include file="footer.jsp" %>
