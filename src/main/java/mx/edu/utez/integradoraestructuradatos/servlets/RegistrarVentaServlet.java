package mx.edu.utez.integradoraestructuradatos.servlets;

import mx.edu.utez.integradoraestructuradatos.repository.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/RegistrarVentaServlet")
public class RegistrarVentaServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String pagina = "PantallaPrincipal.jsp";
        if ("deshacer".equals(req.getParameter("accion"))) {
            Servicio s = RepositorioServicios.deshacerUltimo();
            Validar.volver(req, res, pagina, s == null ? "error" : "ok", s == null ? "No hay ventas." : "Se deshizo la venta " + s.folio + ".");
            return;
        }
        String tarjeta = Validar.texto(req, "tarjeta");
        String cliente = Validar.texto(req, "nombreCliente");
        String placas = Validar.texto(req, "matriculas").toUpperCase();
        Paquete paquete = RepositorioPaquetes.buscar(Validar.texto(req, "paquete"));
        String error = null;
        if (!tarjeta.isEmpty() && !tarjeta.matches(Validar.TARJETA)) error = "La tarjeta debe tener 8 digitos, solo 0 y 1.";
        else if (!cliente.matches(Validar.PERSONA)) error = "Nombre del cliente: solo letras, de 3 a 60.";
        else if (!placas.matches("[A-Z0-9\\-]{5,10}")) error = "Placas: 5 a 10 letras, numeros o guiones.";
        else if (paquete == null || !paquete.activo) error = "Elige un paquete disponible.";
        if (error != null) {
            Validar.volver(req, res, pagina, "error", error);
            return;
        }
        if (!tarjeta.isEmpty() && !RepositorioTarjeta.existeTarjeta(tarjeta)) RepositorioTarjeta.registrar(tarjeta);
        String empleado = (String) req.getSession().getAttribute("usuarioLogueado");
        RepositorioServicios.registrar(tarjeta, cliente, empleado, placas, paquete.nombre, paquete.precio, LocalDate.now());
        Servicio venta = RepositorioServicios.obtenerTodos().cima.dato;
        Validar.volver(req, res, pagina, "ok", "Venta " + venta.folio + (venta.gratis ? " registrada: GRATIS por tarjeta." : " registrada: $" + venta.precio));
    }
}
