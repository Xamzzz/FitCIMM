<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Modelo.Socio"%>

<%
    Socio socio = (Socio) request.getAttribute("socio");

    boolean editar = socio != null;

    String error = (String) request.getAttribute("error");
%>

<%@include file="includes/header.jsp"%>

<div class="form-card">

    <div class="card">

        <div class="card-header">

            <h4 class="mb-0">

                <i class="bi <%=editar ? "bi-pencil-square" : "bi-person-plus-fill"%> me-2"></i>

                <%=editar ? "Editar Socio" : "Registrar Nuevo Socio"%>

            </h4>

        </div>


        <div class="card-body p-4">

            <% if(error != null){ %>

            <div class="alert alert-danger">

                <i class="bi bi-exclamation-triangle-fill me-2"></i>

                <%=error%>

            </div>

            <% } %>


            <form action="socios" method="post">

                <input type="hidden"
                       name="accion"
                       value="<%=editar ? "actualizar" : "guardar"%>">


                <% if(editar){ %>

                <input type="hidden"
                       name="id"
                       value="<%=socio.getIdSocio()%>">

                <% } %>


                <div class="row g-3">

                    <div class="col-md-6">

                        <label class="form-label">

                            Documento

                        </label>

                        <input type="text"
                               class="form-control"
                               name="documento"
                               required
                               value="<%=editar ? socio.getDocumento() : ""%>">

                    </div>


                    <div class="col-md-6">

                        <label class="form-label">

                            Nombres

                        </label>

                        <input type="text"
                               class="form-control"
                               name="nombres"
                               required
                               value="<%=editar ? socio.getNombres() : ""%>">

                    </div>


                    <div class="col-md-6">

                        <label class="form-label">

                            Apellidos

                        </label>

                        <input type="text"
                               class="form-control"
                               name="apellidos"
                               required
                               value="<%=editar ? socio.getApellidos() : ""%>">

                    </div>


                    <div class="col-md-6">

                        <label class="form-label">

                            Teléfono

                        </label>

                        <input type="text"
                               class="form-control"
                               name="telefono"
                               required
                               value="<%=editar ? socio.getTelefono() : ""%>">

                    </div>


                    <div class="col-md-6">

                        <label class="form-label">

                            Correo electrónico

                        </label>

                        <input type="email"
                               class="form-control"
                               name="correo"
                               required
                               value="<%=editar ? socio.getCorreo() : ""%>">

                    </div>


                    <div class="col-md-6">

                        <label class="form-label">

                            Fecha de nacimiento

                        </label>

                        <input type="date"
                               class="form-control"
                               name="fechaNacimiento"
                               required
                               value="<%=editar ? socio.getFechaNacimiento() : ""%>">

                    </div>

                </div>


                <hr class="my-4">


                <div class="d-flex justify-content-end gap-2">

                    <a href="socios?accion=listar"
                       class="btn btn-secondary">

                        <i class="bi bi-arrow-left me-1"></i>

                        Cancelar

                    </a>

                    <button type="submit"
                            class="btn btn-primary">

                        <i class="bi bi-save-fill me-1"></i>

                        <%=editar ? "Actualizar Socio" : "Guardar Socio"%>

                    </button>

                </div>

            </form>

        </div>

    </div>

</div>

<%@include file="includes/footer.jsp"%>