<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.util.Locale" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.PilaServicio" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.NodoPaquete" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.NodoServicio" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.NodoTarjeta" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.Servicio" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.repository.RepositorioPaquetes" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.repository.RepositorioServicios" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.repository.RepositorioTarjeta" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.servlets.Validar" %>

<%
    PilaServicio ventas = RepositorioServicios.obtenerTodos();
    LocalDate hoy = LocalDate.now();
    NumberFormat moneda = NumberFormat.getCurrencyInstance(Locale.forLanguageTag("es-MX"));

    double totalHoy = 0;
    int ventasHoy = 0;
    int promocionesUsadas = 0;

    for (NodoServicio nodo = ventas.cima; nodo != null; nodo = nodo.siguiente) {
        Servicio venta = nodo.dato;

        if (venta.gratis) {
            promocionesUsadas++;
        }

        if (hoy.equals(venta.fecha)) {
            totalHoy += venta.precio;
            ventasHoy++;
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reportes - Car Wash</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/paquetes.css">

    <style>
        .reportes {
            width: min(1100px, calc(100% - 40px));
            margin: 40px auto;
        }

        .reportes-grid {
            display: grid;
            grid-template-columns: minmax(0, 1fr) minmax(0, 1fr);
            align-items: start;
            gap: 24px;
        }

        .reporte-ventas {
            grid-column: 1 / -1;
        }

        .reportes-grid .card-formulario {
            min-width: 0;
            padding: 26px;
        }

        .reportes-grid h2 {
            margin-bottom: 16px;
            font-size: 1.3rem;
            font-weight: 600;
        }

        .aviso-reportes > p {
            margin-bottom: 20px;
        }

        .tabla-reportes {
            overflow-x: auto;
        }

        .tabla-reportes table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.95rem;
        }

        .tabla-reportes th,
        .tabla-reportes td {
            padding: 10px 12px;
            border-bottom: 1px solid #e2e8f0;
            text-align: left;
            vertical-align: top;
        }

        .tabla-reportes th {
            background-color: #f1f5f9;
            color: #334155;
            white-space: nowrap;
        }

        .tabla-reportes th.numero,
        .tabla-reportes td.numero {
            text-align: right;
            white-space: nowrap;
        }

        .tabla-reportes .sin-datos {
            padding: 18px 12px;
            color: #475569;
            text-align: center;
        }

        .resumen-reporte {
            display: flex;
            justify-content: space-between;
            gap: 12px;
            margin-top: 16px;
            padding: 12px;
            border-radius: 8px;
            background-color: #f1f5f9;
        }

        @media (max-width: 800px) {
            .reportes-grid {
                grid-template-columns: minmax(0, 1fr);
            }

            .reportes-grid .card-formulario {
                padding: 18px;
            }
        }
    </style>
    <style>
        #carwash-topbar {
            box-sizing: border-box;
            display: flex;
            flex-flow: row nowrap;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            min-height: 68px;
            padding: 15px 40px;
            background-color: #717582;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        #carwash-topbar .carwash-identidad {
            display: flex;
            flex: 0 1 auto;
            align-items: center;
            gap: 12px;
            min-width: 0;
        }

        #carwash-topbar .carwash-avatar {
            flex: 0 0 auto;
            font-size: 38px;
            line-height: 1;
            color: #ffffff;
        }

        #carwash-topbar .carwash-datos {
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            min-width: 0;
        }

        #carwash-topbar .carwash-nombre {
            font-size: 1rem;
            font-weight: 700;
            line-height: 1.2;
            color: #121826;
            overflow-wrap: anywhere;
        }

        #carwash-topbar .carwash-rol {
            font-size: 0.75rem;
            font-weight: 600;
            line-height: 1.2;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            color: #e2e8f0;
        }

        #carwash-topbar .carwash-acciones {
            display: flex;
            flex: 0 0 auto;
            flex-flow: row nowrap;
            align-items: center;
            justify-content: flex-end;
            gap: 10px;
            margin-left: auto;
        }

        #carwash-topbar .carwash-boton {
            display: inline-flex;
            flex: 0 0 auto;
            align-items: center;
            justify-content: center;
            gap: 8px;
            width: auto;
            margin: 0;
            padding: 8px 16px;
            border: 0;
            border-radius: 5px;
            background-color: #f97316;
            color: #ffffff;
            font: inherit;
            font-size: 0.875rem;
            font-weight: 700;
            line-height: 1.25;
            white-space: nowrap;
            cursor: pointer;
        }

        #carwash-topbar .carwash-boton-inicio {
            background-color: #475569;
        }

        #carwash-topbar .carwash-boton-tarjeta {
            background-color: #2563eb;
        }

        #carwash-topbar .carwash-boton:hover {
            filter: brightness(0.94);
        }

        @media (max-width: 600px) {
            #carwash-topbar {
                flex-wrap: wrap;
                padding: 12px 16px;
            }

            #carwash-topbar .carwash-acciones {
                flex: 0 1 auto;
                flex-wrap: wrap;
                max-width: 100%;
                gap: 8px;
            }

            #carwash-topbar .carwash-boton {
                padding: 8px 12px;
            }
        }
    </style>
</head>

<body>

