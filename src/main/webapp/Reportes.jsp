<%@ page contentType="text/html;charset=UTF-8"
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
    <title>Reportes</title>
    <link rel="stylesheet" href="assets/css/paquetes.css">
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 8px;
            text-align: left;
            border-bottom: 1px solid #cbd5e1;
        }
    </style>
</head>
<body>

<header class="navbar">
    <div class="user-info">
        <span>${usuarioLogueado}</span>
    </div>
    <button type="button" class="btn-logout" onclick="location.href='PantallaInicio.jsp'">
        Inicio
    </button>
</header>

<main class="contenedor">
    <%@ include file="/WEB-INF/mensaje.jspf" %>

    <%
        PilaServicio ventas = RepositorioServicios.obtenerTodos();
        String hoy = java.time.LocalDate.now().toString();
        double total = 0;
        int gratis = 0;
    %>

    <section class="card-formulario">
        <h1>Ventas</h1>
        <table>
            <tr>
                <th>Folio</th>
                <th>Hora</th>
                <th>Paquete</th>
                <th>Cobrado</th>
                <th>Empleado</th>
                <th>Tarjeta</th>
            </tr>
            <%
                for (NodoServicio n = ventas.cima; n != null; n = n.siguiente) {
                    Servicio s = n.dato;
                    if (s.gratis) gratis++;
                    if (s.fecha.toString().equals(hoy)) {
                        total += s.precio;
            %>
            <tr>
                <td><%= s.folio %></td>
                <td><%= s.hora %></td>
                <td><%= Validar.h(s.paquete) %></td>
                <td><%= s.gratis ? "Gratis" : "$" + s.precio %></td>
                <td><%= Validar.h(s.nombreEmpleado) %></td>
                <td><%= s.numeroTarjeta.isEmpty() ? "No" : s.numeroTarjeta %></td>
            </tr>
            <%
                    }
                }
            %>
        </table>
        <p><strong>Total de hoy: $<%= total %></strong></p>
    </section>

    <section class="card-formulario">
        <h2>Paquetes vendidos</h2>
        <ul>
            <%
                for (NodoPaquete p = RepositorioPaquetes.obtenerTodos().cabeza; p != null; p = p.siguiente) {
                    int c = 0;
                    for (NodoServicio n = ventas.cima; n != null; n = n.siguiente)
                        if (n.dato.paquete.equals(p.dato.nombre)) c++;
            %>
            <li><%= Validar.h(p.dato.nombre) %>: <%= c %></li>
            <%
                }
            %>
        </ul>
        <p>Promociones usadas: <%= gratis %></p>
    </section>

    <section class="card-formulario">
        <h2>Tarjetas en proceso</h2>
        <table>
            <tr>
                <th>Tarjeta</th>
                <th>Paquete</th>
                <th>Lleva</th>
                <th>Faltan</th>
            </tr>
            <%
                for (NodoTarjeta n = RepositorioTarjeta.obtenerTodas().cabeza; n != null; n = n.siguiente) {
                    if (n.dato.paquete != null) {
            %>
            <tr>
                <td><%= n.dato.numeroBinario %></td>
                <td><%= Validar.h(n.dato.paquete) %></td>
                <td><%= n.dato.contador %></td>
                <td><%= 5 - n.dato.contador %></td>
            </tr>
            <%
                    }
                }
            %>
        </table>
    </section>
</main>

</body>
</html>