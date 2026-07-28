<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>FitCIMM</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/estilos.css">

</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">

    <div class="container">

        <a class="navbar-brand fw-bold"
           href="${pageContext.request.contextPath}/index.jsp">

            <i class="bi bi-heart-pulse-fill me-2"></i>

            FitCIMM

        </a>

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#menu">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse" id="menu">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/socios?accion=listar">

                        <i class="bi bi-people-fill me-1"></i>
                        Socios

                    </a>

                </li>

                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/planes?accion=listar">

                        <i class="bi bi-card-list me-1"></i>
                        Planes

                    </a>

                </li>

                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/membresias?accion=listar">

                        <i class="bi bi-award-fill me-1"></i>
                        Membresías

                    </a>

                </li>

                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/ingresos?accion=listar">

                        <i class="bi bi-box-arrow-in-right me-1"></i>
                        Ingresos

                    </a>

                </li>

                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/reportes">

                        <i class="bi bi-bar-chart-fill me-1"></i>
                        Reportes

                    </a>

                </li>

            </ul>

        </div>

    </div>

</nav>

<main class="container py-4"></main>