<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="Modelo.Socio"%>

<%@include file="includes/header.jsp"%>

<div class="d-flex justify-content-between align-items-center mb-1">

    <div>

        <h2 class="page-title">

            <i class="bi bi-people-fill text-primary me-2"></i>

            Gestión de Socios

        </h2>

        <p class="page-subtitle">

            Administra los socios registrados en FitCIMM.

        </p>

    </div>

    <a href="formSocio.jsp"
       class="btn btn-primary">

        <i class="bi bi-person-plus-fill me-1"></i>

        Nuevo Socio

    </a>

</div>


<%
    String error = (String) request.getAttribute("error");

    if(error != null){
%>

<div class="alert alert-danger alert-dismissible fade show">

    <i class="bi bi-exclamation-triangle-fill me-2"></i>

    <%=error%>

    <button type="button"
            class="btn-close"
            data-bs-dismiss="alert">
    </button>

</div>

<%
    }
%>


<div class="table-container">

    <div class="d-flex justify-content-between mb-3">

        <h5 class="mb-0">

            <i class="bi bi-list-ul me-2"></i>

            Socios registrados

        </h5>

        <span class="badge text-bg-primary">

            <%
                List<Socio> lista =
                        (List<Socio>) request.getAttribute("listaSocios");

                int total = lista == null ? 0 : lista.size();
            %>

            <%=total%> socios

        </span>

    </div>


    <div class="table-responsive">

        <table class="table table-hover">

            <thead class="table-dark">

            <tr>

                <th>Documento</th>
                <th>Nombre completo</th>
                <th>Teléfono</th>
                <th>Correo</th>
                <th>Fecha nacimiento</th>
                <th>Estado</th>
                <th class="text-center">Acciones</th>

            </tr>

            </thead>

            <tbody>

            <%
                if(lista != null && !lista.isEmpty()){

                    for(Socio s : lista){
            %>

            <tr>

                <td>

                    <strong>
                        <%=s.getDocumento()%>
                    </strong>

                </td>

                <td>

                    <%=s.getNombres()%>
                    <%=s.getApellidos()%>

                </td>

                <td>
                    <%=s.getTelefono()%>
                </td>

                <td>
                    <%=s.getCorreo()%>
                </td>

                <td>
                    <%=s.getFechaNacimiento()%>
                </td>

                <td>

                    <% if(s.isActivo()){ %>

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

                    <a href="socios?accion=editar&id=<%=s.getIdSocio()%>"
                       class="btn btn-warning btn-action me-1"
                       title="Editar">

                        <i class="bi bi-pencil-fill"></i>

                    </a>

                    <% if(s.isActivo()){ %>

                    <a href="socios?accion=inactivar&id=<%=s.getIdSocio()%>"
                       class="btn btn-danger btn-action"
                       title="Inactivar"
                       onclick="return confirm('¿Está seguro de inactivar este socio?');">

                        <i class="bi bi-person-dash-fill"></i>

                    </a>

                    <% } %>

                </td>

            </tr>

            <%
                }

            } else {
            %>

            <tr>

                <td colspan="7"
                    class="text-center py-5">

                    <i class="bi bi-people display-4 text-muted"></i>

                    <p class="mt-3 mb-0 text-muted">

                        No hay socios registrados.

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