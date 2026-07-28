<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FitCIMM - Detalle del Socio</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f0f2f5; }

        .card-perfil {
            border: none;
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        }

        .avatar-circulo {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: linear-gradient(135deg, #0d6efd, #0dcaf0);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            color: white;
            font-weight: bold;
        }

        .badge-estado {
            font-size: 0.9rem;
            padding: 8px 16px;
            border-radius: 20px;
        }

        .info-label {
            font-size: 0.78rem;
            text-transform: uppercase;
            letter-spacing: 0.08em;
            color: #6c757d;
            font-weight: 600;
        }

        .info-valor {
            font-size: 1rem;
            font-weight: 500;
            color: #212529;
        }

        .membresia-card {
            border-left: 4px solid #dee2e6;
            border-radius: 8px;
            transition: box-shadow 0.2s;
        }

        .membresia-card:hover {
            box-shadow: 0 4px 12px rgba(0,0,0,0.10);
        }

        .membresia-card.vigente  { border-left-color: #198754; }
        .membresia-card.pv       { border-left-color: #ffc107; }
        .membresia-card.vencida  { border-left-color: #dc3545; }

        .section-title {
            font-size: 1rem;
            font-weight: 700;
            color: #495057;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            border-bottom: 2px solid #e9ecef;
            padding-bottom: 8px;
            margin-bottom: 16px;
        }
    </style>
</head>
<body>
<div class="container py-4">

    <!-- Barra de navegación -->
    <nav class="d-flex justify-content-between align-items-center mb-4">
        <a href="SociosServlet" class="btn btn-outline-secondary btn-sm">
            &#8592; Volver a Socios
        </a>
        <div>
            <a href="SociosServlet?action=edit&id=${socio.idSocio}" class="btn btn-warning btn-sm me-2">
                ✏️ Editar Socio
            </a>
            <a href="MembresiasServlet?action=detail&idSocio=${socio.idSocio}" class="btn btn-success btn-sm">
                🎫 Vender / Renovar Membresía
            </a>
        </div>
    </nav>

    <!-- Alertas -->
    <c:if test="${not empty mensaje}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${mensaje}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="row g-4">

        <!-- ============ COLUMNA IZQUIERDA: Datos del Socio ============ -->
        <div class="col-lg-4">
            <div class="card card-perfil p-4">

                <!-- Avatar e identidad -->
                <div class="d-flex align-items-center mb-4">
                    <div class="avatar-circulo me-3">
                        ${fn:substring(socio.nombres, 0, 1)}
                    </div>
                    <div>
                        <h5 class="mb-0 fw-bold">${socio.nombres} ${socio.apellidos}</h5>
                        <small class="text-muted">${socio.documento}</small>
                    </div>
                </div>

                <!-- Estado del Socio -->
                <div class="text-center mb-4">
                    <c:choose>
                        <c:when test="${socio.activo}">
                            <span class="badge bg-success badge-estado">● Socio Activo</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge bg-danger badge-estado">● Socio Inactivo</span>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- Estado de Membresía Actual -->
                <c:if test="${not empty membresiaActual}">
                    <div class="text-center mb-4">
                        <c:choose>
                            <c:when test="${membresiaActual.estado == 'VIGENTE'}">
                                <span class="badge bg-success badge-estado">✔ Membresía Vigente</span>
                            </c:when>
                            <c:when test="${membresiaActual.estado == 'POR VENCER'}">
                                <span class="badge bg-warning text-dark badge-estado">⚠ Por Vencer</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge bg-danger badge-estado">✖ Membresía Vencida</span>
                            </c:otherwise>
                        </c:choose>
                        <br>
                        <small class="text-muted mt-1 d-block">Vence: <strong>${membresiaActual.fechaFin}</strong></small>
                    </div>
                </c:if>
                <c:if test="${empty membresiaActual}">
                    <div class="text-center mb-4">
                        <span class="badge bg-secondary badge-estado">Sin Membresía</span>
                    </div>
                </c:if>

                <hr>

                <!-- Datos personales -->
                <p class="section-title">Información Personal</p>

                <div class="mb-3">
                    <div class="info-label">Documento</div>
                    <div class="info-valor">${socio.documento}</div>
                </div>
                <div class="mb-3">
                    <div class="info-label">Fecha de Nacimiento</div>
                    <div class="info-valor">${socio.fechaNacimiento} &nbsp; <span class="badge bg-light text-dark border">${edad} años</span></div>
                </div>
                <div class="mb-3">
                    <div class="info-label">Teléfono</div>
                    <div class="info-valor">${not empty socio.telefono ? socio.telefono : '—'}</div>
                </div>
                <div class="mb-3">
                    <div class="info-label">Correo Electrónico</div>
                    <div class="info-valor">${not empty socio.correo ? socio.correo : '—'}</div>
                </div>

                <!-- Acciones -->
                <div class="d-grid gap-2 mt-3">
                    <c:if test="${socio.activo}">
                        <a href="SociosServlet?action=inactivate&id=${socio.idSocio}"
                           class="btn btn-outline-danger btn-sm"
                           onclick="return confirm('¿Seguro que deseas inactivar a este socio?');">
                            Inactivar Socio
                        </a>
                    </c:if>
                </div>
            </div>
        </div>

        <!-- ============ COLUMNA DERECHA: Historial de Membresías ============ -->
        <div class="col-lg-8">
            <div class="card card-perfil p-4">
                <p class="section-title">Historial de Membresías</p>

                <c:choose>
                    <c:when test="${empty membresias}">
                        <div class="text-center py-5 text-muted">
                            <div style="font-size: 3rem;">🎫</div>
                            <p class="mt-2">Este socio aún no tiene membresías registradas.</p>
                            <a href="MembresiasServlet?action=detail&idSocio=${socio.idSocio}" class="btn btn-success btn-sm">
                                Vender Primera Membresía
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="m" items="${membresias}">

                            <%-- Determina clase CSS según estado --%>
                            <c:set var="claseCard" value="vencida"/>
                            <c:if test="${m.estado == 'VIGENTE'}"><c:set var="claseCard" value="vigente"/></c:if>
                            <c:if test="${m.estado == 'POR VENCER'}"><c:set var="claseCard" value="pv"/></c:if>

                            <div class="card membresia-card ${claseCard} p-3 mb-3">
                                <div class="d-flex justify-content-between align-items-start">
                                    <div>
                                        <h6 class="fw-bold mb-1">
                                            <c:choose>
                                                <c:when test="${not empty m.plan}">${m.plan.nombre}</c:when>
                                                <c:otherwise>Plan #${m.idPlan}</c:otherwise>
                                            </c:choose>
                                        </h6>
                                        <small class="text-muted">
                                            📅 Inicio: <strong>${m.fechaInicio}</strong>
                                            &nbsp;|&nbsp;
                                            Fin: <strong>${m.fechaFin}</strong>
                                        </small>
                                    </div>
                                    <div class="text-end">
                                        <c:choose>
                                            <c:when test="${m.estado == 'VIGENTE'}">
                                                <span class="badge bg-success">Vigente</span>
                                            </c:when>
                                            <c:when test="${m.estado == 'POR VENCER'}">
                                                <span class="badge bg-warning text-dark">Por Vencer</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-danger">Vencida</span>
                                            </c:otherwise>
                                        </c:choose>
                                        <br>
                                        <small class="text-muted fw-bold">$ ${m.valorPagado}</small>
                                    </div>
                                </div>
                            </div>

                        </c:forEach>

                        <!-- Resumen Total -->
                        <div class="bg-light rounded p-3 mt-2 d-flex justify-content-between align-items-center">
                            <span class="text-muted">Total de membresías registradas</span>
                            <span class="badge bg-dark fs-6">${membresias.size()}</span>
                        </div>
                    </c:otherwise>
                </c:choose>

            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
