package com.fitcimm.controller;

import com.fitcimm.dao.ReportesDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/ReportesServlet")
public class ReportesServlet extends HttpServlet {
    private ReportesDAO reportesDAO = new ReportesDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        request.setAttribute("sociosSinIngreso", reportesDAO.sociosSinIngreso());
        request.setAttribute("ingresosUltimaSemana", reportesDAO.ingresosUltimaSemana());
        
        request.getRequestDispatcher("/views/reportes.jsp").forward(request, response);
    }
}
