<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Modelo.Socio"%>
<%
Socio socio = (Socio) request.getAttribute("socio");

boolean editar = socio != null;
%>

<form action="socios" method="post">

<input type="hidden"

name="accion"

value="<%= editar ? "actualizar":"guardar"%>">

<% if(editar){ %>

<input type="hidden"

name="id"

value="<%=socio.getIdSocio()%>">

<% } %>
<!-- documento -->
<div class="mb-3">

<label>Documento</label>

<input type="text"

class="form-control"

name="documento"

value="<%= editar ? socio.getDocumento():""%>">

</div>
<!-- nombre -->
<div class="mb-3">

<label>Nombre</label>

<input type="text"

class="form-control"

name="nombres"

value="<%= editar ? socio.getNombres():""%>">

</div>
<!-- apellido -->
<div class="mb-3">

<label>Apellido</label>

<input type="text"

class="form-control"

name="apellidos"

value="<%= editar ? socio.getApellidos():""%>">

</div>

<!-- telefono -->
<div class="mb-3">

<label>Telefono</label>

<input type="text"

class="form-control"

name="telefono"

value="<%= editar ? socio.getTelefono():""%>">

</div>

<!-- correo -->
<div class="mb-3">

<label>Correo</label>

<input type="text"

class="form-control"

name="correo"

value="<%= editar ? socio.getCorreo():""%>">

</div>


<!-- fechaNacimiento -->
<div class="mb-3">

<label>Fecha nacimiento</label>

<input type="date"

class="form-control"

name="fechaNacimiento"

value="<%= editar ? socio.getFechaNacimiento():""%>">

</div>


<!-- Guardar -->
<button

class="btn btn-primary">

Guardar

</button>

<a

href="socios?accion=listar"

class="btn btn-secondary">

Cancelar

</a>

