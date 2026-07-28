<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="Modelo.Plan"%>

<%@include file="includes/header.jsp"%>

<%
    List<Plan> lista =
            (List<Plan>) request.getAttribute("listaPlanes");

    int total = lista == null ? 0 : lista.size();
%>

<div class="d-flex justify-content-between align-items-center mb-1">

    <div>

        <h2 class="page-title">

            <i class="bi bi-card-list text-success me-2"></i>

            Gestión de Planes

        </h2>

        <p class="page-subtitle">

            Administra los planes y tarifas disponibles en FitCIMM.

        </p>

    </div>

    <a href="formPlan.jsp"
       class="btn btn-success">

        <i class="bi bi-plus-circle-fill me-1"></i>

        Nuevo Plan

    </a>

</div>


<div class="table-container">

    <div class="d-flex justify-content-between align-items-center mb-3">

        <h5 class="mb-0">

            <i class="bi bi-list-ul me-2"></i>

            Planes registrados

        </h5>

        <span class="badge text-bg-success">

            <%=total%> planes

        </span>

    </div>


    <div class="table-responsive">

        <table class="table table-hover">

            <thead class="table-dark">

            <tr>

                <th>Nombre</th>

                <th>Duración</th>

                <th>Valor</th>

                <th>Estado</th>

                <th class="text-center">Acciones</th>

            </tr>

            </thead>


            <tbody>

            <%
                if(lista != null && !lista.isEmpty()) {

                    for(Plan p : lista) {
            %>

            <tr>

                <td>

                    <strong>
                        <%=p.getNombre()%>
                    </strong>

                </td>

                <td>

                    <span class="badge bg-info text-dark">

                        <i class="bi bi-calendar3 me-1"></i>

                        <%=p.getDuracionDias()%> días

                    </span>

                </td>

                <td>

                    <strong>

                        $<%=p.getValor()%>

                    </strong>

                </td>

                <td>

                    <% if(p.isActivo()) { %>

                    <span class="badge bg-success badge-estado">

                            <i class="bi bi-check-circle me-1"></i>

                            Activo

                        </span>

                    <% } else { %>

                    <span class="badge bg-secondary badge-estado">

                            <i class="bi bi-x-circle me-1"></i>

                            Inactivo

                        </span>

                    <% } %>

                </td>

                <td class="text-center">

                    <a href="planes?accion=editar&id=<%=p.getIdPlan()%>"
                       class="btn btn-warning btn-action me-1"
                       title="Editar">

                        <i class="bi bi-pencil-fill"></i>

                    </a>

                    <% if(p.isActivo()) { %>

                    <a href="planes?accion=inactivar&id=<%=p.getIdPlan()%>"
                       class="btn btn-danger btn-action"
                       title="Inactivar"
                       onclick="return confirm('¿Está seguro de inactivar este plan?');">

                        <i class="bi bi-toggle-off"></i>

                    </a>

                    <% } %>

                </td>

            </tr>

            <%
                }

            } else {
            %>

            <tr>

                <td colspan="5"
                    class="text-center py-5">

                    <i class="bi bi-card-list display-4 text-muted"></i>

                    <p class="mt-3 mb-0 text-muted">

                        No hay planes registrados.

                    </p>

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