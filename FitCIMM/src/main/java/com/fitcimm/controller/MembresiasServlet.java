package com.fitcimm.controller;

import com.fitcimm.model.Membresia;
import com.fitcimm.model.Plan;
import com.fitcimm.model.Socio;
import com.fitcimm.service.GimnasioService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/MembresiasServlet")
public class MembresiasServlet extends HttpServlet {
    private GimnasioService service = new GimnasioService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "detail":
                    int idSocio = Integer.parseInt(request.getParameter("idSocio"));
                    Socio socio = service.buscarSocioPorId(idSocio);
                    List<Membresia> membresias = service.listarMembresiasSocio(idSocio);
                    List<Plan> planes = service.listarPlanes(); // Para poder venderle
                    
                    request.setAttribute("socio", socio);
                    request.setAttribute("membresias", membresias);
                    request.setAttribute("planes", planes);
                    request.getRequestDispatcher("/views/membresias-detalle.jsp").forward(request, response);
                    break;
                default:
                    // Listar todos los socios para elegir a quién vender o ver
                    List<Socio> socios = service.listarSocios();
                    for (Socio s : socios) {
                        Membresia m = service.obtenerMembresiaActual(s.getIdSocio());
                        // Pasamos el estado de forma temporal al objeto socio o en un map.
                        // Para simplificar, la vista lo obtendrá de un Map si usáramos uno. 
                        // En este caso, sólo listamos los socios para seleccionar.
                    }
                    request.setAttribute("socios", socios);
                    String msg = request.getParameter("mensaje");
                    if (msg != null) request.setAttribute("mensaje", msg);
                    String err = request.getParameter("error");
                    if (err != null) request.setAttribute("error", err);
                    
                    request.getRequestDispatcher("/views/membresias.jsp").forward(request, response);
                    break;
            }
        } catch (Exception e) {
            response.sendRedirect("MembresiasServlet?error=" + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int idSocio = Integer.parseInt(request.getParameter("idSocio"));
            int idPlan = Integer.parseInt(request.getParameter("idPlan"));
            
            service.venderMembresia(idSocio, idPlan);
            response.sendRedirect("MembresiasServlet?action=detail&idSocio=" + idSocio + "&mensaje=Membresia+vendida+exitosamente");
        } catch (Exception e) {
            String referer = request.getHeader("referer");
            if(referer != null && referer.contains("action=detail")) {
                int idSocio = Integer.parseInt(request.getParameter("idSocio"));
                response.sendRedirect("MembresiasServlet?action=detail&idSocio=" + idSocio + "&error=" + e.getMessage());
            } else {
                response.sendRedirect("MembresiasServlet?error=" + e.getMessage());
            }
        }
    }
}
