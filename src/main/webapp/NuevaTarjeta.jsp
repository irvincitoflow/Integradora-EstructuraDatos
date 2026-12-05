<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.repository.RepositorioTarjeta" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.ListaTarjeta" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.NodoTarjeta" %>
<%
    ListaTarjeta lista = RepositorioTarjeta.obtenerTodas();
    int totalTarjetas = (lista != null) ? lista.contar() : 0;
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registrar Nueva Tarjeta</title>
    <link rel="stylesheet" href="assets/css/Tarjeta.css">
</head>
<body>

<!-- Barra superior -->
<header class="navbar">
    <div class="user-info">
        <span class="avatar-icon">&#128100;</span>
        <span>Frank</span>
    </div>
    <div class="nav-acciones">
        <a href="PantallaPrincipal.jsp" class="btn-inicio">Inicio</a>
        <a href="logout" class="btn-logout">Cerrar Sesión</a>
    </div>
</header>

<!-- Contenedor principal de 2 columnas -->
<main class="contenedor">

    <!-- Columna Izquierda: Formulario -->
    <section class="card-formulario">
        <h2>Registrar Nueva Tarjeta</h2>

        <% if (request.getAttribute("mensajeError") != null) { %>
        <div class="mensaje-alerta error">
            <%= request.getAttribute("mensajeError") %>
        </div>
        <% } %>

        <% if (request.getAttribute("mensajeExito") != null) { %>
        <div class="mensaje-alerta exito">
            <%= request.getAttribute("mensajeExito") %>
        </div>
        <% } %>

        <form action="registrarTarjeta" method="post">
            <div class="campo">
                <label for="numeroBinario">Número binario (8 dígitos):</label>
                <input type="text"
                       id="numeroBinario"
                       name="numeroBinario"
                       maxlength="8"
                       minlength="8"
                       pattern="[01]{8}"
                       placeholder="Ej. 00000101"
                       title="Debe ingresar exactamente 8 digitos compuestos solo por 0 y 1"
                       required>
            </div>

            <button type="submit" class="btn-guardar">Guardar Tarjeta</button>
        </form>
    </section>

    <!-- Columna Derecha: Lista de tarjetas -->
    <section class="lista-tarjetas">
        <h2>Tarjetas en la Lista (<%= totalTarjetas %>)</h2>

        <%
            if (lista == null || lista.estaVacia()) {
        %>
        <div class="lista-vacia">
            No hay tarjetas registradas todavía.
        </div>
        <%
        } else {
            NodoTarjeta actual = lista.cabeza;
            while (actual != null) {
                int valorDecimal = Integer.parseInt(actual.dato.numeroBinario, 2);
        %>
        <div class="tarjeta-item">
            <div class="tarjeta-dato">
                <span class="tarjeta-binario"><%= actual.dato.numeroBinario %></span>
                <span class="tarjeta-subtexto">Valor decimal: <%= valorDecimal %></span>
            </div>
            <span class="badge-orden">Registrada</span>
        </div>
        <%
                    actual = actual.siguiente;
                }
            }
        %>
    </section>

</main>

</body>
</html>