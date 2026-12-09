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
</head>

<body>

<header class="navbar">
    <div class="user-info">
        <i class="bi bi-person-circle avatar-icon"></i>
        <span><%= Validar.h(session.getAttribute("usuarioLogueado")) %></span>
    </div>

    <div style="display: flex; gap: 10px;">
        <button type="button" class="btn-logout" style="background-color: #475569;"
                onclick="location.href='${pageContext.request.contextPath}/PantallaInicio.jsp'">
            Inicio
        </button>

        <button type="button" class="btn-logout"
                onclick="location.href='${pageContext.request.contextPath}/Logout.jsp'">
            Cerrar Sesión <i class="bi bi-box-arrow-right"></i>
        </button>
    </div>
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
                       title="Usa letras, números y espacios"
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
                           step="1" min="1" max="999"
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
            <% } %>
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
            <button type="button" class="btn-secundario" onclick="cerrarAlerta()">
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

    function cerrarAlerta() {
        document.getElementById('alerta-eliminar').classList.remove('activo');
    }

    function confirmarEliminar() {
        document.getElementById('form-eliminar').submit();
    }
</script>

</body>
</html>