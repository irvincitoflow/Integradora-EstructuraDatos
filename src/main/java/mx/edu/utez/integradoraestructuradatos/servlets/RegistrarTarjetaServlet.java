package mx.edu.utez.integradoraestructuradatos.servlets;

import mx.edu.utez.integradoraestructuradatos.repository.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet(name = "RegistrarTarjetaServlet", urlPatterns = {"/registrarTarjeta"})
public class RegistrarTarjetaServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String numero = Validar.texto(req, "numeroBinario");
        if (!numero.matches(Validar.TARJETA)) Validar.volver(req, res, "NuevaTarjeta.jsp", "error", "La tarjeta debe tener 8 digitos, solo 0 y 1.");
        else if (RepositorioTarjeta.existeTarjeta(numero)) Validar.volver(req, res, "NuevaTarjeta.jsp", "error", "Esa tarjeta ya esta registrada.");
        else {
            RepositorioTarjeta.registrar(numero);
            Validar.volver(req, res, "NuevaTarjeta.jsp", "ok", "Tarjeta " + numero + " registrada.");
        }
    }
}
