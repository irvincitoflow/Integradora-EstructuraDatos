<%@ page contentType="text/html;charset=UTF-8" import="mx.edu.utez.integradoraestructuradatos.repository.*,mx.edu.utez.integradoraestructuradatos.estructurasDatos.*,mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.*,mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.*,mx.edu.utez.integradoraestructuradatos.servlets.Validar" %>
<!DOCTYPE html><html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Usuarios</title><link rel="stylesheet" href="assets/css/paquetes.css">
<style>table{width:100%;border-collapse:collapse}th,td{padding:8px;text-align:left;border-bottom:1px solid #cbd5e1}</style></head><body>
<header class="navbar"><div class="user-info"><span>${usuarioLogueado}</span></div><button type="button" class="btn-logout" onclick="location.href='PantallaInicio.jsp'">Inicio</button></header>
<main class="contenedor"><%@ include file="/WEB-INF/mensaje.jspf" %>
<% Usuario e = RepositorioUsuarios.buscar(request.getParameter("editar")); %>
<section class="card-formulario"><h1><%= e == null ? "Nuevo usuario" : "Editar usuario" %></h1><form action="UsuarioServlet" method="post">
<input type="hidden" name="accion" value="<%= e == null ? "crear" : "editar" %>">
<label style="display:block;margin-top:10px" for="n">Nombre</label><input style="width:100%;padding:8px" id="n" name="nombre" value="<%= e == null ? "" : Validar.h(e.nombre) %>" pattern="[A-Za-z\u00C0-\u017F ]{3,60}" title="Solo letras, de 3 a 60" maxlength="60" required>
<label style="display:block;margin-top:10px" for="u">Usuario</label><input style="width:100%;padding:8px" id="u" name="usuario" required pattern="[A-Za-z0-9_]{3,20}" title="3 a 20 letras, numeros o guion bajo" value="<%= e == null ? "" : Validar.h(e.usuario) %>" <%= e == null ? "" : "readonly" %>>
<label style="display:block;margin-top:10px" for="p">Contrasena</label><input style="width:100%;padding:8px" id="p" name="password" required pattern="[!-~]{4,20}" title="4 a 20 caracteres sin espacios ni acentos" value="<%= e == null ? "" : Validar.h(e.contrasena) %>">
<label style="display:block;margin-top:10px" for="r">Rol</label><select id="r" name="rol"><option>VENDEDOR</option><option <%= e != null && e.rol.equals("ADMINISTRADOR") ? "selected" : "" %>>ADMINISTRADOR</option></select>
<button class="btn-publicar">Guardar</button> <a href="Usuarios.jsp">Cancelar</a></form></section>
<section class="card-formulario"><h2>Usuarios</h2><table><tr><th>Nombre</th><th>Usuario</th><th>Contrasena</th><th>Rol</th><th>Accion</th></tr>
<% for (NodoUsuario n = RepositorioUsuarios.obtenerTodos().cabeza; n != null; n = n.siguiente) { %>
<tr><td><%= Validar.h(n.dato.nombre) %></td><td><%= Validar.h(n.dato.usuario) %></td><td><details><summary>Ver</summary><%= Validar.h(n.dato.contrasena) %></details></td><td><%= n.dato.rol %></td><td><a href="Usuarios.jsp?editar=<%= java.net.URLEncoder.encode(n.dato.usuario, "UTF-8") %>">Editar</a></td></tr><% } %></table></section>
</main></body></html>
