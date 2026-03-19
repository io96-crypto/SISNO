<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    String pageTitle = (request.getAttribute("empleado") != null) ? "Editar Empleado" : "Nuevo Empleado";

    // Cargar departamentos
    java.util.List<java.util.Map<String,Object>> deptos = new java.util.ArrayList<>();
    try (java.sql.Connection cn = config.Conexion.getConnection();
         java.sql.PreparedStatement ps = cn.prepareStatement("SELECT id, nombre FROM departamentos ORDER BY nombre");
         java.sql.ResultSet rs = ps.executeQuery()) {
        while (rs.next()) {
            java.util.Map<String,Object> m = new java.util.HashMap<>();
            m.put("id", rs.getInt("id"));
            m.put("nombre", rs.getString("nombre"));
            deptos.add(m);
        }
    }
    request.setAttribute("deptos", deptos);

    modelo.Empleado emp = (modelo.Empleado) request.getAttribute("empleado");
    boolean editar = emp != null;
%>
<%@ include file="header.jsp" %>

<div class="sec-head">
  <h2><%= pageTitle %></h2>
  <a href="${pageContext.request.contextPath}/app/empleados" class="btn btn-outline">← Volver</a>
</div>

<% if (request.getAttribute("error") != null) { %>
  <div class="alert alert-error mb16">${error}</div>
<% } %>

<div class="card" style="max-width:720px">
  <form action="${pageContext.request.contextPath}/app/empleados" method="post">
    <input type="hidden" name="accion" value="<%= editar ? "actualizar" : "insertar" %>">
    <% if (editar) { %>
      <input type="hidden" name="id" value="<%= emp.getId() %>">
    <% } %>

    <div class="form-grid">
      <div class="fg">
        <label>Nombres *</label>
        <input type="text" name="nombres" required
               value="<%= editar ? emp.getNombres() : "" %>"
               placeholder="Nombres completos">
      </div>
      <div class="fg">
        <label>Apellidos *</label>
        <input type="text" name="apellidos" required
               value="<%= editar ? emp.getApellidos() : "" %>"
               placeholder="Apellidos">
      </div>
      <div class="fg">
        <label>Cédula *</label>
        <input type="text" name="cedula" required
               value="<%= editar ? emp.getCedula() : "" %>"
               placeholder="Número de cédula">
      </div>
      <div class="fg">
        <label>Cargo *</label>
        <input type="text" name="cargo" required
               value="<%= editar ? emp.getCargo() : "" %>"
               placeholder="Cargo o posición">
      </div>
      <div class="fg">
        <label>Departamento</label>
        <select name="depto_id">
          <c:forEach var="d" items="${deptos}">
            <option value="${d.id}"
              <%= (editar && emp.getDeptoId() == ((java.util.Map)pageContext.findAttribute("d") != null ? (Integer)((java.util.Map)pageContext.findAttribute("d")).get("id") : -1)) ? "selected" : "" %>>
              ${d.nombre}
            </option>
          </c:forEach>
        </select>
      </div>
      <div class="fg">
        <label>Salario Base *</label>
        <input type="number" name="salario_base" required min="1300000" step="1000"
               value="<%= editar ? emp.getSalarioBase() : "" %>"
               placeholder="Ej: 2800000">
      </div>
      <div class="fg">
        <label>Tipo de Contrato</label>
        <select name="tipo_contrato">
          <option value="indefinido"  <%= editar && "indefinido".equals(emp.getTipoContrato())  ? "selected" : "" %>>Término Indefinido</option>
          <option value="fijo"        <%= editar && "fijo".equals(emp.getTipoContrato())        ? "selected" : "" %>>Término Fijo</option>
          <option value="servicios"   <%= editar && "servicios".equals(emp.getTipoContrato())   ? "selected" : "" %>>Prestación de Servicios</option>
        </select>
      </div>
      <div class="fg">
        <label>Fecha de Ingreso</label>
        <input type="date" name="fecha_ingreso"
               value="<%= editar && emp.getFechaIngreso() != null ? emp.getFechaIngreso() : "" %>">
      </div>
      <div class="fg">
        <label>Correo Corporativo</label>
        <input type="email" name="email"
               value="<%= editar ? (emp.getEmail() != null ? emp.getEmail() : "") : "" %>"
               placeholder="correo@empresa.co">
      </div>
      <div class="fg">
        <label>EPS</label>
        <input type="text" name="eps"
               value="<%= editar ? (emp.getEps() != null ? emp.getEps() : "") : "" %>"
               placeholder="Entidad de salud">
      </div>
      <% if (editar) { %>
      <div class="fg">
        <label>Estado</label>
        <select name="estado">
          <option value="activo"   <%= "activo".equals(emp.getEstado())   ? "selected" : "" %>>Activo</option>
          <option value="licencia" <%= "licencia".equals(emp.getEstado()) ? "selected" : "" %>>Licencia</option>
          <option value="inactivo" <%= "inactivo".equals(emp.getEstado()) ? "selected" : "" %>>Inactivo</option>
        </select>
      </div>
      <% } %>
    </div>

    <div class="form-actions">
      <a href="${pageContext.request.contextPath}/app/empleados" class="btn btn-outline">Cancelar</a>
      <button type="submit" class="btn btn-primary">
        <%= editar ? "Guardar Cambios" : "Registrar Empleado" %>
      </button>
    </div>
  </form>
</div>

<%@ include file="footer.jsp" %>
