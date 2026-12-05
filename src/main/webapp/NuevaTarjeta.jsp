<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.repository.RepositorioTarjeta" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.ListaTarjeta" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.NodoTarjeta" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registrar Nueva Tarjeta</title>
    <link rel="stylesheet" href="assets/css/inicio.css">
    <link rel="stylesheet" href="assets/css/Tarjeta.css">
</head>
<body>
<div class="contenedor">
    <h2>Registrar Nueva Tarjeta</h2>

    <% if (request.getAttribute("mensajeError") != null) { %>
    <p style="color: red;"><%= request.getAttribute("mensajeError") %></p>
    <% } %>

    <% if (request.getAttribute("mensajeExito") != null) { %>
    <p style="color: green;"><%= request.getAttribute("mensajeExito") %></p>
    <% } %>

    <form action="registrarTarjeta" method="post">
        <label for="numeroBinario">Numero binario (8 digitos):</label>
        <input type="text"
               id="numeroBinario"
               name="numeroBinario"
               maxlength="8"
               minlength="8"
               pattern="[01]{8}"
               placeholder="Ej. 00000101"
               title="Debe ingresar exactamente 8 digitos compuestos solo por 0 y 1"
               required>
        <button type="submit">Guardar Tarjeta</button>
    </form>

    <hr>

    <h3>Tarjetas en la Lista</h3>
    <ul>
        <%
            ListaTarjeta lista = RepositorioTarjeta.obtenerTodas();
            NodoTarjeta actual = lista.cabeza;
            while (actual != null) {
        %>
        <li><%= actual.dato.numeroBinario %></li>
        <%
                actual = actual.siguiente;
            }
        %>
    </ul>

    <a href="PantallaPrincipal.jsp">Volver al inicio</a>
</div>
</body>
</html>