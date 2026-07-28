package com.fitcimm.controller;

import com.fitcimm.model.Ingreso;
import com.fitcimm.dao.IngresoDAO;
import com.fitcimm.model.Socio;
import com.fitcimm.service.GimnasioService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;

@WebServlet("/IngresosServlet")
public class IngresosServlet extends HttpServlet {
    private GimnasioService service = new GimnasioService();
    private IngresoDAO ingresoDAO = new IngresoDAO(); // Para listados directos

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "view";

        try {
            if ("view".equals(action)) {
                String fechaParam = request.getParameter("fecha");
                LocalDate fecha = (fechaParam != null && !fechaParam.isEmpty()) ? LocalDate.parse(fechaParam) : LocalDate.now();
                
                List<Ingreso> ingresos = ingresoDAO.findByFecha(fecha);
                for (Ingreso i : ingresos) {
                    i.setSocio(service.buscarSocioPorId(i.getIdSocio()));
                }
                
                request.setAttribute("ingresos", ingresos);
                request.setAttribute("fechaFiltro", fecha);
                
                String msg = request.getParameter("mensaje");
                if (msg != null) request.setAttribute("mensaje", msg);
                String err = request.getParameter("error");
                if (err != null) request.setAttribute("error", err);
                
                request.getRequestDispatcher("/views/ingresos.jsp").forward(request, response);
            }
        } catch (Exception e) {
            response.sendRedirect("IngresosServlet?error=" + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String documento = request.getParameter("documento");
        try {
            service.registrarIngreso(documento);
            
            // RF-13: Mostrar nombre y días restantes.
            Socio socio = service.buscarSocioPorDocumento(documento);
            var membresia = service.obtenerMembresiaActual(socio.getIdSocio());
            long diasRestantes = ChronoUnit.DAYS.between(LocalDate.now(), membresia.getFechaFin());
            
            String msg = "Acceso concedido a " + socio.getNombres() + " " + socio.getApellidos() + ". Le restan " + diasRestantes + " días de membresía.";
            response.sendRedirect("IngresosServlet?mensaje=" + java.net.URLEncoder.encode(msg, "UTF-8"));
            
        } catch (Exception e) {
            response.sendRedirect("IngresosServlet?error=" + java.net.URLEncoder.encode(e.getMessage(), "UTF-8"));
        }
    }
}
