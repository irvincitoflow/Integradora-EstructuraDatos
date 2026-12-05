package mx.edu.utez.integradoraestructuradatos.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import mx.edu.utez.integradoraestructuradatos.repository.RepositorioTarjeta;

import java.io.IOException;

@WebServlet(name = "RegistrarTarjetaServlet", urlPatterns = {"/registrarTarjeta"})
public class RegistrarTarjetaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("NuevaTarjeta.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String numeroBinario = request.getParameter("numeroBinario");
        if (numeroBinario != null) {
            numeroBinario = numeroBinario.trim();
        }

        if (!RepositorioTarjeta.esBinarioValido(numeroBinario)) {
            request.setAttribute("mensajeError", "Error: Debe ingresar exactamente 8 dígitos compuestos solo por 0 y 1.");
            request.getRequestDispatcher("NuevaTarjeta.jsp").forward(request, response);
            return;
        }

        if (RepositorioTarjeta.existeTarjeta(numeroBinario)) {
            request.setAttribute("mensajeError", "La tarjeta " + numeroBinario + " ya se encuentra registrada.");
            request.getRequestDispatcher("NuevaTarjeta.jsp").forward(request, response);
            return;
        }

        RepositorioTarjeta.registrar(numeroBinario);
        request.setAttribute("mensajeExito", "Tarjeta " + numeroBinario + " registrada correctamente.");
        request.getRequestDispatcher("NuevaTarjeta.jsp").forward(request, response);
    }
}