<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="Modelo.Ingreso"%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title>Registro de Ingresos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

</head>

<body class="bg-light">

<%
    List<Ingreso> lista =
            (List<Ingreso>) request.getAttribute("listaIngresos");

    int total = (lista == null) ? 0 : lista.size();
%>

<div class="container py-4">

    <div class="d-flex justify-content-between align-items-center mb-4">

        <div>

            <h2>

                <i class="bi bi-door-open-fill text-success"></i>

                Registro de Ingresos

            </h2>

            <p class="text-muted">

                Control diario de acceso al gimnasio.

            </p>

        </div>

        <a href="ingresos?accion=nuevo"
           class="btn btn-success">

            <i class="bi bi-plus-circle-fill"></i>

            Nuevo Ingreso

        </a>

    </div>



    <div class="row mb-4">

        <div class="col-md-3">

            <div class="card shadow border-0 bg-success text-white">

                <div class="card-body text-center">

                    <i class="bi bi-person-check-fill fs-1"></i>

                    <h6 class="mt-2">

                        Ingresos registrados

                    </h6>

                    <h2>

                        <%=total%>

                    </h2>

                </div>

            </div>

        </div>

    </div>



    <div class="card shadow">

        <div class="card-header bg-dark text-white">

            <i class="bi bi-table"></i>

            Historial de Ingresos

        </div>

        <div class="card-body">

            <% if(lista != null && !lista.isEmpty()){ %>

            <div class="table-responsive">

                <table class="table table-hover table-striped align-middle">

                    <thead class="table-success">

                    <tr>

                        <th>#</th>

                        <th>Socio</th>

                        <th>Fecha</th>

                        <th>Hora</th>

                    </tr>

                    </thead>

                    <tbody>

                    <% for(Ingreso ingreso : lista){ %>

                    <tr>

                        <td>

                            <%= ingreso.getIdIngreso() %>

                        </td>

                        <td>

                            <strong>

                                <%= ingreso.getSocio().getNombres() %>
                                <%= ingreso.getSocio().getApellidos() %>

                            </strong>

                        </td>

                        <td>

                            <span class="badge bg-primary">

                                <%= ingreso.getFechaIngreso() %>

                            </span>

                        </td>

                        <td>

                            <span class="badge bg-success">

                                <%= ingreso.getHoraIngreso() %>

                            </span>

                        </td>

                    </tr>

                    <% } %>

                    </tbody>

                </table>

            </div>

            <% }else{ %>

            <div class="alert alert-warning text-center">

                <i class="bi bi-exclamation-circle-fill"></i>

                No existen ingresos registrados.

            </div>

            <% } %>

        </div>

    </div>

    <div class="mt-4 d-flex justify-content-between">

        <a href="index.jsp"
           class="btn btn-secondary">

            <i class="bi bi-house-fill"></i>

            Inicio

        </a>

        <button onclick="window.print()"
                class="btn btn-outline-success">

            <i class="bi bi-printer-fill"></i>

            Imprimir

        </button>

    </div>

</div>

</body>

</html>