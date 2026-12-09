package mx.edu.utez.integradoraestructuradatos.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.Paquete;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.Servicio;
import mx.edu.utez.integradoraestructuradatos.repository.RepositorioPaquetes;
import mx.edu.utez.integradoraestructuradatos.repository.RepositorioServicios;
import mx.edu.utez.integradoraestructuradatos.repository.RepositorioTarjeta;

import java.io.IOException;
import java.time.LocalDate;
import java.util.Locale;

@WebServlet("/RegistrarVentaServlet")
public class RegistrarVentaServlet extends HttpServlet {
    private static final String PANTALLA_VENTA = "PantallaPrincipal.jsp";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String accion = Validar.texto(req, "accion");

        if (!accion.isEmpty() && !"registrar".equals(accion)) {
            Validar.volver(req, res, PANTALLA_VENTA, "error", "Acción no disponible.");
            return;
        }

        String tarjeta = Validar.texto(req, "tarjeta");
        String cliente = Validar.texto(req, "nombreCliente");
        String placas = Validar.texto(req, "matriculas").toUpperCase(Locale.ROOT);
        Paquete paquete = RepositorioPaquetes.buscar(Validar.texto(req, "paquete"));

        String error = null;

        if (!tarjeta.isEmpty() && !tarjeta.matches(Validar.TARJETA)) {
            error = "La tarjeta debe tener 8 dígitos, solo 0 y 1.";
        } else if (!cliente.matches(Validar.PERSONA)) {
            error = "Nombre del cliente: usa de 3 a 60 caracteres, con letras y espacios.";
        } else if (!placas.matches("[A-Z0-9\\-]{5,10}")) {
            error = "Placas: usa de 5 a 10 caracteres, con letras, números o guiones.";
        } else if (paquete == null || !paquete.activo) {
            error = "Elige un paquete disponible.";
        }

        if (error != null) {
            Validar.volver(req, res, PANTALLA_VENTA, "error", error);
            return;
        }

        if (!tarjeta.isEmpty() && !RepositorioTarjeta.existeTarjeta(tarjeta)) {
            RepositorioTarjeta.registrar(tarjeta);
        }

        String empleado = (String) req.getSession().getAttribute("usuarioLogueado");

        RepositorioServicios.registrar(
                tarjeta, cliente, empleado, placas, paquete.nombre, paquete.precio, LocalDate.now()
        );

        Servicio venta = RepositorioServicios.obtenerTodos().cima.dato;
        String mensaje = "Venta " + venta.folio
                + (venta.gratis ? " registrada: GRATIS por tarjeta." : " registrada: $" + venta.precio);

        Validar.volver(req, res, PANTALLA_VENTA, "ok", mensaje);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
        res.setHeader("Cache-Control", "no-store");
        res.setContentType("application/json;charset=UTF-8");

        String tarjeta = Validar.texto(req, "tarjeta");
        Paquete paquete = RepositorioPaquetes.buscar(Validar.texto(req, "paquete"));

        if (paquete == null || !paquete.activo
                || (!tarjeta.isEmpty() && !tarjeta.matches(Validar.TARJETA))) {
            res.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        int meta = RepositorioTarjeta.COMPRAS_POR_CORTESIA;
        int compra = tarjeta.isEmpty()
                ? 0
                : RepositorioTarjeta.siguienteCompra(tarjeta, paquete.nombre);

        boolean cortesia = compra == meta;
        double total = cortesia ? 0.0 : paquete.precio;

        res.getWriter().write(
                "{\"compra\":" + compra
                        + ",\"meta\":" + meta
                        + ",\"cortesia\":" + cortesia
                        + ",\"total\":" + total + "}"
        );
    }
}