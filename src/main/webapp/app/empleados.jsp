<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<% String pageTitle = "Registro de Empleados"; %>
<%@ include file="header.jsp" %>

<!-- Mensajes -->
<c:if test="${param.msg == 'registrado'}">
  <div class="alert alert-success mb16">✅ Empleado registrado correctamente.</div>
</c:if>
<c:if test="${param.msg == 'actualizado'}">
  <div class="alert alert-success mb16">✅ Empleado actualizado correctamente.</div>
</c:if>
<c:if test="${param.msg == 'desactivado'}">
  <div class="alert alert-info mb16">ℹ️ Empleado desactivado del sistema.</div>
</c:if>

<div class="sec-head">
  <div>
    <h2>Empleados</h2>
    <div class="sec-head-sub">${fn:length(empleados)} empleados cargados</div>
  </div>
  <a href="${pageContext.request.contextPath}/app/empleado_form.jsp" class="btn btn-primary">
    + Nuevo Empleado
  </a>
</div>

<!-- Buscador rápido -->
<div class="card card-sm mb16">
  <input type="text" id="buscador" placeholder="🔍 Buscar por nombre, cédula o cargo..."
         oninput="filtrar(this.value)"
         style="width:100%;padding:9px 12px;background:var(--surface2);border:1.5px solid var(--border);
                border-radius:9px;color:var(--text);font-family:inherit;font-size:.86rem;outline:none;">
</div>

<div class="card">
  <div class="tbl-wrap">
    <table id="tabla-emp">
      <thead>
        <tr>
          <th>ID</th><th>Cédula</th><th>Nombre Completo</th><th>Cargo</th>
          <th>Departamento</th><th>Salario Base</th><th>Contrato</th><th>Estado</th><th>Acciones</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach var="e" items="${empleados}">
          <tr>
            <td class="mono">${e.id}</td>
            <td class="mono">${e.cedula}</td>
            <td style="font-weight:600">${e.nombreCompleto}</td>
            <td>${e.cargo}</td>
            <td>${e.deptoNombre}</td>
            <td>$<fmt:formatNumber value="${e.salarioBase}" pattern="#,##0" xmlns:fmt="http://java.sun.com/jsp/jstl/fmt"/></td>
            <td><span class="badge bb">${e.tipoContrato}</span></td>
            <td>
              <span class="badge
                <c:choose>
                  <c:when test="${e.estado == 'activo'}">bg</c:when>
                  <c:when test="${e.estado == 'licencia'}">by</c:when>
                  <c:otherwise>br</c:otherwise>
                </c:choose>">
                ${e.estado}
              </span>
            </td>
            <td style="display:flex;gap:6px">
              <a href="${pageContext.request.contextPath}/app/empleados?accion=editar&id=${e.id}"
                 class="btn btn-outline btn-xs">Editar</a>
              <a href="${pageContext.request.contextPath}/app/empleados?accion=desactivar&id=${e.id}"
                 class="btn btn-danger btn-xs"
                 onclick="return confirm('¿Desactivar a ${e.nombreCompleto}?')">✕</a>
            </td>
          </tr>
        </c:forEach>
        <c:if test="${empty empleados}">
          <tr><td colspan="9" style="text-align:center;color:var(--text3);padding:30px">
            No hay empleados registrados. <a href="${pageContext.request.contextPath}/app/empleado_form.jsp">Registrar el primero →</a>
          </td></tr>
        </c:if>
      </tbody>
    </table>
  </div>
</div>

<script>
function filtrar(q) {
  q = q.toLowerCase();
  document.querySelectorAll('#tabla-emp tbody tr').forEach(tr => {
    tr.style.display = tr.innerText.toLowerCase().includes(q) ? '' : 'none';
  });
}
</script>

<%@ include file="footer.jsp" %>
