<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>FitCIMM - Formulario de Plan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-header bg-dark text-white">
                    <h5 class="mb-0">${empty plan ? 'Crear Nuevo Plan' : 'Editar Plan'}</h5>
                </div>
                <div class="card-body">
                    <form action="PlanesServlet" method="post">
                        <input type="hidden" name="idPlan" value="${plan.idPlan}">
                        
                        <div class="mb-3">
                            <label for="nombre" class="form-label">Nombre del Plan *</label>
                            <input type="text" class="form-control" id="nombre" name="nombre" value="${plan.nombre}" required>
                        </div>
                        
                        <div class="mb-3">
                            <label for="duracionDias" class="form-label">Duración (Días) * (Entre 1 y 365)</label>
                            <input type="number" class="form-control" id="duracionDias" name="duracionDias" value="${plan.duracionDias}" min="1" max="365" required>
                        </div>

                        <div class="mb-4">
                            <label for="valor" class="form-label">Valor ($) *</label>
                            <input type="number" class="form-control" id="valor" name="valor" value="${plan.valor}" step="0.01" min="1" required>
                        </div>

                        <div class="d-flex justify-content-between">
                            <a href="PlanesServlet" class="btn btn-secondary">Cancelar</a>
                            <button type="submit" class="btn btn-primary">Guardar Plan</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
