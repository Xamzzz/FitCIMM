package Controlador;

import Modelo.Membresia;
import Modelo.Plan;
import Modelo.Socio;
import Servicio.MembresiaService;
import Servicio.PlanService;
import Servicio.SocioService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/membresias")
public class MembresiaController extends HttpServlet {

    private MembresiaService service = new MembresiaService();
    private SocioService socioService = new SocioService();
    private PlanService planService = new PlanService();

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

            case "nuevo":
                cargarFormulario(request, response);
                break;

            case "editar":
                editar(request, response);
                break;

            case "eliminar":
                eliminar(request, response);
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
                    "listaMembresias",
                    service.listar());

            request.getRequestDispatcher("/membresias.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            throw new ServletException(e);

        }

    }

    private void cargarFormulario(HttpServletRequest request,
                                  HttpServletResponse response)
            throws ServletException, IOException {

        try {

            request.setAttribute(
                    "listaSocios",
                    socioService.listar());

            request.setAttribute(
                    "listaPlanes",
                    planService.listar());

            request.getRequestDispatcher("/formMembresia.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            throw new ServletException(e);

        }

    }

    private void guardar(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Socio socio = new Socio();
            socio.setIdSocio(
                    Integer.parseInt(request.getParameter("idSocio")));

            Plan plan = new Plan();
            plan.setIdPlan(
                    Integer.parseInt(request.getParameter("idPlan")));

            Membresia membresia = new Membresia();

            membresia.setSocio(socio);
            membresia.setPlan(plan);

            membresia.setFechaInicio(
                    LocalDate.parse(
                            request.getParameter("fechaInicio")));

            service.registrar(membresia);

            response.sendRedirect("membresias?accion=listar");

        } catch (Exception e) {

            request.setAttribute("error", e.getMessage());

            cargarFormulario(request, response);

        }

    }

    private void editar(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(request.getParameter("id"));

            request.setAttribute(
                    "membresia",
                    service.buscarPorId(id));

            request.setAttribute(
                    "listaSocios",
                    socioService.listar());

            request.setAttribute(
                    "listaPlanes",
                    planService.listar());

            request.getRequestDispatcher("/formMembresia.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            throw new ServletException(e);

        }

    }

    private void actualizar(HttpServletRequest request,
                            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Socio socio = new Socio();
            socio.setIdSocio(
                    Integer.parseInt(request.getParameter("idSocio")));

            Plan plan = new Plan();
            plan.setIdPlan(
                    Integer.parseInt(request.getParameter("idPlan")));

            Membresia membresia = new Membresia();

            membresia.setIdMembresia(
                    Integer.parseInt(request.getParameter("id")));

            membresia.setSocio(socio);
            membresia.setPlan(plan);

            membresia.setFechaInicio(
                    LocalDate.parse(
                            request.getParameter("fechaInicio")));

            service.actualizar(membresia);

            response.sendRedirect("membresias?accion=listar");

        } catch (Exception e) {

            request.setAttribute("error", e.getMessage());

            cargarFormulario(request, response);

        }

    }

    private void eliminar(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException {

        try {

            int id = Integer.parseInt(request.getParameter("id"));

            service.eliminar(id);

            response.sendRedirect("membresias?accion=listar");

        } catch (Exception e) {

            throw new IOException(e);

        }

    }

}