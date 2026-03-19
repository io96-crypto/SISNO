<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<% String pageTitle = "Gestión de Nómina"; %>
<%@ include file="header.jsp" %>

<!-- Mensajes -->
<c:if test="${param.msg == 'pagado'}">
  <div class="alert alert-success mb16">✅ Nómina marcada como pagada correctamente.</div>
</c:if>
<c:if test="${not empty param.msg and param.msg.startsWith('calculados')}">
  <div class="alert alert-success mb16">
    ⚡ Nómina calculada: <%= request.getParameter("msg") != null ? request.getParameter("msg").replace("calculados:","") : "" %> empleados procesados.
  </div>
</c:if>

<div class="sec-head">
  <div>
    <h2>Gestión de Nómina</h2>
    <div class="sec-head-sub">Período: ${periodoActual}</div>
  </div>
  <div style="display:flex;gap:8px;flex-wrap:wrap">
    <!-- Selector de período -->
    <form method="get" style="display:flex;gap:8px;align-items:center">
      <input type="month" name="periodo" value="${periodoActual}"
             style="padding:7px 10px;background:var(--surface2);border:1.5px solid var(--border);
                    border-radius:9px;color:var(--text);font-family:inherit;font-size:.82rem;outline:none;">
      <button type="submit" class="btn btn-outline btn-sm">Ver</button>
    </form>
    <!-- Calcular -->
    <form method="post" style="display:inline">
      <input type="hidden" name="accion" value="calcular">
      <input type="hidden" name="periodo" value="${periodoActual}">
      <button type="submit" class="btn btn-outline">⚡ Calcular</button>
    </form>
    <!-- Marcar pagado -->
    <form method="post" style="display:inline"
          onsubmit="return confirm('¿Marcar toda la nómina de ${periodoActual} como PAGADA?')">
      <input type="hidden" name="accion" value="pagar">
      <input type="hidden" name="periodo" value="${periodoActual}">
      <button type="submit" class="btn btn-primary">✓ Marcar Pagado</button>
    </form>
  </div>
</div>

<!-- Resumen -->
<div class="g3 mb16">
  <div class="card card-sm">
    <div class="stat-label">Empleados</div>
    <div class="stat-val">${totalEmpleados}</div>
  </div>
  <div class="card card-sm">
    <div class="stat-label">Total a Pagar</div>
    <div class="stat-val" style="font-size:1.3rem">
      $<fmt:formatNumber value="${totalNeto}" pattern="#,##0"/>
    </div>
  </div>
  <div class="card card-sm">
    <div class="stat-label">Registros en período</div>
    <div class="stat-val">${fn:length(nominas)}</div>
  </div>
</div>

<div class="card">
  <div class="tbl-wrap">
    <table>
      <thead>
        <tr>
          <th>Empleado</th><th>Cargo</th><th>Salario Base</th>
          <th>Aux. Transporte</th><th>Deducciones</th><th>Neto</th><th>Estado</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach var="n" items="${nominas}">
          <tr>
            <td style="font-weight:600">${n.empleadoNombre}</td>
            <td>${n.cargo}</td>
            <td>$<fmt:formatNumber value="${n.salarioBase}" pattern="#,##0"/></td>
            <td style="color:var(--green)">$<fmt:formatNumber value="${n.auxTransporte}" pattern="#,##0"/></td>
            <td style="color:var(--red)">
              $<fmt:formatNumber value="${n.totalDeducciones}" pattern="#,##0"/>
              <div style="font-size:.7rem;color:var(--text3)">
                Salud: $<fmt:formatNumber value="${n.dedSalud}" pattern="#,##0"/> |
                Pensión: $<fmt:formatNumber value="${n.dedPension}" pattern="#,##0"/>
              </div>
            </td>
            <td style="font-weight:700">$<fmt:formatNumber value="${n.neto}" pattern="#,##0"/></td>
            <td>
              <span class="badge ${n.estado == 'pagado' ? 'bg' : 'by'}">${n.estado}</span>
            </td>
          </tr>
        </c:forEach>
        <c:if test="${empty nominas}">
          <tr><td colspan="7" style="text-align:center;color:var(--text3);padding:30px">
            No hay nómina calculada para este período.
            Haz clic en "⚡ Calcular" para generarla.
          </td></tr>
        </c:if>
      </tbody>
    </table>
  </div>
</div>

<%@ include file="footer.jsp" %>
