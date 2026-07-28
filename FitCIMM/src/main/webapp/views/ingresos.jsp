<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>FitCIMM - Control de Ingreso</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Control de Ingreso</h2>
        <a href="index.jsp" class="btn btn-secondary">Volver al Menú</a>
    </div>

    <c:if test="${not empty mensaje}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <h5>¡Acceso Autorizado!</h5>
            ${mensaje}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <h5>¡Acceso Denegado!</h5>
            ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <div class="row">
        <!-- Registrar Ingreso -->
        <div class="col-md-5 mb-4">
            <div class="card shadow-sm border-info">
                <div class="card-header bg-info text-white">
                    <h5 class="mb-0">Registrar Ingreso</h5>
                </div>
                <div class="card-body">
                    <form action="IngresosServlet" method="post">
                        <div class="mb-3">
                            <label for="documento" class="form-label">Número de Documento del Socio</label>
                            <input type="text" class="form-control form-control-lg text-center" id="documento" name="documento" required autofocus autocomplete="off">
                        </div>
                        <button type="submit" class="btn btn-info w-100 btn-lg text-white">Verificar y Registrar</button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Consultar Ingresos -->
        <div class="col-md-7">
            <div class="card shadow-sm">
                <div class="card-header bg-white d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">Historial de Ingresos</h5>
                </div>
                <div class="card-body">
                    <form action="IngresosServlet" method="get" class="row g-3 mb-4">
                        <div class="col-auto">
                            <label for="fecha" class="col-form-label">Consultar por Fecha:</label>
                        </div>
                        <div class="col-auto">
                            <input type="date" class="form-control" id="fecha" name="fecha" value="${fechaFiltro}">
                        </div>
                        <div class="col-auto">
                            <button type="submit" class="btn btn-primary mb-3">Buscar</button>
                        </div>
                    </form>

                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Hora</th>
                                    <th>Documento</th>
                                    <th>Socio</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty ingresos}">
                                        <tr>
                                            <td colspan="3" class="text-center">No hay registros de ingreso en esta fecha.</td>
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="i" items="${ingresos}">
                                            <tr>
                                                <td>${i.horaIngreso}</td>
                                                <td>${i.socio.documento}</td>
                                                <td>${i.socio.nombres} ${i.socio.apellidos}</td>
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
