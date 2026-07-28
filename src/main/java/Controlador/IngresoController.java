package Controlador;

import Modelo.Ingreso;
import Modelo.Socio;
import Servicio.IngresoService;
import Servicio.SocioService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/ingresos")
public class IngresoController extends HttpServlet {

    private IngresoService service = new IngresoService();
    private SocioService socioService = new SocioService();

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
                nuevo(request, response);
                break;

            default:
                listar(request, response);

        }

    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        guardar(request, response);

    }

    private void listar(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        try {

            request.setAttribute(
                    "listaIngresos",
                    service.listar());

            request.getRequestDispatcher("/ingresos.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            throw new ServletException(e);

        }

    }

    private void nuevo(HttpServletRequest request,
                       HttpServletResponse response)
            throws ServletException, IOException {

        try {

            request.setAttribute(
                    "listaSocios",
                    socioService.listar());

            request.getRequestDispatcher("/formIngreso.jsp")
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

            Ingreso ingreso = new Ingreso();

            ingreso.setSocio(socio);

            service.registrar(ingreso);

            response.sendRedirect("ingresos?accion=listar");

        } catch (Exception e) {

            request.setAttribute("error", e.getMessage());

            nuevo(request, response);

        }

    }

}