<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.util.List"%>
<%@page import="Modelo.Membresia"%>

<%@include file="includes/header.jsp"%>

<%
    List<Membresia> lista =
            (List<Membresia>) request.getAttribute("listaMembresias");

    int total = lista == null ? 0 : lista.size();
%>


<div class="d-flex justify-content-between align-items-center mb-1">

    <div>

        <h2 class="page-title">

            <i class="bi bi-award-fill text-warning me-2"></i>

            Gestión de Membresías

        </h2>

        <p class="page-subtitle">

            Administra las membresías de los socios.

        </p>

    </div>


    <a href="membresias?accion=nuevo"
       class="btn btn-warning">

        <i class="bi bi-plus-circle-fill me-1"></i>

        Nueva Membresía

    </a>

</div>


<div class="table-container">


    <div class="d-flex justify-content-between align-items-center mb-3">

        <h5 class="mb-0">

            <i class="bi bi-list-check me-2"></i>

            Membresías registradas

        </h5>


        <span class="badge text-bg-warning">

            <%=total%> registros

        </span>

    </div>


    <div class="table-responsive">

        <table class="table table-hover">


            <thead class="table-dark">

            <tr>

                <th>Socio</th>

                <th>Plan</th>

                <th>Inicio</th>

                <th>Finalización</th>

                <th>Valor pagado</th>

                <th>Estado</th>

                <th class="text-center">Acciones</th>

            </tr>

            </thead>


            <tbody>


            <%
                if(lista != null && !lista.isEmpty()){

                    for(Membresia m : lista){
            %>


            <tr>


                <!-- SOCIO -->

                <td>

                    <div class="fw-semibold">

                        <i class="bi bi-person-circle text-primary me-1"></i>

                        <%=m.getSocio().getNombres()%>

                        <%=m.getSocio().getApellidos()%>

                    </div>

                    <small class="text-muted">

                        Socio #<%=m.getSocio().getIdSocio()%>

                    </small>

                </td>


                <!-- PLAN -->

                <td>

                    <span class="badge bg-primary">

                        <i class="bi bi-card-list me-1"></i>

                        <%=m.getPlan().getNombre()%>

                    </span>

                </td>


                <!-- FECHA INICIO -->

                <td>

                    <i class="bi bi-calendar-event me-1"></i>

                    <%=m.getFechaInicio()%>

                </td>


                <!-- FECHA FIN -->

                <td>

                    <i class="bi bi-calendar-check me-1"></i>

                    <%=m.getFechaFin()%>

                </td>


                <!-- VALOR -->

                <td>

                    <strong>

                        $<%=m.getValorPagado()%>

                    </strong>

                </td>


                <!-- ESTADO -->

                <td>

                    <%
                        boolean vigente =
                                m.getFechaFin() != null &&
                                        !m.getFechaFin().isBefore(
                                                java.time.LocalDate.now()
                                        );
                    %>


                    <% if(vigente){ %>

                    <span class="badge bg-success badge-estado">

                        <i class="bi bi-check-circle-fill me-1"></i>

                        Vigente

                    </span>

                    <% } else { %>

                    <span class="badge bg-danger badge-estado">

                        <i class="bi bi-x-circle-fill me-1"></i>

                        Vencida

                    </span>

                    <% } %>

                </td>


                <!-- ACCIONES -->

                <td class="text-center">


                    <a href="membresias?accion=editar&id=<%=m.getIdMembresia()%>"
                       class="btn btn-warning btn-action me-1"
                       title="Editar">

                        <i class="bi bi-pencil-fill"></i>

                    </a>


                    <a href="membresias?accion=eliminar&id=<%=m.getIdMembresia()%>"
                       class="btn btn-danger btn-action"
                       title="Eliminar"
                       onclick="return confirm('¿Está seguro de eliminar esta membresía?');">

                        <i class="bi bi-trash-fill"></i>

                    </a>


                </td>


            </tr>


            <%
                }

            } else {
            %>


            <tr>

                <td colspan="7"
                    class="text-center py-5">

                    <i class="bi bi-award display-4 text-muted"></i>

                    <p class="mt-3 mb-0 text-muted">

                        No hay membresías registradas.

                    </p>

                    <a href="membresias?accion=nuevo"
                       class="btn btn-warning mt-3">

                        <i class="bi bi-plus-circle me-1"></i>

                        Registrar primera membresía

                    </a>

                </td>

            </tr>


            <%
                }
            %>


            </tbody>

        </table>

    </div>

</div>


<%@include file="includes/footer.jsp"%>