<header id="carwash-topbar">
    <div class="carwash-identidad">
        <i class="bi bi-person-circle carwash-avatar" aria-hidden="true"></i>

        <div class="carwash-datos">
            <span class="carwash-nombre"><%= Validar.h(session.getAttribute("usuarioLogueado")) %></span>
            <span class="carwash-rol"><%= Validar.h(session.getAttribute("rol")) %></span>
        </div>
    </div>

    <nav class="carwash-acciones" aria-label="Navegación principal">
        <button type="button" class="carwash-boton carwash-boton-inicio"
                onclick="location.href='${pageContext.request.contextPath}/PantallaInicio.jsp'">
            Inicio
        </button>

        <button type="button" class="carwash-boton"
                onclick="location.href='${pageContext.request.contextPath}/Logout.jsp'">
            Cerrar Sesión
            <i class="bi bi-box-arrow-right" aria-hidden="true"></i>
        </button>
    </nav>
</header>

<main class="reportes">
    <div class="aviso-reportes">
        <%@ include file="/WEB-INF/mensaje.jspf" %>
    </div>

    <div class="reportes-grid">
        <section class="card-formulario reporte-ventas">
            <h2 id="titulo-ventas">Ventas del día</h2>

            <div class="tabla-reportes">
                <table aria-labelledby="titulo-ventas">
                    <thead>
                    <tr>
                        <th scope="col">Folio</th>
                        <th scope="col">Hora</th>
                        <th scope="col">Paquete</th>
                        <th scope="col" class="numero">Cobrado</th>
                        <th scope="col">Empleado</th>
                        <th scope="col">Tarjeta</th>
                    </tr>
                    </thead>

                    <tbody>
                    <% if (ventasHoy == 0) { %>
                    <tr>
                        <td colspan="6" class="sin-datos">
                            Aún no hay ventas registradas hoy.
                        </td>
                    </tr>
                    <% } else { %>
                    <%
                        for (NodoServicio nodo = ventas.cima; nodo != null; nodo = nodo.siguiente) {
                            Servicio venta = nodo.dato;

                            if (!hoy.equals(venta.fecha)) {
                                continue;
                            }

                            String tarjeta = venta.numeroTarjeta;
                    %>
                    <tr>
                        <td><%= venta.folio %></td>
                        <td><%= Validar.h(venta.hora) %></td>
                        <td><%= Validar.h(venta.paquete) %></td>
                        <td class="numero">
                            <%= venta.gratis ? "Gratis" : moneda.format(venta.precio) %>
                        </td>
                        <td><%= Validar.h(venta.nombreEmpleado) %></td>
                        <td>
                            <%= tarjeta == null || tarjeta.isEmpty() ? "Sin tarjeta" : Validar.h(tarjeta) %>
                        </td>
                    </tr>
                    <% } %>
                    <% } %>
                    </tbody>
                </table>
            </div>

            <p class="resumen-reporte">
                <span>Total de hoy</span>
                <strong><%= moneda.format(totalHoy) %></strong>
            </p>
        </section>

        <section class="card-formulario">
            <h2 id="titulo-paquetes">Paquetes vendidos</h2>

            <div class="tabla-reportes">
                <table aria-labelledby="titulo-paquetes">
                    <thead>
                    <tr>
                        <th scope="col">Paquete</th>
                        <th scope="col" class="numero">Ventas</th>
                    </tr>
                    </thead>

                    <tbody>
                    <%
                        NodoPaquete primerPaquete = RepositorioPaquetes.obtenerTodos().cabeza;

                        if (primerPaquete == null) {
                    %>
                    <tr>
                        <td colspan="2" class="sin-datos">No hay paquetes registrados.</td>
                    </tr>
                    <% } %>

                    <%
                        for (NodoPaquete paquete = primerPaquete; paquete != null; paquete = paquete.siguiente) {
                            int cantidad = 0;

                            for (NodoServicio nodo = ventas.cima; nodo != null; nodo = nodo.siguiente) {
                                if (paquete.dato.nombre.equals(nodo.dato.paquete)) {
                                    cantidad++;
                                }
                            }
                    %>
                    <tr>
                        <td><%= Validar.h(paquete.dato.nombre) %></td>
                        <td class="numero"><%= cantidad %></td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>

            <p class="resumen-reporte">
                <span>Promociones usadas en el historial</span>
                <strong><%= promocionesUsadas %></strong>
            </p>
        </section>

        <section class="card-formulario">
            <h2 id="titulo-tarjetas">Tarjetas en proceso</h2>

            <div class="tabla-reportes">
                <table aria-labelledby="titulo-tarjetas">
                    <thead>
                    <tr>
                        <th scope="col">Tarjeta</th>
                        <th scope="col">Paquete</th>
                        <th scope="col" class="numero">Lleva</th>
                        <th scope="col" class="numero">Faltan</th>
                    </tr>
                    </thead>

                    <tbody>
                    <%
                        boolean hayTarjetasEnProceso = false;

                        for (NodoTarjeta nodo = RepositorioTarjeta.obtenerTodas().cabeza;
                             nodo != null; nodo = nodo.siguiente) {
                            if (nodo.dato.paquete == null) {
                                continue;
                            }

                            hayTarjetasEnProceso = true;
                    %>
                    <tr>
                        <td><%= Validar.h(nodo.dato.numeroBinario) %></td>
                        <td><%= Validar.h(nodo.dato.paquete) %></td>
                        <td class="numero"><%= nodo.dato.contador %></td>
                        <td class="numero"><%= 5 - nodo.dato.contador %></td>
                    </tr>
                    <% } %>

                    <% if (!hayTarjetasEnProceso) { %>
                    <tr>
                        <td colspan="4" class="sin-datos">No hay tarjetas en proceso.</td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </section>
    </div>
</main>

</body>
</html>