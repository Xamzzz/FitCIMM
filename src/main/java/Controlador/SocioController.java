package Controlador;

import Modelo.Socio;
import Servicio.SocioService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/socios")
public class SocioController extends HttpServlet {

    private SocioService service = new SocioService();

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

            case "detalle":
                detalle(request, response);
                break;

            case "editar":
                cargarSocio(request, response);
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

            request.setAttribute("listaSocios", service.listar());

            request.getRequestDispatcher("/socios.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            throw new ServletException(e);

        }

    }

    private void detalle(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(request.getParameter("id"));

            request.setAttribute(
                    "socio",
                    service.buscarPorId(id)
            );

            request.getRequestDispatcher("/detalleSocio.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            throw new ServletException(e);

        }

    }

    private void guardar(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException, ServletException {

        try {

            Socio socio = new Socio();

            socio.setDocumento(request.getParameter("documento"));
            socio.setNombres(request.getParameter("nombres"));
            socio.setApellidos(request.getParameter("apellidos"));
            socio.setTelefono(request.getParameter("telefono"));
            socio.setCorreo(request.getParameter("correo"));
            socio.setFechaNacimiento(
                    LocalDate.parse(request.getParameter("fechaNacimiento"))
            );

            socio.setActivo(true);

            service.registrar(socio);

            response.sendRedirect("socios?accion=listar");

        } catch (Exception e) {

            request.setAttribute("error", e.getMessage());

            request.getRequestDispatcher("/formSocio.jsp")
                    .forward(request, response);

        }

    }

    private void cargarSocio(HttpServletRequest request,
                             HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(request.getParameter("id"));

            request.setAttribute(
                    "socio",
                    service.buscarPorId(id)
            );

            request.getRequestDispatcher("/formSocio.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            throw new ServletException(e);

        }

    }

    private void actualizar(HttpServletRequest request,
                            HttpServletResponse response)
            throws IOException, ServletException {

        try {

            Socio socio = new Socio();

            socio.setIdSocio(Integer.parseInt(request.getParameter("id")));

            socio.setDocumento(request.getParameter("documento"));
            socio.setNombres(request.getParameter("nombres"));
            socio.setApellidos(request.getParameter("apellidos"));
            socio.setTelefono(request.getParameter("telefono"));
            socio.setCorreo(request.getParameter("correo"));
            socio.setFechaNacimiento(
                    LocalDate.parse(request.getParameter("fechaNacimiento"))
            );

            socio.setActivo(true);

            service.actualizar(socio);

            response.sendRedirect("socios?accion=listar");

        } catch (Exception e) {

            request.setAttribute("error", e.getMessage());

            request.getRequestDispatcher("/formSocio.jsp")
                    .forward(request, response);

        }

    }

    private void inactivar(HttpServletRequest request,
                           HttpServletResponse response)
            throws IOException {

        try {

            int id = Integer.parseInt(request.getParameter("id"));

            service.inactivar(id);

            response.sendRedirect("socios?accion=listar");

        } catch (Exception e) {

            throw new IOException(e);

        }

    }

}