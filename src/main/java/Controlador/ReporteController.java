package Controlador;

import Servicio.ReporteService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/reportes")
public class ReporteController extends HttpServlet {

    private ReporteService service = new ReporteService();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String tipo = request.getParameter("tipo");

        try {

            if (tipo != null) {

                switch (tipo) {

                    case "membresias":

                        request.setAttribute(
                                "datos",
                                service.listarMembresiasVigentes());

                        break;

                    case "ingresos":

                        request.setAttribute(
                                "datos",
                                service.listarIngresosHoy());

                        break;

                    case "socios":

                        request.setAttribute(
                                "datos",
                                service.listarSociosSinMembresia());

                        break;

                    case "planes":

                        request.setAttribute(
                                "datos",
                                service.listarPlanesMasVendidos());

                        break;

                }

            }

            request.setAttribute("tipo", tipo);

            request.getRequestDispatcher("/reportes.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            throw new ServletException(e);

        }

    }

}