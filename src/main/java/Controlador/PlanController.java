package Controlador;

import Modelo.Plan;
import Servicio.PlanService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/planes")
public class PlanController extends HttpServlet {

    private PlanService service = new PlanService();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion == null) {
            accion = "listar";
        }

        switch (accion) {

            case "listar":
                listar(request, response);
                break;

            case "editar":
                cargarPlan(request, response);
                break;

            case "inactivar":
                inactivar(request, response);
                break;

            default:
                listar(request, response);
        }

    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        switch (accion) {

            case "guardar":
                guardar(request, response);
                break;

            case "actualizar":
                actualizar(request, response);
                break;

        }

    }

    private void listar(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        try {

            request.setAttribute(
                    "listaPlanes",
                    service.listar()
            );

            request.getRequestDispatcher("/planes.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            throw new ServletException(e);

        }

    }

    private void guardar(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException, ServletException {

        try {

            Plan plan = new Plan();

            plan.setNombre(request.getParameter("nombre"));

            plan.setDuracionDias(
                    Integer.parseInt(
                            request.getParameter("duracionDias"))
            );

            plan.setValor(
                    new BigDecimal(
                            request.getParameter("valor"))
            );

            plan.setActivo(true);

            service.registrar(plan);

            response.sendRedirect("planes?accion=listar");

        } catch (Exception e) {

            request.setAttribute("error", e.getMessage());

            request.getRequestDispatcher("/formPlan.jsp")
                    .forward(request, response);

        }

    }

    private void cargarPlan(HttpServletRequest request,
                            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(
                    request.getParameter("id"));

            request.setAttribute(
                    "plan",
                    service.buscarPorId(id)
            );

            request.getRequestDispatcher("/formPlan.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            throw new ServletException(e);

        }

    }

    private void actualizar(HttpServletRequest request,
                            HttpServletResponse response)
            throws IOException, ServletException {

        try {

            Plan plan = new Plan();

            plan.setIdPlan(
                    Integer.parseInt(
                            request.getParameter("id"))
            );

            plan.setNombre(request.getParameter("nombre"));

            plan.setDuracionDias(
                    Integer.parseInt(
                            request.getParameter("duracionDias"))
            );

            plan.setValor(
                    new BigDecimal(
                            request.getParameter("valor"))
            );

            plan.setActivo(true);

            service.actualizar(plan);

            response.sendRedirect("planes?accion=listar");

        } catch (Exception e) {

            request.setAttribute("error", e.getMessage());

            request.getRequestDispatcher("/formPlan.jsp")
                    .forward(request, response);

        }

    }

    private void inactivar(HttpServletRequest request,
                           HttpServletResponse response)
            throws IOException {

        try {

            int id = Integer.parseInt(
                    request.getParameter("id"));

            service.inactivar(id);

            response.sendRedirect("planes?accion=listar");

        } catch (Exception e) {

            throw new IOException(e);

        }

    }

}