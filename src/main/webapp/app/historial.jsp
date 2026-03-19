<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    String pageTitle = "Historial de Pagos";
    modelo.Usuario uHist = (modelo.Usuario) session.getAttribute("usuario");
    dao.NominaDAO nomHistDao = new dao.NominaDAO();
    java.util.List<modelo.Nomina> historial;
    if ("empleado".equals(uHist.getRol())) {
        historial = nomHistDao.historialEmpleado(uHist.getEmpleadoId());
    } else {
        // Para admin/rrhh/contador: mostrar todos (listar por período vacío = todos)
        historial = new java.util.ArrayList<>();
        // Cargar últimos 3 períodos
        java.time.YearMonth ym = java.time.YearMonth.now();
        for (int i = 0; i < 3; i++) {
            historial.addAll(nomHistDao.listarPorPeriodo(ym.minusMonths(i).toString()));
        }
    }
    request.setAttribute("historial", historial);
%>
<%@ include file="header.jsp" %>

<div class="sec-head"><h2>Historial de Pagos</h2></div>

<div class="card">
  <div class="tbl-wrap">
    <table>
      <thead>
        <tr><th>Período</th><th>Empleado</th><th>Salario Base</th>
            <th>Aux. Transporte</th><th>Deducciones</th><th>Neto Pagado</th><th>Estado</th></tr>
      </thead>
      <tbody>
        <c:forEach var="n" items="${historial}">
          <tr>
            <td class="mono">${n.periodo}</td>
            <td style="font-weight:600">${n.empleadoNombre}</td>
            <td>$<fmt:formatNumber value="${n.salarioBase}" pattern="#,##0"/></td>
            <td style="color:var(--green)">$<fmt:formatNumber value="${n.auxTransporte}" pattern="#,##0"/></td>
            <td style="color:var(--red)">$<fmt:formatNumber value="${n.totalDeducciones}" pattern="#,##0"/></td>
            <td style="font-weight:700">$<fmt:formatNumber value="${n.neto}" pattern="#,##0"/></td>
            <td><span class="badge ${n.estado == 'pagado' ? 'bg' : 'by'}">${n.estado}</span></td>
          </tr>
        </c:forEach>
        <c:if test="${empty historial}">
          <tr><td colspan="7" style="text-align:center;color:var(--text3);padding:24px">
            No hay historial de pagos disponible.
          </td></tr>
        </c:if>
      </tbody>
    </table>
  </div>
</div>

<%@ include file="footer.jsp" %>
