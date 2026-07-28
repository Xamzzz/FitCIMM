<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title>Reportes - FitCIMM</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

</head>

<body class="bg-light">

<%
    List<Object[]> datos =
            (List<Object[]>) request.getAttribute("datos");

    String tipo =
            (String) request.getAttribute("tipo");

    int total = datos == null ? 0 : datos.size();

    String titulo = "Centro de Reportes";
    String color = "primary";
    String icono = "bi-bar-chart-fill";

    if ("membresias".equals(tipo)) {
        titulo = "Reporte de Membresías Vigentes";
        color = "warning";
        icono = "bi-award-fill";
    }

    if ("ingresos".equals(tipo)) {
        titulo = "Reporte de Ingresos del Día";
        color = "success";
        icono = "bi-door-open-fill";
    }

    if ("socios".equals(tipo)) {
        titulo = "Socios sin Membresía";
        color = "danger";
        icono = "bi-people-fill";
    }

    if ("planes".equals(tipo)) {
        titulo = "Planes Más Vendidos";
        color = "info";
        icono = "bi-card-list";
    }
%>

<div class="container py-4">

    <div class="card shadow">

        <div class="card-header bg-dark text-white">

            <h3 class="mb-0">

                <i class="bi <%=icono%> me-2"></i>

                <%=titulo%>

            </h3>

        </div>

        <div class="card-body">

            <div class="row mb-4">

                <div class="col-md-3">

                    <div class="card border-0 bg-<%=color%> text-white">

                        <div class="card-body text-center">

                            <h6>Total de registros</h6>

                            <h2><%=total%></h2>

                        </div>

                    </div>

                </div>

            </div>

            <div class="mb-4">

                <a href="reportes?tipo=membresias"
                   class="btn btn-warning">

                    <i class="bi bi-award-fill"></i>

                    Membresías

                </a>

                <a href="reportes?tipo=ingresos"
                   class="btn btn-success">

                    <i class="bi bi-door-open-fill"></i>

                    Ingresos

                </a>

                <a href="reportes?tipo=socios"
                   class="btn btn-danger">

                    <i class="bi bi-people-fill"></i>

                    Socios sin Membresía

                </a>

                <a href="reportes?tipo=planes"
                   class="btn btn-info">

                    <i class="bi bi-card-list"></i>

                    Planes más Vendidos

                </a>

            </div>

            <% if(datos != null && !datos.isEmpty()){ %>

            <div class="table-responsive">

                <table class="table table-striped table-hover table-bordered">

                    <thead class="table-dark">

                    <tr>

                        <% if("membresias".equals(tipo)){ %>

                        <th>Documento</th>
                        <th>Nombres</th>
                        <th>Apellidos</th>
                        <th>Plan</th>
                        <th>Inicio</th>
                        <th>Fin</th>
                        <th>Valor</th>

                        <% }else if("ingresos".equals(tipo)){ %>

                        <th>Documento</th>
                        <th>Nombres</th>
                        <th>Apellidos</th>
                        <th>Fecha</th>
                        <th>Hora</th>

                        <% }else if("socios".equals(tipo)){ %>

                        <th>Documento</th>
                        <th>Nombres</th>
                        <th>Apellidos</th>

                        <% }else if("planes".equals(tipo)){ %>

                        <th>Plan</th>
                        <th>Total Ventas</th>
                        <th>Total Recaudado</th>

                        <% } %>

                    </tr>

                    </thead>

                    <tbody>

                    <% for(Object[] fila : datos){ %>

                    <tr>

                        <% for(Object valor : fila){ %>

                        <td>

                            <%=valor%>

                        </td>

                        <% } %>

                    </tr>

                    <% } %>

                    </tbody>

                </table>

            </div>

            <% }else{ %>

            <div class="alert alert-warning text-center">

                <h5>

                    <i class="bi bi-exclamation-circle"></i>

                    No existen registros para este reporte.

                </h5>

            </div>

            <% } %>

            <hr>

            <div class="d-flex justify-content-between">

                <a href="index.jsp"
                   class="btn btn-secondary">

                    <i class="bi bi-house-fill"></i>

                    Inicio

                </a>

                <button class="btn btn-primary"
                        onclick="window.print()">

                    <i class="bi bi-printer-fill"></i>

                    Imprimir

                </button>

            </div>

        </div>

    </div>

</div>

</body>

</html>