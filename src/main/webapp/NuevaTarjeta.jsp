<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.repository.RepositorioTarjeta" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.ListaTarjeta" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.NodoTarjeta" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar Nueva Tarjeta</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/inicio.css">
</head>
<body>

<header class="navbar">
    <div class="user-info">
        <i class="bi bi-person-circle avatar-icon"></i>
        <span>${usuarioLogueado}</span>
    </div>
    <div style="display: flex; gap: 10px;">
        <button type="button" class="btn-logout" style="background-color: #475569;"
                onclick="location.href='${pageContext.request.contextPath}/PantallaPrincipal.jsp'">
            <i class="bi bi-arrow-left"></i> Volver a Ventas
        </button>
        <button type="button" class="btn-logout"
                onclick="location.href='${pageContext.request.contextPath}/Logout.jsp'">
            Cerrar Sesion <i class="bi bi-box-arrow-right ms-1"></i>
        </button>
    </div>
</header>

<main class="home-container">
    <section class="welcome-header">
        <h1>Registrar Nueva Tarjeta</h1>
        <p>Ingresa un código binario de 8 bits para dar de alta la tarjeta en el sistema</p>
    </section>

    <% if (request.getAttribute("mensajeError") != null) { %>
    <section class="card" style="width: 100%; border-left: 6px solid #dc2626;">
        <strong style="color: #dc2626;">Error:</strong> <%= request.getAttribute("mensajeError") %>
    </section>
    <% } %>

    <% if (request.getAttribute("mensajeExito") != null) { %>
    <section class="card" style="width: 100%; border-left: 6px solid #16a34a;">
        <strong style="color: #16a34a;">¡Listo!</strong> <%= request.getAttribute("mensajeExito") %>
    </section>
    <% } %>

    <section class="card client-info-card" style="width: 100%;">
        <h3>Datos de la Tarjeta</h3>
        <form action="${pageContext.request.contextPath}/registrarTarjeta" method="post" style="margin-top: 16px;">
            <div class="client-details">
                <p>
                    <strong>Número binario (8 dígitos)</strong>
                    <input type="text"
                           id="numeroBinario"
                           name="numeroBinario"
                           maxlength="8"
                           minlength="8"
                           pattern="[01]{8}"
                           placeholder="Ej. 00000101"
                           title="Debe ingresar exactamente 8 dígitos compuestos solo por 0 y 1"
                           required
                           style="padding: 8px 12px; border: 1px solid #cbd5e1; border-radius: 6px; width: 65%;">
                </p>
            </div>
            <div style="margin-top: 18px; display: flex; justify-content: flex-end;">
                <button type="submit" class="btn-principal" style="width: auto; padding: 10px 24px;">
                    <i class="bi bi-plus-circle"></i> Guardar Tarjeta
                </button>
            </div>
        </form>
    </section>

    <section class="card" style="width: 100%;">
        <h3 style="margin-bottom: 12px;">Tarjetas Registradas en la Lista</h3>
        <div style="display: flex; flex-wrap: wrap; gap: 10px;">
            <%
                ListaTarjeta lista = RepositorioTarjeta.obtenerTodas();
                NodoTarjeta actual = lista.cabeza;
                while (actual != null) {
            %>
            <span style="background-color: #f1f5f9; color: #0f172a; padding: 8px 14px; border-radius: 8px; font-family: monospace; font-weight: bold; border: 1px solid #cbd5e1;">
                    <i class="bi bi-credit-card"></i> <%= actual.dato.numeroBinario %>
                </span>
            <%
                    actual = actual.siguiente;
                }
            %>
        </div>
    </section>
</main>

</body>
</html>