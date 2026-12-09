<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.repository.RepositorioPaquetes" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.Paquete" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.servlets.Validar" %>

<%
    String nombreParam = request.getParameter("nombre");
    Paquete paquete = nombreParam == null ? null : RepositorioPaquetes.buscar(nombreParam);

    if (paquete == null) {
        response.sendRedirect(request.getContextPath() + "/GestionPaquetes.jsp");
        return;
    }

    String nombrePaquete = Validar.h(paquete.nombre);
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Editar Paquete</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/paquetes.css">
</head>
<body>

<header class="navbar">
    <div class="user-info">
        <i class="bi bi-person-circle avatar-icon"></i>
        <span><%= Validar.h(session.getAttribute("usuarioLogueado")) %></span>
    </div>

    <button type="button" class="btn-logout"
            onclick="location.href='${pageContext.request.contextPath}/Logout.jsp'">
        Cerrar Sesión <i class="bi bi-box-arrow-right"></i>
    </button>
</header>

<main class="contenedor-centrado">
    <%@ include file="/WEB-INF/mensaje.jspf" %>

    <section class="card-formulario">
        <h2>Editar Paquete</h2>

        <form action="${pageContext.request.contextPath}/PaqueteServlet" method="post">
            <input type="hidden" name="accion" value="editar">
            <input type="hidden" name="nombreOriginal" value="<%= nombrePaquete %>">

            <div class="campo">
                <label for="nombre">Nombre del paquete</label>
                <input type="text" id="nombre" name="nombre"
                       minlength="3" maxlength="80"
                       pattern="[\p{L}0-9 ]{3,80}"
                       title="Usa letras, números y espacios"
                       value="<%= nombrePaquete %>" required>
            </div>

            <div class="fila-doble">
                <div class="campo">
                    <label for="precio">Precio ($)</label>
                    <input type="number" id="precio" name="precio"
                           step="0.01" min="0.01" max="99999.99"
                           value="<%= paquete.precio %>" required>
                </div>

                <div class="campo">
                    <label for="duracion">Duración (minutos)</label>
                    <input type="number" id="duracion" name="duracion"
                           step="1" min="1" max="999"
                           value="<%= paquete.duracionMinutos %>" required>
                </div>
            </div>

            <div class="campo">
                <label for="descripcion">Descripción del paquete</label>
                <textarea id="descripcion" name="descripcion"
                          minlength="5" maxlength="500"
                          required><%= Validar.h(paquete.descripcion) %></textarea>
            </div>

            <div class="grupo-botones">
                <button type="button" class="btn-secundario"
                        onclick="location.href='${pageContext.request.contextPath}/GestionPaquetes.jsp'">
                    Cancelar
                </button>

                <button type="submit" class="btn-primario">Guardar Cambios</button>
            </div>
        </form>
    </section>
</main>

</body>
</html>