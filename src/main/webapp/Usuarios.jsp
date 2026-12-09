<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"
         import="mx.edu.utez.integradoraestructuradatos.repository.*,
                 mx.edu.utez.integradoraestructuradatos.estructurasDatos.*,
                 mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.*,
                 mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.*,
                 mx.edu.utez.integradoraestructuradatos.servlets.Validar" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Usuarios</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/paquetes.css?v=3">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body>

<header class="navbar">
    <div class="user-info">
        <i class="bi bi-person-circle avatar-icon"></i>
        <div class="user-details">
            <span class="user-name">${sessionScope.usuarioLogueado}</span>
            <span class="user-role">${sessionScope.rol}</span>
        </div>
    </div>
    <div class="nav-buttons">
        <button type="button" class="btn-inicio" onclick="location.href='${pageContext.request.contextPath}/PantallaInicio.jsp'">
            Inicio
        </button>
        <button type="button" class="btn-logout" onclick="location.href='${pageContext.request.contextPath}/Logout.jsp'">
            Cerrar Sesion <i class="bi bi-box-arrow-right ms-1"></i>
        </button>
    </div>
</header>

<div class="aviso-gestion-paquetes">
    <%@ include file="/WEB-INF/mensaje.jspf" %>
</div>

<main class="contenedor">
    <% Usuario e = RepositorioUsuarios.buscar(request.getParameter("editar")); %>

    <section class="card-formulario">
        <h2><%= e == null ? "Nuevo usuario" : "Editar usuario" %></h2>
        <form action="UsuarioServlet" method="post">
            <input type="hidden" name="accion" value="<%= e == null ? "crear" : "editar" %>">

            <div class="campo">
                <label for="n">Nombre</label>
                <input type="text" id="n" name="nombre"
                       value="<%= e == null ? "" : Validar.h(e.nombre) %>"
                       pattern="[A-Za-z\u00C0-\u017F ]{3,60}"
                       title="Solo letras, de 3 a 60" maxlength="60" required>
            </div>

            <div class="campo">
                <label for="u">Usuario</label>
                <input type="text" id="u" name="usuario" required
                       pattern="[A-Za-z0-9_]{3,20}"
                       title="3 a 20 letras, numeros o guion bajo"
                       value="<%= e == null ? "" : Validar.h(e.usuario) %>"
                    <%= e == null ? "" : "readonly" %>>
            </div>

            <div class="campo">
                <label for="p">Contraseña</label>
                <input type="text" id="p" name="password" required
                       pattern="[!-~]{4,20}"
                       title="4 a 20 caracteres sin espacios ni acentos"
                       value="<%= e == null ? "" : Validar.h(e.contrasena) %>">
            </div>

            <div class="campo">
                <label for="r">Rol</label>
                <select id="r" name="rol">
                    <option>VENDEDOR</option>
                    <option <%= e != null && e.rol.equals("ADMINISTRADOR") ? "selected" : "" %>>ADMINISTRADOR</option>
                </select>
            </div>

            <div class="grupo-botones">
                <button type="submit" class="btn-primario">Guardar</button>
                <button type="button" class="btn-secundario" onclick="location.href='Usuarios.jsp'">Cancelar</button>
            </div>
        </form>
    </section>

    <section class="card-formulario">
        <h2>Usuarios</h2>
        <table class="tabla-usuarios">
            <thead>
            <tr>
                <th>Nombre</th>
                <th>Usuario</th>
                <th>Contraseña</th>
                <th>Rol</th>
                <th>Acción</th>
            </tr>
            </thead>
            <tbody>
            <% for (NodoUsuario n = RepositorioUsuarios.obtenerTodos().cabeza; n != null; n = n.siguiente) { %>
            <tr>
                <td><%= Validar.h(n.dato.nombre) %></td>
                <td><%= Validar.h(n.dato.usuario) %></td>
                <td>
                    <details>
                        <summary>Ver</summary>
                        <%= Validar.h(n.dato.contrasena) %>
                    </details>
                </td>
                <td><%= n.dato.rol %></td>
                <td>
                    <a class="btn-editar-tabla" href="Usuarios.jsp?editar=<%= java.net.URLEncoder.encode(n.dato.usuario, "UTF-8") %>">Editar</a>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </section>
</main>

</body>
</html>