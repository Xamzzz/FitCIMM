<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>FitCIMM - Gestión de Membresías</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Venta y Gestión de Membresías</h2>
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

    <div class="card shadow-sm">
        <div class="card-header bg-white">
            <h5 class="mb-0">Seleccione un Socio para ver o vender membresía</h5>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Documento</th>
                            <th>Nombres</th>
                            <th>Apellidos</th>
                            <th>Estado Socio</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="s" items="${socios}">
                            <tr>
                                <td>${s.documento}</td>
                                <td>${s.nombres}</td>
                                <td>${s.apellidos}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${s.activo}"><span class="badge bg-success">Activo</span></c:when>
                                        <c:otherwise><span class="badge bg-danger">Inactivo</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <a href="MembresiasServlet?action=detail&idSocio=${s.idSocio}" class="btn btn-primary btn-sm">Ver Membresías / Renovar</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
