package mx.edu.utez.integradoraestructuradatos.servlets;

import mx.edu.utez.integradoraestructuradatos.repository.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/PaqueteServlet")
public class PaqueteServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String accion = Validar.texto(req, "accion");
        String nombre = Validar.texto(req, "nombre");
        boolean existe = RepositorioPaquetes.existePaquete(nombre);
        String error = null;
        if (accion.equals("eliminar") || accion.equals("estado")) {
            if (!existe) error = "El paquete no existe.";
            else if (accion.equals("eliminar")) RepositorioPaquetes.eliminar(nombre);
            else RepositorioPaquetes.cambiarEstado(nombre);
        } else {
            String descripcion = Validar.texto(req, "descripcion");
            String precio = Validar.texto(req, "precio");
            String duracion = Validar.texto(req, "duracion");
            if (!nombre.matches("[\\p{L}0-9 ]{3,80}")) error = "Nombre: letras y numeros, de 3 a 80.";
            else if (descripcion.length() < 5 || descripcion.length() > 500) error = "Descripcion: de 5 a 500 caracteres.";
            else if (!precio.matches("\\d{1,5}(\\.\\d{1,2})?") || Double.parseDouble(precio) <= 0) error = "Precio no valido.";
            else if (!duracion.matches("\\d{1,3}") || Integer.parseInt(duracion) <= 0) error = "Duracion no valida.";
            else if (accion.equals("crear") && existe) error = "Ese paquete ya existe.";
            else if (accion.equals("crear")) RepositorioPaquetes.registrar(nombre, descripcion, Double.parseDouble(precio), Integer.parseInt(duracion));
            else if (!existe) error = "El paquete no existe.";
            else RepositorioPaquetes.actualizar(nombre, nombre, descripcion, Double.parseDouble(precio), Integer.parseInt(duracion));
        }
        Validar.volver(req, res, "GestionPaquetes.jsp", error == null ? "ok" : "error", error == null ? "Cambios guardados." : error);
    }
}
