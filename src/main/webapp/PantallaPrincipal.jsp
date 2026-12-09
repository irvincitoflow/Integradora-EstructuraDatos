<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.repository.RepositorioPaquetes" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.ListaDoblePaquetes" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.NodoPaquete" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.servlets.Validar" %>

<%
    ListaDoblePaquetes listaPaquetes = RepositorioPaquetes.obtenerTodos();
    String tarjetaRegistrada = request.getParameter("tarjeta");

    if (tarjetaRegistrada == null || !tarjetaRegistrada.matches("[01]{8}")) {
        tarjetaRegistrada = "";
    }

    int totalActivos = 0;
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar Venta</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/inicio.css">

    <style>
        .campo-venta {
            width: 100%;
            margin-top: 4px;
            padding: 8px 10px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
        }

        .seleccion-paquete {
            position: relative;
            display: block;
            margin-top: 12px;
            text-align: center;
        }

        .seleccion-paquete input {
            position: absolute;
            opacity: 0;
        }

        .seleccion-paquete .texto-seleccionado,
        .seleccion-paquete input:checked ~ .texto-seleccionar {
            display: none;
        }

        .seleccion-paquete input:checked ~ .texto-seleccionado {
            display: inline;
        }

        .seleccion-paquete:has(input:checked) {
            background-color: #ea580c;
            box-shadow: 0 0 0 2px #121826;
        }

        .seleccion-paquete:has(input:focus-visible) {
            outline: 2px solid #121826;
            outline-offset: 3px;
        }

        .acciones-venta {
            margin-top: 0;
        }

        .confirmacion-venta {
            position: fixed;
            inset: 0;
            width: min(440px, calc(100% - 32px));
            height: fit-content;
            margin: auto;
            border: 0;
            color: #121826;
        }

        .confirmacion-venta::backdrop {
            background-color: rgba(18, 24, 38, 0.78);
        }

        .confirmacion-venta p {
            margin-top: 12px;
        }

        .confirmacion-venta .client-actions {
            flex-wrap: wrap;
            align-items: center;
            gap: 12px;
        }

        .aviso-cortesia {
            padding: 12px;
            border-radius: 8px;
            background-color: #def3e3;
            color: #14532d;
        }

        .btn-principal:disabled {
            opacity: 0.55;
            cursor: default;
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
        <button type="button" class="carwash-boton carwash-boton-tarjeta"
                onclick="location.href='${pageContext.request.contextPath}/NuevaTarjeta.jsp'">
            <i class="bi bi-credit-card-2-front" aria-hidden="true"></i> Nueva Tarjeta
        </button>

        <button type="button" class="carwash-boton carwash-boton-inicio"
                onclick="location.href='${pageContext.request.contextPath}/PantallaInicio.jsp'">
            Inicio
        </button>

        <button type="button" class="carwash-boton"
                onclick="location.href='${pageContext.request.contextPath}/Logout.jsp'">
            Cerrar Sesión <i class="bi bi-box-arrow-right" aria-hidden="true"></i>
        </button>
    </nav>
</header>

<main class="home-container">
    <%@ include file="/WEB-INF/mensaje.jspf" %>

    <section class="welcome-header">
        <h1>Registrar Venta</h1>
        <p>Captura los datos del cliente y selecciona el paquete de lavado.</p>
    </section>

    <form id="form-venta"
          action="${pageContext.request.contextPath}/RegistrarVentaServlet"
          method="post">
        <input type="hidden" name="accion" value="registrar">
    </form>

    <section class="card client-info-card">
        <h3>Información del Cliente y Vehículo</h3>

        <div class="client-details">
            <p>
                <label for="campo-nombre"><strong>Nombre del cliente</strong></label>
                <input type="text" id="campo-nombre" class="campo-venta"
                       form="form-venta" name="nombreCliente"
                       minlength="3" maxlength="60" pattern="[\p{L} ]{3,60}"
                       title="De 3 a 60 caracteres, con letras y espacios"
                       placeholder="Ej. Carlos Pérez" required>
            </p>

            <p>
                <label for="campo-matriculas"><strong>Matrículas / Placas</strong></label>
                <input type="text" id="campo-matriculas" class="campo-venta"
                       form="form-venta" name="matriculas"
                       minlength="5" maxlength="10" pattern="[A-Za-z0-9\-]{5,10}"
                       title="De 5 a 10 caracteres, con letras, números o guiones"
                       placeholder="Ej. PXA-123-A" required>
            </p>

            <p>
                <label for="campo-tarjeta">
                    <strong>Tarjeta de fidelidad (opcional)</strong>
                </label>
                <input type="text" id="campo-tarjeta" class="campo-venta"
                       form="form-venta" name="tarjeta" inputmode="numeric"
                       maxlength="8" pattern="[01]{8}"
                       title="8 dígitos, solo 0 y 1"
                       placeholder="Ej. 00000001"
                       value="<%= tarjetaRegistrada %>">
            </p>
        </div>
    </section>

    <section class="packages-grid" aria-label="Paquetes disponibles">
        <%
            for (NodoPaquete actual = listaPaquetes.cabeza; actual != null; actual = actual.siguiente) {
                if (!actual.dato.activo) {
                    continue;
                }

                totalActivos++;
                String nombrePaquete = Validar.h(actual.dato.nombre);
        %>
        <article class="card package-card">
            <div class="package-content">
                <div class="package-top">
                    <h2><%= nombrePaquete %></h2>
                    <span class="package-price">$<%= actual.dato.precio %></span>
                </div>

                <p class="package-duration">
                    <strong>Duración:</strong> <%= actual.dato.duracionMinutos %> min
                </p>

                <p class="services-title">Descripción:</p>
                <p style="font-size: 14px; color: #475569; line-height: 1.5;">
                    <%= Validar.h(actual.dato.descripcion) %>
                </p>
            </div>

            <label class="btn-principal btn-select seleccion-paquete">
                <input type="radio"
                       form="form-venta" name="paquete" value="<%= nombrePaquete %>"
                       aria-label="Seleccionar <%= nombrePaquete %>" required>
                <span class="texto-seleccionar">Seleccionar</span>
                <span class="texto-seleccionado">Seleccionado</span>
            </label>
        </article>
        <% } %>
    </section>

    <% if (totalActivos == 0) { %>
    <p class="welcome-header">No hay paquetes activos disponibles.</p>
    <% } %>

    <div class="client-actions acciones-venta">
        <button type="submit" form="form-venta" class="btn-principal"
                <%= totalActivos == 0 ? "disabled" : "" %>>
            Proceder con la venta
        </button>
    </div>
</main>

<dialog id="confirmacion-venta" class="card confirmacion-venta"
        aria-labelledby="titulo-confirmacion">
    <h2 id="titulo-confirmacion">Revisa tu venta</h2>

    <p><strong>Paquete:</strong> <span id="confirmacion-paquete"></span></p>
    <p><strong>Total a cobrar:</strong> <span id="confirmacion-total">—</span></p>
    <p id="nota-tarjeta" role="status"></p>

    <div class="client-actions">
        <button type="button" id="volver-venta" class="btn-logout"
                style="background-color: #475569;" autofocus>
            Volver
        </button>

        <button type="submit" id="confirmar-venta" form="form-venta"
                class="btn-principal" disabled>
            Confirmar venta
        </button>
    </div>
</dialog>

<script>
    const formularioVenta = document.getElementById('form-venta');
    const dialogoVenta = document.getElementById('confirmacion-venta');
    const botonConfirmar = document.getElementById('confirmar-venta');
    const nombrePaquete = document.getElementById('confirmacion-paquete');
    const totalVenta = document.getElementById('confirmacion-total');
    const notaTarjeta = document.getElementById('nota-tarjeta');
    const campoTarjeta = document.getElementById('campo-tarjeta');

    let consultaActual = 0;

    formularioVenta.addEventListener('submit', async function (evento) {
        if (evento.submitter === botonConfirmar && dialogoVenta.open) {
            botonConfirmar.disabled = true;
            return;
        }

        evento.preventDefault();

        const paquete = document.querySelector('input[name="paquete"]:checked');
        if (!paquete) {
            return;
        }

        const consulta = ++consultaActual;
        const url = new URL(formularioVenta.action);
        url.searchParams.set('paquete', paquete.value);
        url.searchParams.set('tarjeta', campoTarjeta.value.trim());

        nombrePaquete.textContent = paquete.value;
        totalVenta.textContent = '—';
        notaTarjeta.classList.remove('aviso-cortesia');
        notaTarjeta.textContent = 'Consultando el total de la venta…';
        botonConfirmar.disabled = true;

        if (!dialogoVenta.open) {
            dialogoVenta.showModal();
        }

        try {
            const respuesta = await fetch(url, {
                cache: 'no-store',
                headers: { Accept: 'application/json' }
            });

            if (!respuesta.ok) {
                throw new Error('No se pudo consultar la venta.');
            }

            const venta = await respuesta.json();

            if (consulta !== consultaActual || !dialogoVenta.open) {
                return;
            }

            totalVenta.textContent = '$' + venta.total.toFixed(2);

            if (venta.cortesia) {
                notaTarjeta.classList.add('aviso-cortesia');
                notaTarjeta.textContent =
                    'Cortesía aplicada: esta es tu quinta compra consecutiva de este paquete.';
            } else if (venta.compra > 0) {
                notaTarjeta.textContent =
                    'Compra ' + venta.compra + ' de ' + venta.meta + ' para la cortesía de este paquete.';
            } else {
                notaTarjeta.textContent = 'Venta sin tarjeta de fidelidad.';
            }

            botonConfirmar.disabled = false;
        } catch {
            if (consulta === consultaActual && dialogoVenta.open) {
                notaTarjeta.textContent =
                    'No se pudo consultar el total. Pulsa Volver e inténtalo de nuevo.';
            }
        }
    });

    document.getElementById('volver-venta').addEventListener('click', function () {
        dialogoVenta.close();
    });

    dialogoVenta.addEventListener('close', function () {
        consultaActual++;
    });
</script>

</body>
</html>