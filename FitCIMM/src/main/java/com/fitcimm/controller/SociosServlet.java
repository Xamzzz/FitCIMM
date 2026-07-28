package com.fitcimm.controller;

import com.fitcimm.model.Socio;
import com.fitcimm.model.Membresia;
import com.fitcimm.service.GimnasioService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.time.Period;
import java.util.List;

@WebServlet("/SociosServlet")
public class SociosServlet extends HttpServlet {
    private GimnasioService service = new GimnasioService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "new":
                    request.getRequestDispatcher("/views/socio-form.jsp").forward(request, response);
                    break;
                case "edit":
                    int idEdit = Integer.parseInt(request.getParameter("id"));
                    Socio sEdit = service.buscarSocioPorId(idEdit);
                    request.setAttribute("socio", sEdit);
                    request.getRequestDispatcher("/views/socio-form.jsp").forward(request, response);
                    break;
                case "inactivate":
                    int idInac = Integer.parseInt(request.getParameter("id"));
                    service.inactivarSocio(idInac);
                    response.sendRedirect("SociosServlet?mensaje=Socio+inactivado+correctamente");
                    break;
                case "detail":
                    int idDetalle = Integer.parseInt(request.getParameter("id"));
                    Socio socioDetalle = service.buscarSocioPorId(idDetalle);
                    if (socioDetalle == null) {
                        response.sendRedirect("SociosServlet?error=Socio+no+encontrado");
                        break;
                    }
                    // Calcular edad del socio
                    int edad = Period.between(socioDetalle.getFechaNacimiento(), LocalDate.now()).getYears();
                    request.setAttribute("edad", edad);

                    // Historial de membresias con estado calculado
                    List<Membresia> membresias = service.listarMembresiasSocio(idDetalle);
                    request.setAttribute("socio", socioDetalle);
                    request.setAttribute("membresias", membresias);

                    // Membresia mas reciente para mostrar estado actual
                    Membresia membresiaActual = service.obtenerMembresiaActual(idDetalle);
                    request.setAttribute("membresiaActual", membresiaActual);

                    String msgD = request.getParameter("mensaje");
                    if (msgD != null) request.setAttribute("mensaje", msgD);
                    String errD = request.getParameter("error");
                    if (errD != null) request.setAttribute("error", errD);

                    request.getRequestDispatcher("/views/socio-detalle.jsp").forward(request, response);
                    break;
                default:
                    List<Socio> socios = service.listarSocios();
                    request.setAttribute("socios", socios);
                    String msg = request.getParameter("mensaje");
                    if (msg != null) request.setAttribute("mensaje", msg);
                    String err = request.getParameter("error");
                    if (err != null) request.setAttribute("error", err);
                    
                    request.getRequestDispatcher("/views/socios.jsp").forward(request, response);
                    break;
            }
        } catch (Exception e) {
            response.sendRedirect("SociosServlet?error=" + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        try {
            int id = request.getParameter("idSocio") != null && !request.getParameter("idSocio").isEmpty() 
                     ? Integer.parseInt(request.getParameter("idSocio")) : 0;
            String documento = request.getParameter("documento");
            String nombres = request.getParameter("nombres");
            String apellidos = request.getParameter("apellidos");
            String telefono = request.getParameter("telefono");
            String correo = request.getParameter("correo");
            LocalDate fechaNacimiento = LocalDate.parse(request.getParameter("fechaNacimiento"));
            
            Socio socio = new Socio();
            socio.setIdSocio(id);
            socio.setDocumento(documento);
            socio.setNombres(nombres);
            socio.setApellidos(apellidos);
            socio.setTelefono(telefono);
            socio.setCorreo(correo);
            socio.setFechaNacimiento(fechaNacimiento);
            
            if (id == 0) {
                service.registrarSocio(socio);
                response.sendRedirect("SociosServlet?mensaje=Socio+registrado+con+exito");
            } else {
                socio.setActivo(true);
                service.actualizarSocio(socio);
                response.sendRedirect("SociosServlet?action=detail&id=" + id + "&mensaje=Socio+actualizado+con+exito");
            }
        } catch (Exception e) {
            response.sendRedirect("SociosServlet?error=" + e.getMessage());
        }
    }
}
