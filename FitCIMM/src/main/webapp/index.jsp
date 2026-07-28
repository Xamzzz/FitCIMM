<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FitCIMM - Gestión de Gimnasio</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .hero {
            background: linear-gradient(135deg, #0d6efd, #0dcaf0);
            color: white;
            padding: 4rem 2rem;
            border-radius: 10px;
            margin-top: 2rem;
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
<div class="container">
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mt-3 rounded">
        <div class="container-fluid">
            <a class="navbar-brand" href="index.jsp">FitCIMM</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item"><a class="nav-link" href="SociosServlet">Socios</a></li>
                    <li class="nav-item"><a class="nav-link" href="PlanesServlet">Planes y Membresías</a></li>
                    <li class="nav-item"><a class="nav-link" href="IngresosServlet">Control de Ingreso</a></li>
                    <li class="nav-item"><a class="nav-link" href="ReportesServlet">Reportes</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="hero text-center">
        <h1 class="display-4 fw-bold">Bienvenido a FitCIMM</h1>
        <p class="lead">Sistema de control de gimnasio optimizado para mejorar la experiencia de tus socios.</p>
        <div class="d-grid gap-2 d-md-flex justify-content-md-center mt-4">
            <a href="IngresosServlet" class="btn btn-light btn-lg px-4 me-md-2">Registrar Ingreso</a>
            <a href="SociosServlet" class="btn btn-outline-light btn-lg px-4">Gestionar Socios</a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
