package mx.edu.utez.integradoraestructuradatos.servlets;

import mx.edu.utez.integradoraestructuradatos.repository.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

public class Validar {
    public static final String TARJETA = "[01]{8}";
    public static final String PERSONA = "[\\p{L} ]{3,60}";

    public static String texto(HttpServletRequest req, String campo) {
        String valor = req.getParameter(campo);
        return valor == null ? "" : valor.trim();
    }

    public static String h(Object valor) {
        return String.valueOf(valor).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
    }

    public static void volver(HttpServletRequest req, HttpServletResponse res, String pagina, String tipo, String mensaje) throws IOException {
        req.getSession().setAttribute(tipo, mensaje);
        res.sendRedirect(req.getContextPath() + "/" + pagina);
    }
}
