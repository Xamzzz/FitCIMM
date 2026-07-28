<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Modelo.Socio" %>

<%
    Socio socio=(Socio)request.getAttribute("socio");
%>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
      rel="stylesheet">

<div class="container mt-4">

    <h2>Detalle del Socio</h2>

    <table class="table table-bordered">

        <tr>
            <th>ID</th>
            <td><%=socio.getIdSocio()%></td>
        </tr>

        <tr>
            <th>Documento</th>
            <td><%=socio.getDocumento()%></td>
        </tr>

        <tr>
            <th>Nombres</th>
            <td><%=socio.getNombres()%></td>
        </tr>

        <tr>
            <th>Apellidos</th>
            <td><%=socio.getApellidos()%></td>
        </tr>

        <tr>
            <th>Teléfono</th>
            <td><%=socio.getTelefono()%></td>
        </tr>

        <tr>
            <th>Correo</th>
            <td><%=socio.getCorreo()%></td>
        </tr>

        <tr>
            <th>Fecha de Nacimiento</th>
            <td><%=socio.getFechaNacimiento()%></td>
        </tr>

        <tr>
            <th>Estado</th>
            <td>

                <%= socio.isActivo() ? "Activo":"Inactivo" %>

            </td>
        </tr>

    </table>

    <a href="socios?accion=listar"
       class="btn btn-secondary">

        Volver

    </a>

</div>