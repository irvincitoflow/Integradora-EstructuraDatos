package mx.edu.utez.integradoraestructuradatos.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import mx.edu.utez.integradoraestructuradatos.repository.RepositorioPaquetes;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/PaqueteServlet")
public class PaqueteServlet extends HttpServlet {
    private static final String GESTION = "GestionPaquetes.jsp";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String accion = Validar.texto(req, "accion");
        String nombre = Validar.texto(req, "nombre");

        try {
            String error = switch (accion) {
                case "crear", "editar" -> guardar(req, accion, nombre);
                case "eliminar" -> eliminar(nombre);
                case "estado" -> cambiarEstado(nombre);
                default -> "Acción no válida.";
            };

            if (error != null) {
                Validar.volver(req, res, GESTION, "error", error);
                return;
            }

            String mensajeExito;

            if ("crear".equals(accion)) {
                mensajeExito = "Paquete publicado correctamente.";
            } else if ("editar".equals(accion)) {
                mensajeExito = "Paquete actualizado correctamente.";
            } else if ("eliminar".equals(accion)) {
                mensajeExito = "Paquete eliminado correctamente.";
            } else {
                mensajeExito = "Estado del paquete actualizado.";
            }

            Validar.volver(req, res, GESTION, "ok", mensajeExito);
        } catch (RuntimeException e) {
            if (e.getCause() instanceof SQLException sql && sql.getErrorCode() == 1062) {
                Validar.volver(req, res, GESTION, "error", "Ese nombre ya está registrado.");
                return;
            }
            throw e;
        }
    }

    private String guardar(HttpServletRequest req, String accion, String nombre) {
        String descripcion = Validar.texto(req, "descripcion");
        String precio = Validar.texto(req, "precio");
        String duracion = Validar.texto(req, "duracion");

        if (!nombre.matches("[\\p{L}0-9 ]{3,80}")) {
            return "Nombre: usa de 3 a 80 caracteres, con letras, números y espacios.";
        }
        if (descripcion.length() < 5 || descripcion.length() > 500) {
            return "Descripción: usa de 5 a 500 caracteres.";
        }
        if (!precio.matches("\\d{1,5}(\\.\\d{1,2})?") || Double.parseDouble(precio) <= 0) {
            return "Precio no válido.";
        }
        if (!duracion.matches("\\d{1,3}") || Integer.parseInt(duracion) <= 0) {
            return "Duración no válida.";
        }

        double precioPaquete = Double.parseDouble(precio);
        int minutos = Integer.parseInt(duracion);

        if ("crear".equals(accion)) {
            if (RepositorioPaquetes.existePaquete(nombre)) {
                return "Ese paquete ya existe.";
            }

            RepositorioPaquetes.registrar(nombre, descripcion, precioPaquete, minutos);
            return null;
        }

        String nombreOriginal = Validar.texto(req, "nombreOriginal");

        if (!RepositorioPaquetes.existePaquete(nombreOriginal)) {
            return "El paquete original no existe.";
        }
        if (!nombre.equals(nombreOriginal) && RepositorioPaquetes.existePaquete(nombre)) {
            return "Ese nombre ya está registrado.";
        }

        return RepositorioPaquetes.actualizar(nombreOriginal, nombre, descripcion, precioPaquete, minutos)
                ? null : "El paquete original no existe.";
    }

    private String eliminar(String nombre) {
        if (!RepositorioPaquetes.existePaquete(nombre)) {
            return "El paquete no existe.";
        }

        return RepositorioPaquetes.eliminar(nombre) ? null : "El paquete no existe.";
    }

    private String cambiarEstado(String nombre) {
        if (!RepositorioPaquetes.existePaquete(nombre)) {
            return "El paquete no existe.";
        }

        RepositorioPaquetes.cambiarEstado(nombre);
        return null;
    }
}