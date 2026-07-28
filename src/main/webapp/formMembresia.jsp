<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.util.List"%>
<%@page import="Modelo.Membresia"%>
<%@page import="Modelo.Socio"%>
<%@page import="Modelo.Plan"%>

<%
    Membresia membresia =
            (Membresia) request.getAttribute("membresia");

    boolean editar = membresia != null;

    String error =
            (String) request.getAttribute("error");

    List<Socio> listaSocios =
            (List<Socio>) request.getAttribute("listaSocios");

    List<Plan> listaPlanes =
            (List<Plan>) request.getAttribute("listaPlanes");
%>

<%@include file="includes/header.jsp"%>


<div class="form-card">

    <div class="card">

        <!-- ENCABEZADO -->

        <div class="card-header">

            <h4 class="mb-0">

                <i class="bi <%=editar
                    ? "bi-pencil-square"
                    : "bi-award-fill"%> me-2"></i>

                <%=editar
                        ? "Editar Membresía"
                        : "Registrar Nueva Membresía"%>

            </h4>

        </div>


        <div class="card-body p-4">


            <!-- ERROR -->

            <% if(error != null){ %>

            <div class="alert alert-danger alert-dismissible fade show">

                <i class="bi bi-exclamation-triangle-fill me-2"></i>

                <%=error%>

                <button type="button"
                        class="btn-close"
                        data-bs-dismiss="alert">
                </button>

            </div>

            <% } %>


            <!-- INFORMACIÓN -->

            <div class="alert alert-info">

                <i class="bi bi-info-circle-fill me-2"></i>

                Selecciona el socio y el plan.
                El sistema calculará automáticamente
                la fecha de finalización y el valor de la membresía.

            </div>


            <form action="membresias" method="post">


                <!-- ACCIÓN -->

                <input type="hidden"
                       name="accion"
                       value="<%=editar
                            ? "actualizar"
                            : "guardar"%>">


                <% if(editar){ %>

                <input type="hidden"
                       name="id"
                       value="<%=membresia.getIdMembresia()%>">

                <% } %>


                <div class="row g-4">


                    <!-- SOCIO -->

                    <div class="col-md-6">

                        <label class="form-label">

                            <i class="bi bi-person-fill me-1"></i>

                            Socio

                        </label>

                        <select name="idSocio"
                                class="form-select"
                                required>

                            <option value="">

                                Seleccione un socio

                            </option>


                            <%
                                if(listaSocios != null){

                                    for(Socio socio : listaSocios){

                                        boolean seleccionado = false;

                                        if(editar &&
                                                membresia.getSocio() != null &&
                                                membresia.getSocio().getIdSocio()
                                                        == socio.getIdSocio()){

                                            seleccionado = true;

                                        }
                            %>

                            <option value="<%=socio.getIdSocio()%>"
                                    <%=seleccionado
                                            ? "selected"
                                            : ""%>>

                                <%=socio.getDocumento()%>
                                -
                                <%=socio.getNombres()%>
                                <%=socio.getApellidos()%>

                            </option>

                            <%
                                    }
                                }
                            %>

                        </select>

                        <div class="form-text">

                            Selecciona el socio que adquirirá la membresía.

                        </div>

                    </div>


                    <!-- PLAN -->

                    <div class="col-md-6">

                        <label class="form-label">

                            <i class="bi bi-card-list me-1"></i>

                            Plan

                        </label>

                        <select name="idPlan"
                                class="form-select"
                                required>

                            <option value="">

                                Seleccione un plan

                            </option>


                            <%
                                if(listaPlanes != null){

                                    for(Plan plan : listaPlanes){

                                        if(!plan.isActivo()){
                                            continue;
                                        }

                                        boolean seleccionado = false;

                                        if(editar &&
                                                membresia.getPlan() != null &&
                                                membresia.getPlan().getIdPlan()
                                                        == plan.getIdPlan()){

                                            seleccionado = true;

                                        }
                            %>

                            <option value="<%=plan.getIdPlan()%>"
                                    <%=seleccionado
                                            ? "selected"
                                            : ""%>>

                                <%=plan.getNombre()%>
                                -
                                $<%=plan.getValor()%>
                                -
                                <%=plan.getDuracionDias()%> días

                            </option>

                            <%
                                    }
                                }
                            %>

                        </select>

                        <div class="form-text">

                            El valor y duración se toman automáticamente del plan.

                        </div>

                    </div>


                    <!-- FECHA INICIO -->

                    <div class="col-md-6">

                        <label class="form-label">

                            <i class="bi bi-calendar-event me-1"></i>

                            Fecha de inicio

                        </label>

                        <input type="date"
                               name="fechaInicio"
                               class="form-control"
                               required
                               value="<%=editar &&
                                       membresia.getFechaInicio() != null
                                       ? membresia.getFechaInicio()
                                       : ""%>">

                        <div class="form-text">

                            Fecha desde la cual comienza la membresía.

                        </div>

                    </div>


                    <!-- INFORMACIÓN AUTOMÁTICA -->

                    <div class="col-md-6">

                        <label class="form-label">

                            <i class="bi bi-calculator me-1"></i>

                            Información automática

                        </label>

                        <div class="alert alert-light border mb-0">

                            <div class="mb-2">

                                <i class="bi bi-calendar-check text-success me-2"></i>

                                <strong>Fecha final:</strong>

                                Se calculará según la duración del plan.

                            </div>

                            <div>

                                <i class="bi bi-currency-dollar text-success me-2"></i>

                                <strong>Valor:</strong>

                                Se tomará automáticamente del plan.

                            </div>

                        </div>

                    </div>


                </div>


                <hr class="my-4">


                <!-- BOTONES -->

                <div class="d-flex justify-content-end gap-2">

                    <a href="membresias?accion=listar"
                       class="btn btn-secondary">

                        <i class="bi bi-arrow-left me-1"></i>

                        Cancelar

                    </a>


                    <button type="submit"
                            class="btn btn-warning">

                        <i class="bi bi-save-fill me-1"></i>

                        <%=editar
                                ? "Actualizar Membresía"
                                : "Registrar Membresía"%>

                    </button>

                </div>


            </form>

        </div>

    </div>

</div>


<%@include file="includes/footer.jsp"%>