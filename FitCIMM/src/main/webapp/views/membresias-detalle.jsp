<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>FitCIMM - Detalle de Membresías</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Detalle de Membresías</h2>
        <a href="MembresiasServlet" class="btn btn-secondary">Volver a Socios</a>
    </div>

    <c:if test="${not empty mensaje}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${mensaje}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <div class="row">
        <!-- Venta de Nueva Membresía -->
        <div class="col-md-4 mb-4">
            <div class="card shadow-sm border-primary">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">Vender Membresía</h5>
                </div>
                <div class="card-body">
                    <p>Socio: <strong>${socio.nombres} ${socio.apellidos}</strong></p>
                    <c:choose>
                        <c:when test="${not socio.activo}">
                            <div class="alert alert-danger">El socio está inactivo. No se le pueden vender planes.</div>
                        </c:when>
                        <c:otherwise>
                            <form action="MembresiasServlet" method="post">
                                <input type="hidden" name="idSocio" value="${socio.idSocio}">
                                <div class="mb-3">
                                    <label for="idPlan" class="form-label">Seleccione el Plan</label>
                                    <select class="form-select" id="idPlan" name="idPlan" required>
                                        <option value="">-- Seleccionar --</option>
                                        <c:forEach var="p" items="${planes}">
                                            <c:if test="${p.activo}">
                                                <option value="${p.idPlan}">${p.nombre} - ${p.duracionDias} días ($${p.valor})</option>
                                            </c:if>
                                        </c:forEach>
                                    </select>
                                </div>
                                <button type="submit" class="btn btn-primary w-100">Registrar Venta</button>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <!-- Historial de Membresías -->
        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header bg-white">
                    <h5 class="mb-0">Historial de Membresías</h5>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Plan</th>
                                    <th>Inicio</th>
                                    <th>Fin</th>
                                    <th>Valor Pagado</th>
                                    <th>Estado Actual</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty membresias}">
                                        <tr>
                                            <td colspan="5" class="text-center">El socio no tiene historial de membresías.</td>
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="m" items="${membresias}">
                                            <tr>
                                                <td>${m.plan.nombre}</td>
                                                <td>${m.fechaInicio}</td>
                                                <td>${m.fechaFin}</td>
                                                <td>$ ${m.valorPagado}</td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${m.estado == 'VIGENTE'}"><span class="badge bg-success">Vigente</span></c:when>
                                                        <c:when test="${m.estado == 'POR VENCER'}"><span class="badge bg-warning text-dark">Por Vencer</span></c:when>
                                                        <c:otherwise><span class="badge bg-danger">Vencida</span></c:otherwise>
                                                    </c:choose>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
