package servlet;

import dao.EmpleadoDAO;
import modelo.Empleado;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;

@WebServlet("/app/empleados")
public class EmpleadoServlet extends HttpServlet {

    private final EmpleadoDAO dao = new EmpleadoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String accion = req.getParameter("accion");
        if (accion == null) accion = "listar";

        try {
            switch (accion) {
                case "listar" -> {
                    req.setAttribute("empleados", dao.listar());
                    req.getRequestDispatcher("/app/empleados.jsp").forward(req, resp);
                }
                case "editar" -> {
                    int id = Integer.parseInt(req.getParameter("id"));
                    req.setAttribute("empleado", dao.buscarPorId(id));
                    req.getRequestDispatcher("/app/empleado_form.jsp").forward(req, resp);
                }
                case "desactivar" -> {
                    int id = Integer.parseInt(req.getParameter("id"));
                    dao.desactivar(id);
                    resp.sendRedirect(req.getContextPath() + "/app/empleados?msg=desactivado");
                }
                default -> resp.sendRedirect(req.getContextPath() + "/app/empleados");
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        String accion = req.getParameter("accion");

        try {
            Empleado e = new Empleado();
            String idStr = req.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) e.setId(Integer.parseInt(idStr));

            e.setCedula(req.getParameter("cedula").trim());
            e.setNombres(req.getParameter("nombres").trim());
            e.setApellidos(req.getParameter("apellidos").trim());
            e.setCargo(req.getParameter("cargo").trim());
            e.setDeptoId(Integer.parseInt(req.getParameter("depto_id")));
            e.setSalarioBase(new BigDecimal(req.getParameter("salario_base")));
            e.setTipoContrato(req.getParameter("tipo_contrato"));
            e.setEmail(req.getParameter("email"));
            e.setEps(req.getParameter("eps"));

            String fi = req.getParameter("fecha_ingreso");
            if (fi != null && !fi.isEmpty()) e.setFechaIngreso(Date.valueOf(fi));

            // Validar cédula duplicada
            if (dao.existeCedula(e.getCedula(), e.getId())) {
                req.setAttribute("error", "Ya existe un empleado con esa cédula.");
                req.setAttribute("empleado", e);
                req.getRequestDispatcher("/app/empleado_form.jsp").forward(req, resp);
                return;
            }

            if ("insertar".equals(accion)) {
                dao.insertar(e);
                resp.sendRedirect(req.getContextPath() + "/app/empleados?msg=registrado");
            } else {
                e.setEstado(req.getParameter("estado"));
                dao.actualizar(e);
                resp.sendRedirect(req.getContextPath() + "/app/empleados?msg=actualizado");
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }
}
