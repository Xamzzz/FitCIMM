<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="Modelo.Socio"%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title>Nuevo Ingreso</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

</head>

<body class="bg-light">

<%
    List<Socio> lista =
            (List<Socio>) request.getAttribute("listaSocios");

    String error =
            (String) request.getAttribute("error");
%>

<div class="container py-5">

    <div class="row justify-content-center">

        <div class="col-lg-7">

            <div class="card shadow border-0">

                <div class="card-header bg-success text-white">

                    <h3 class="mb-0">

                        <i class="bi bi-door-open-fill me-2"></i>

                        Registrar Ingreso

                    </h3>

                </div>

                <div class="card-body">

                    <% if(error != null){ %>

                    <div class="alert alert-danger">

                        <i class="bi bi-exclamation-triangle-fill me-2"></i>

                        <%=error%>

                    </div>

                    <% } %>

                    <form action="ingresos" method="post">

                        <div class="mb-4">

                            <label class="form-label fw-bold">

                                <i class="bi bi-person-fill"></i>

                                Seleccione el Socio

                            </label>

                            <select
                                    name="idSocio"
                                    class="form-select"
                                    required>

                                <option value="">

                                    -- Seleccione un socio --

                                </option>

                                <%

                                    if(lista != null){

                                        for(Socio s : lista){

                                %>

                                <option value="<%=s.getIdSocio()%>">

                                    <%=s.getDocumento()%> -

                                    <%=s.getNombres()%>

                                    <%=s.getApellidos()%>

                                </option>

                                <%

                                        }

                                    }

                                %>

                            </select>

                        </div>

                        <div class="alert alert-info">

                            <i class="bi bi-info-circle-fill me-2"></i>

                            La fecha y la hora del ingreso se registrarán automáticamente con la fecha y hora actuales del sistema.

                        </div>

                        <div class="d-flex justify-content-between">

                            <a href="ingresos?accion=listar"
                               class="btn btn-secondary">

                                <i class="bi bi-arrow-left-circle"></i>

                                Volver

                            </a>

                            <button
                                    type="submit"
                                    class="btn btn-success"
                                    onclick="return confirmarIngreso();">

                                <i class="bi bi-check-circle-fill"></i>

                                Registrar Ingreso

                            </button>

                        </div>

                    </form>

                </div>

            </div>

        </div>

    </div>

</div>

<script>

    function confirmarIngreso(){

        return confirm(
            "¿Desea registrar el ingreso del socio seleccionado?"
        );

    }

</script>

</body>

</html>