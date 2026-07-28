<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>FitCIMM - Reportes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Reportes del Sistema</h2>
        <a href="index.jsp" class="btn btn-secondary">Volver al Menú</a>
    </div>

    <div class="row">
        <!-- Socios Sin Ingresos -->
        <div class="col-md-6 mb-4">
            <div class="card shadow-sm h-100">
                <div class="card-header bg-dark text-white">
                    <h5 class="mb-0">Socios Activos sin Registro de Ingreso</h5>
                </div>
                <div class="card-body">
                    <table class="table table-striped">
                        <thead>
                            <tr>
                                <th>Documento</th>
                                <th>Socio</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="s" items="${sociosSinIngreso}">
                                <tr>
                                    <td>${s.documento}</td>
                                    <td>${s.nombres} ${s.apellidos}</td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty sociosSinIngreso}">
                                <tr><td colspan="2" class="text-center">No hay socios en esta condición.</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Ingresos de la Última Semana -->
        <div class="col-md-6 mb-4">
            <div class="card shadow-sm h-100">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">Ingresos (Últimos 7 días)</h5>
                </div>
                <div class="card-body">
                    <table class="table table-striped">
                        <thead>
                            <tr>
                                <th>Fecha</th>
                                <th>Cantidad de Ingresos</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="i" items="${ingresosUltimaSemana}">
                                <tr>
                                    <td>${i.fecha}</td>
                                    <td><span class="badge bg-secondary">${i.cantidad}</span></td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty ingresosUltimaSemana}">
                                <tr><td colspan="2" class="text-center">No hubo ingresos registrados.</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
