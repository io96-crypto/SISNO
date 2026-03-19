package servlet;

import dao.PermisoDAO;
import modelo.Permiso;
import modelo.Usuario;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/app/permisos")
public class PermisoServlet extends HttpServlet {

    private final PermisoDAO dao = new PermisoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String accion = req.getParameter("accion");

        try {
            Usuario u = (Usuario) req.getSession().getAttribute("usuario");

            if ("aprobar".equals(accion) || "rechazar".equals(accion)) {
                int id     = Integer.parseInt(req.getParameter("id"));
                String est = "aprobar".equals(accion) ? "aprobado" : "rechazado";
                dao.cambiarEstado(id, est, u.getId());
                resp.sendRedirect(req.getContextPath() + "/app/permisos?msg=" + est);
                return;
            }

            // Si el rol es empleado, solo ve sus propios permisos
            if ("empleado".equals(u.getRol())) {
                req.setAttribute("permisos", dao.listarPorEmpleado(u.getEmpleadoId()));
            } else {
                req.setAttribute("permisos", dao.listar());
            }
            req.setAttribute("pendientes", dao.contarPendientes());
            req.getRequestDispatcher("/app/permisos.jsp").forward(req, resp);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        try {
            Usuario u = (Usuario) req.getSession().getAttribute("usuario");

            Permiso p = new Permiso();

            // Si es administrador o RRHH puede seleccionar empleado; si es empleado usa su propio id
            String empIdStr = req.getParameter("empleado_id");
            if (empIdStr != null && !empIdStr.isEmpty()) {
                p.setEmpleadoId(Integer.parseInt(empIdStr));
            } else {
                p.setEmpleadoId(u.getEmpleadoId());
            }

            p.setTipo(req.getParameter("tipo"));
            p.setFechaInicio(Date.valueOf(req.getParameter("fecha_inicio")));
            p.setFechaFin(Date.valueOf(req.getParameter("fecha_fin")));

            // Calcular días
            long diff = p.getFechaFin().getTime() - p.getFechaInicio().getTime();
            int dias = (int)(diff / (1000 * 60 * 60 * 24)) + 1;
            p.setDias(dias);
            p.setJustificacion(req.getParameter("justificacion"));

            dao.insertar(p);
            resp.sendRedirect(req.getContextPath() + "/app/permisos?msg=solicitado");

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
