<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Modelo.Plan"%>

<%
    Plan plan = (Plan) request.getAttribute("plan");

    boolean editar = plan != null;

    String error = (String) request.getAttribute("error");
%>

<%@include file="includes/header.jsp"%>

<div class="form-card">

    <div class="card">

        <div class="card-header">

            <h4 class="mb-0">

                <i class="bi <%=editar ? "bi-pencil-square" : "bi-plus-circle-fill"%> me-2"></i>

                <%=editar ? "Editar Plan" : "Registrar Nuevo Plan"%>

            </h4>

        </div>


        <div class="card-body p-4">

            <% if(error != null) { %>

            <div class="alert alert-danger alert-dismissible fade show">

                <i class="bi bi-exclamation-triangle-fill me-2"></i>

                <%=error%>

                <button type="button"
                        class="btn-close"
                        data-bs-dismiss="alert">
                </button>

            </div>

            <% } %>


            <form action="planes" method="post">

                <input type="hidden"
                       name="accion"
                       value="<%=editar ? "actualizar" : "guardar"%>">


                <% if(editar) { %>

                <input type="hidden"
                       name="id"
                       value="<%=plan.getIdPlan()%>">

                <% } %>


                <div class="row g-4">


                    <div class="col-12">

                        <label class="form-label">

                            <i class="bi bi-card-heading me-1"></i>

                            Nombre del plan

                        </label>

                        <input type="text"
                               class="form-control"
                               name="nombre"
                               placeholder="Ej: Plan Mensual"
                               required
                               value="<%=editar ? plan.getNombre() : ""%>">

                    </div>


                    <div class="col-md-6">

                        <label class="form-label">

                            <i class="bi bi-calendar3 me-1"></i>

                            Duración

                        </label>

                        <div class="input-group">

                            <input type="number"
                                   class="form-control"
                                   name="duracionDias"
                                   min="1"
                                   required
                                   value="<%=editar ? plan.getDuracionDias() : ""%>">

                            <span class="input-group-text">

                                días

                            </span>

                        </div>

                    </div>


                    <div class="col-md-6">

                        <label class="form-label">

                            <i class="bi bi-currency-dollar me-1"></i>

                            Valor

                        </label>

                        <div class="input-group">

                            <span class="input-group-text">

                                $

                            </span>

                            <input type="number"
                                   class="form-control"
                                   name="valor"
                                   min="0"
                                   step="0.01"
                                   required
                                   value="<%=editar ? plan.getValor() : ""%>">

                        </div>

                    </div>

                </div>


                <hr class="my-4">


                <div class="d-flex justify-content-end gap-2">

                    <a href="planes?accion=listar"
                       class="btn btn-secondary">

                        <i class="bi bi-arrow-left me-1"></i>

                        Cancelar

                    </a>

                    <button type="submit"
                            class="btn btn-success">

                        <i class="bi bi-save-fill me-1"></i>

                        <%=editar ? "Actualizar Plan" : "Guardar Plan"%>

                    </button>

                </div>

            </form>

        </div>

    </div>

</div>

<%@include file="includes/footer.jsp"%>