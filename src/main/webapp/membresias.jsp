<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="Modelo.Membresia"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Gestión de Membresías</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow">

        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">

            <h3 class="mb-0">

                <i class="bi bi-credit-card-2-front-fill"></i>

                Gestión de Membresías

            </h3>

            <a href="membresias?accion=nuevo"
               class="btn btn-light">

                <i class="bi bi-plus-circle-fill"></i>

                Nueva Membresía

            </a>

        </div>

        <div class="card-body">

            <table class="table table-hover table-striped align-middle">

                <thead class="table-dark">

                <tr>

                    <th>ID</th>

                    <th>Socio</th>

                    <th>Plan</th>

                    <th>Inicio</th>

                    <th>Fin</th>

                    <th>Valor</th>

                    <th>Estado</th>

                    <th>Acciones</th>

                </tr>

                </thead>

                <tbody>

                <%

                    List<Membresia> lista =
                            (List<Membresia>)request.getAttribute("listaMembresias");

                    if(lista!=null){

                        for(Membresia m:lista){

                %>

                <tr>

                    <td>

                        <%=m.getIdMembresia()%>

                    </td>

                    <td>

                        <strong>

                            <%=m.getSocio().getNombres()%>

                            <%=m.getSocio().getApellidos()%>

                        </strong>

                    </td>

                    <td>

                        <%=m.getPlan().getNombre()%>

                    </td>

                    <td>

                        <%=m.getFechaInicio()%>

                    </td>

                    <td>

                        <%=m.getFechaFin()%>

                    </td>

                    <td>

                        $ <%=m.getValorPagado()%>

                    </td>

                    <td>

                        <%

                            if(m.getDiasRestantes() < 0){

                        %>

                        <span class="badge bg-danger">

                            Vencida

                        </span>

                        <%

                        }else if(m.getDiasRestantes() <= 5){

                        %>

                        <span class="badge bg-warning text-dark">

                            Vence en <%=m.getDiasRestantes()%> día(s)

                        </span>

                        <%

                        }else{

                        %>

                        <span class="badge bg-success">

                            Vigente

                        </span>

                        <%

                            }

                        %>

                    </td>

                    <td>

                        <a href="membresias?accion=editar&id=<%=m.getIdMembresia()%>"
                           class="btn btn-warning btn-sm">

                            <i class="bi bi-pencil-square"></i>

                        </a>

                        <a href="membresias?accion=eliminar&id=<%=m.getIdMembresia()%>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('¿Eliminar esta membresía?')">

                            <i class="bi bi-trash-fill"></i>

                        </a>

                    </td>

                </tr>

                <%

                        }

                    }

                %>

                </tbody>

            </table>

        </div>

        <div class="card-footer text-end">

            <a href="index.jsp"
               class="btn btn-secondary">

                <i class="bi bi-house-fill"></i>

                Inicio

            </a>

        </div>

    </div>

</div>

</body>

</html>