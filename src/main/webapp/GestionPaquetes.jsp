<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.repository.RepositorioPaquetes" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.ListaDoblePaquetes" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.NodoPaquete" %>
<%@ page import="mx.edu.utez.integradoraestructuradatos.servlets.Validar" %>
<%@ page import="java.net.URLEncoder" %>

<%
    ListaDoblePaquetes lista = RepositorioPaquetes.obtenerTodos();
    int totalPaquetes = 0;

    for (NodoPaquete nodo = lista.cabeza; nodo != null; nodo = nodo.siguiente) {
        totalPaquetes++;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Paquetes</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/paquetes.css">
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
            Cerrar Sesión <i class="bi bi-box-arrow-right" aria-hidden="true"></i>
        </button>
    </nav>
</header>

<div class="aviso-gestion-paquetes">
    <%@ include file="/WEB-INF/mensaje.jspf" %>
</div>

<main class="contenedor">
    <section class="card-formulario">
        <h2>Crear Paquete</h2>

        <form id="form-crear"
              action="${pageContext.request.contextPath}/PaqueteServlet"
              method="post">
            <input type="hidden" name="accion" value="crear">

            <div class="campo">
                <label for="nombre">Nombre del paquete</label>
                <input type="text" id="nombre" name="nombre"
                       minlength="3" maxlength="80"
                       pattern="[\p{L}0-9 ]{3,80}"
                       title="Letras y números"
                       placeholder="Ej. Paquete Premium" required>
            </div>

            <div class="fila-doble">
                <div class="campo">
                    <label for="precio">Precio ($)</label>
                    <input type="number" id="precio" name="precio"
                           step="0.01" min="0.01" max="99999.99"
                           placeholder="Ej. 250" required>
                </div>

                <div class="campo">
                    <label for="duracion">Duración (minutos)</label>
                    <input type="number" id="duracion" name="duracion"
                           min="1" max="999"
                           placeholder="Ej. 45" required>
                </div>
            </div>

            <div class="campo">
                <label for="descripcion">Descripción del paquete</label>
                <textarea id="descripcion" name="descripcion"
                          minlength="5" maxlength="500"
                          placeholder="Ej. Incluye lavado profundo exterior e interior..."
                          required></textarea>
            </div>

            <button type="submit" class="btn-publicar">Publicar Paquete</button>
        </form>
    </section>

    <section class="lista-paquetes">
        <h2>Paquetes (<%= totalPaquetes %>)</h2>

        <div>
            <%
                for (NodoPaquete actual = lista.cabeza; actual != null; actual = actual.siguiente) {
                    String nombre = Validar.h(actual.dato.nombre);
                    String nombreCodificado = URLEncoder.encode(actual.dato.nombre, "UTF-8");
            %>
            <article class="tarjeta-paquete">
                <div class="paquete-header">
                    <div>
                        <h3><%= nombre %> $<%= actual.dato.precio %></h3>
                        <span class="duracion"><%= actual.dato.duracionMinutos %> min</span>
                    </div>

                    <div class="acciones">
                        <form action="${pageContext.request.contextPath}/PaqueteServlet"
                              method="post">
                            <input type="hidden" name="accion" value="estado">
                            <input type="hidden" name="nombre" value="<%= nombre %>">
                            <button type="submit">
                                <%= actual.dato.activo ? "Desactivar" : "Activar" %>
                            </button>
                        </form>

                        <button type="button" title="Editar" aria-label="Editar"
                                data-url="${pageContext.request.contextPath}/EdicionPaquetes.jsp?nombre=<%= nombreCodificado %>"
                                onclick="location.href = this.dataset.url">
                            <i class="bi bi-pencil-square"></i>
                        </button>

                        <button type="button" title="Eliminar" aria-label="Eliminar"
                                data-nombre="<%= nombre %>"
                                onclick="solicitarEliminar(this.dataset.nombre)">
                            <i class="bi bi-trash"></i>
                        </button>
                    </div>
                </div>

                <p style="font-size: 14px; color: #475569; margin-top: 8px;">
                    <%= Validar.h(actual.dato.descripcion) %>
                </p>
            </article>
            <%
                }
            %>
        </div>
    </section>
</main>

<form id="form-eliminar"
      action="${pageContext.request.contextPath}/PaqueteServlet"
      method="post" hidden>
    <input type="hidden" name="accion" value="eliminar">
    <input type="hidden" name="nombre" id="input-eliminar-nombre">
</form>

<div class="alerta-overlay" id="alerta-eliminar">
    <div class="alerta-card">
        <div class="icono-estado peligro">
            <i class="bi bi-trash"></i>
        </div>

        <h3>¿Eliminar paquete?</h3>
        <p>Se eliminará <strong id="texto-eliminar"></strong> de la lista de paquetes.</p>

        <div class="grupo-botones">
            <button type="button" class="btn-secundario"
                    onclick="cerrarAlerta('alerta-eliminar')">
                Cancelar
            </button>

            <button type="button" class="btn-peligro" onclick="confirmarEliminar()">
                Sí, eliminar
            </button>
        </div>
    </div>
</div>

<script>
    function solicitarEliminar(nombre) {
        document.getElementById('input-eliminar-nombre').value = nombre;
        document.getElementById('texto-eliminar').textContent = '"' + nombre + '"';
        document.getElementById('alerta-eliminar').classList.add('activo');
    }

    function cerrarAlerta(id) {
        document.getElementById(id).classList.remove('activo');
    }

    function confirmarEliminar() {
        document.getElementById('form-eliminar').submit();
    }
</script>
</body>
</html>