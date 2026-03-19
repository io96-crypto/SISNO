package servlet;

import dao.NominaDAO;
import dao.EmpleadoDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/app/nomina")
public class NominaServlet extends HttpServlet {

    private final NominaDAO dao     = new NominaDAO();
    private final EmpleadoDAO empDao = new EmpleadoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String periodo = req.getParameter("periodo");
        if (periodo == null || periodo.isEmpty()) {
            // Período actual (año-mes)
            java.time.YearMonth ym = java.time.YearMonth.now();
            periodo = ym.toString();   // Ej: "2024-11"
        }

        try {
            req.setAttribute("nominas",       dao.listarPorPeriodo(periodo));
            req.setAttribute("totalNeto",     dao.totalNeto(periodo));
            req.setAttribute("periodoActual", periodo);
            req.setAttribute("totalEmpleados", empDao.contarActivos());
            req.getRequestDispatcher("/app/nomina.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String accion  = req.getParameter("accion");
        String periodo = req.getParameter("periodo");

        try {
            if ("calcular".equals(accion)) {
                int n = dao.calcularPeriodo(periodo);
                resp.sendRedirect(req.getContextPath()
                        + "/app/nomina?periodo=" + periodo
                        + "&msg=calculados:" + n);
            } else if ("pagar".equals(accion)) {
                dao.marcarPagado(periodo);
                resp.sendRedirect(req.getContextPath()
                        + "/app/nomina?periodo=" + periodo + "&msg=pagado");
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
