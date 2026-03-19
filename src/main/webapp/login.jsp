<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>SISNOM – Iniciar Sesión</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sisnom.css">
</head>
<body class="login-body">
<div class="login-wrap">
  <div class="login-card">
    <div class="brand">SIS<span>NOM</span></div>
    <div class="brand-sub">Sistema de Gestión de Nómina</div>

    <% if (request.getAttribute("error") != null) { %>
      <div class="alert alert-error">${error}</div>
    <% } %>

    <form action="${pageContext.request.contextPath}/LoginServlet" method="post">
      <div class="field">
        <label>Correo</label>
        <input type="email" name="email" required placeholder="usuario@empresa.co"
               value="${param.email}">
      </div>
      <div class="field">
        <label>Contraseña</label>
        <input type="password" name="password" required placeholder="••••••••">
      </div>
      <button type="submit" class="btn btn-primary btn-full">Iniciar Sesión →</button>
    </form>

    <div class="login-hint">
      Prueba: <strong>admin@sisnom.co</strong> / <strong>Admin2024</strong>
    </div>
  </div>
</div>
</body>
</html>
