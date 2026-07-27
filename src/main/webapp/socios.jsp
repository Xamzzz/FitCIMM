<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="Modelo.Socio" %>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
      rel="stylesheet">

      <a href="formSocio.jsp"
         class="btn btn-success mb-3">

          Nuevo Socio

      </a>

      <table class="table table-bordered table-hover">

          <thead class="table-dark">

          <tr>

              <th>Documento</th>
              <th>Nombres</th>
              <th>Apellidos</th>
              <th>Teléfono</th>
              <th>Correo</th>
              <th>FechaNacimiento</th>
              <th>Estado</th>

          </tr>

          </thead>

          <tbody>

      <%
      List<Socio> lista =
      (List<Socio>)request.getAttribute("listaSocios");

      if(lista!=null){

      for(Socio s: lista){
      %>

      <tr>

      <td><%=s.getIdSocio()%></td>

      <td><%=s.getDocumento()%></td>

      <td><%=s.getNombres()%></td>

      <td><%=s.getApellidos()%></td>

      <td><%=s.getTelefono()%></td>

      <td><%=s.getCorreo()%></td>

      <td>

      <%= s.isActivo() ? "Activo" : "Inactivo"%>

      </td>

      <td>

      <a class="btn btn-warning btn-sm"

      href="socios?accion=editar&id=<%=s.getIdSocio()%>">

      Editar

      </a>

      <a class="btn btn-danger btn-sm"

      href="socios?accion=inactivar&id=<%=s.getIdSocio()%>">

      Inactivar

      </a>

      </td>

      </tr>

      <%
      }
      }
      %>

      </tbody>

      </table>