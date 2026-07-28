<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>

    <title>FitCIMM</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>

        body{
            background:#eef3f8;
        }

        .card-menu{

            transition:.3s;
            cursor:pointer;
            border:none;
            border-radius:15px;
        }

        .card-menu:hover{

            transform:translateY(-8px);
            box-shadow:0 15px 35px rgba(0,0,0,.2);

        }

        .icono{

            font-size:60px;

        }

    </style>

</head>

<body>

<div class="container py-5">

    <div class="text-center mb-5">

        <h1 class="display-4">

            🏋️ Gym FitCIMM

        </h1>

        <p class="lead">

            Sistema de Gestión de Gimnasio

        </p>

    </div>

    <div class="row g-4">

        <div class="col-md-3">

            <a href="socios?accion=listar"
               style="text-decoration:none;color:inherit;">

                <div class="card card-menu text-center p-4">

                    <div class="icono text-primary">

                        <i class="bi bi-people-fill"></i>

                    </div>

                    <h4>Socios</h4>

                    <p>Administrar socios</p>

                </div>

            </a>

        </div>

        <div class="col-md-3">

            <a href="planes?accion=listar"
               style="text-decoration:none;color:inherit;">

                <div class="card card-menu text-center p-4">

                    <div class="icono text-success">

                        <i class="bi bi-card-list"></i>

                    </div>

                    <h4>Planes</h4>

                    <p>Administrar planes</p>

                </div>

            </a>

        </div>

        <div class="col-md-3">

            <a href="membresias?accion=listar"
               style="text-decoration:none;color:inherit;">

                <div class="card card-menu text-center p-4">

                    <div class="icono text-warning">

                        <i class="bi bi-award-fill"></i>

                    </div>

                    <h4>Membresías</h4>

                    <p>Administrar membresías</p>

                </div>

            </a>

        </div>

        <div class="col-md-3">

            <a href="ingresos?accion=listar"
               style="text-decoration:none;color:inherit;">

                <div class="card card-menu text-center p-4">

                    <div class="icono text-danger">

                        <i class="bi bi-door-open-fill"></i>

                    </div>

                    <h4>Ingresos</h4>

                    <p>Control de acceso</p>

                </div>

            </a>

        </div>

    </div>

    <hr class="my-5">

    <div class="row">

        <div class="col-md-6">

            <a href="reportes?accion=membresias"
               class="btn btn-outline-primary w-100">

                <i class="bi bi-file-earmark-bar-graph"></i>

                Reporte Membresías

            </a>

        </div>

        <div class="col-md-6">

            <a href="reportes?accion=ingresos"
               class="btn btn-outline-success w-100">

                <i class="bi bi-clipboard-data"></i>

                Reporte Ingresos

            </a>

        </div>

    </div>

</div>

</body>

</html>