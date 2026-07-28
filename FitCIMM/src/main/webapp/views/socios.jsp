<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>FitCIMM - Lista de Socios</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Gestión de Socios</h2>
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
        <div class="card-header bg-white d-flex justify-content-between align-items-center">
            <h5 class="mb-0">Lista de Socios Registrados</h5>
            <a href="SociosServlet?action=new" class="btn btn-primary btn-sm">Nuevo Socio</a>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Documento</th>
                            <th>Nombres</th>
                            <th>Apellidos</th>
                            <th>Teléfono</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="s" items="${socios}">
                            <tr>
                                <td>${s.documento}</td>
                                <td>${s.nombres}</td>
                                <td>${s.apellidos}</td>
                                <td>${s.telefono}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${s.activo}"><span class="badge bg-success">Activo</span></c:when>
                                        <c:otherwise><span class="badge bg-danger">Inactivo</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <a href="SociosServlet?action=detail&id=${s.idSocio}" class="btn btn-primary btn-sm">Ver Detalle</a>
                                    <a href="SociosServlet?action=edit&id=${s.idSocio}" class="btn btn-warning btn-sm">Editar</a>
                                    <c:if test="${s.activo}">
                                        <a href="SociosServlet?action=inactivate&id=${s.idSocio}" class="btn btn-outline-danger btn-sm" onclick="return confirm('¿Seguro que deseas inactivar a este socio?');">Inactivar</a>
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
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
