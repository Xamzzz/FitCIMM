<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>FitCIMM - Planes y Membresías</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Planes de Membresía</h2>
        <a href="index.jsp" class="btn btn-secondary">Volver al Menú</a>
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
        <!-- Columna de Gestión de Planes -->
        <div class="col-md-12 mb-4">
            <div class="card shadow-sm">
                <div class="card-header bg-white d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">Planes Ofertados</h5>
                    <a href="PlanesServlet?action=new" class="btn btn-primary btn-sm">Nuevo Plan</a>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Nombre</th>
                                    <th>Duración (Días)</th>
                                    <th>Valor</th>
                                    <th>Estado</th>
                                    <th>Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="p" items="${planes}">
                                    <tr>
                                        <td>${p.nombre}</td>
                                        <td>${p.duracionDias}</td>
                                        <td>$ ${p.valor}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${p.activo}"><span class="badge bg-success">Activo</span></c:when>
                                                <c:otherwise><span class="badge bg-danger">Inactivo</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <a href="PlanesServlet?action=edit&id=${p.idPlan}" class="btn btn-warning btn-sm">Editar</a>
                                            <c:if test="${p.activo}">
                                                <a href="PlanesServlet?action=inactivate&id=${p.idPlan}" class="btn btn-outline-danger btn-sm" onclick="return confirm('¿Inactivar este plan?');">Inactivar</a>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="row">
        <!-- Venta de Membresía -->
        <div class="col-md-12">
            <div class="card shadow-sm border-success">
                <div class="card-header bg-success text-white">
                    <h5 class="mb-0">Vender / Renovar Membresía a Socio</h5>
                </div>
                <div class="card-body text-center py-5">
                    <p class="lead">Para asociar una membresía a un socio, ve a la sección "Membresías".</p>
                    <a href="MembresiasServlet" class="btn btn-success btn-lg">Ir a Venta de Membresías</a>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
