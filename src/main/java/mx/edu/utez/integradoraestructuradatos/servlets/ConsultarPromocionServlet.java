package mx.edu.utez.integradoraestructuradatos.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import mx.edu.utez.integradoraestructuradatos.repository.RepositorioServicios;
import mx.edu.utez.integradoraestructuradatos.repository.RepositorioTarjeta;

import java.io.IOException;

@WebServlet("/ConsultarPromocionServlet")
public class ConsultarPromocionServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String tarjeta = request.getParameter("tarjeta");
        boolean gratis = false;
        int servicios = 0;

        if (tarjeta != null) {
            tarjeta = tarjeta.trim();
            if (RepositorioTarjeta.esBinarioValido(tarjeta)) {
                servicios = RepositorioServicios.contadorCiclo(tarjeta);
                gratis = RepositorioServicios.esServicioGratis(tarjeta);
            }
        }

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write("{\"gratis\":" + gratis + ",\"servicios\":" + servicios + "}");
    }
}
