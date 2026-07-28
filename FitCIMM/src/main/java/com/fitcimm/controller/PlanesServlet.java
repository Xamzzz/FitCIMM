package com.fitcimm.controller;

import com.fitcimm.model.Plan;
import com.fitcimm.service.GimnasioService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/PlanesServlet")
public class PlanesServlet extends HttpServlet {
    private GimnasioService service = new GimnasioService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "new":
                    request.getRequestDispatcher("/views/plan-form.jsp").forward(request, response);
                    break;
                case "edit":
                    int idEdit = Integer.parseInt(request.getParameter("id"));
                    Plan pEdit = service.buscarPlanPorId(idEdit);
                    request.setAttribute("plan", pEdit);
                    request.getRequestDispatcher("/views/plan-form.jsp").forward(request, response);
                    break;
                case "inactivate":
                    int idInac = Integer.parseInt(request.getParameter("id"));
                    service.inactivarPlan(idInac);
                    response.sendRedirect("PlanesServlet?mensaje=Plan+inactivado+correctamente");
                    break;
                default:
                    List<Plan> planes = service.listarPlanes();
                    request.setAttribute("planes", planes);
                    String msg = request.getParameter("mensaje");
                    if (msg != null) request.setAttribute("mensaje", msg);
                    String err = request.getParameter("error");
                    if (err != null) request.setAttribute("error", err);
                    
                    request.getRequestDispatcher("/views/planes.jsp").forward(request, response);
                    break;
            }
        } catch (Exception e) {
            response.sendRedirect("PlanesServlet?error=" + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        try {
            int id = request.getParameter("idPlan") != null && !request.getParameter("idPlan").isEmpty() 
                     ? Integer.parseInt(request.getParameter("idPlan")) : 0;
            String nombre = request.getParameter("nombre");
            int duracion = Integer.parseInt(request.getParameter("duracionDias"));
            BigDecimal valor = new BigDecimal(request.getParameter("valor"));
            
            Plan plan = new Plan();
            plan.setIdPlan(id);
            plan.setNombre(nombre);
            plan.setDuracionDias(duracion);
            plan.setValor(valor);
            
            if (id == 0) {
                service.registrarPlan(plan);
                response.sendRedirect("PlanesServlet?mensaje=Plan+creado+con+exito");
            } else {
                plan.setActivo(true);
                service.actualizarPlan(plan);
                response.sendRedirect("PlanesServlet?mensaje=Plan+actualizado+con+exito");
            }
        } catch (Exception e) {
            response.sendRedirect("PlanesServlet?error=" + e.getMessage());
        }
    }
}
