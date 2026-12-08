package mx.edu.utez.integradoraestructuradatos.repository;

import mx.edu.utez.integradoraestructuradatos.estructurasDatos.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.*;
import java.sql.*;
import java.time.LocalDate;

public class RepositorioPaquetes {

    private static ListaDoblePaquetes paquetes = new ListaDoblePaquetes();

    static {
        try (Connection c = Conexion.abrir(); ResultSet r = c.createStatement().executeQuery("SELECT * FROM paquetes")) {
            while (r.next()) {
                Paquete p = new Paquete(r.getString("nombre"), r.getString("descripcion"), r.getDouble("precio"), r.getInt("duracion_minutos"));
                p.activo = r.getBoolean("activo");
                paquetes.insertar(p);
            }
        } catch (SQLException e) {
            throw new RuntimeException("No se pudo cargar la base de datos", e);
        }
    }

    public static boolean existePaquete(String nombre) {
        Paquete encontrado = paquetes.buscar(nombre);
        if (encontrado != null) {
            return true;
        } else {
            return false;
        }
    }

    public static void registrar(String nombre, String descripcion, double precio, int duracionMinutos) {
        Conexion.ejecutar("INSERT INTO paquetes (nombre,descripcion,precio,duracion_minutos) VALUES (?,?,?,?)", nombre, descripcion, precio, duracionMinutos);
        Paquete nuevo = new Paquete(nombre, descripcion, precio, duracionMinutos);
        paquetes.insertar(nuevo);
    }

    public static Paquete buscar(String nombre) {
        return paquetes.buscar(nombre);
    }

    public static boolean actualizar(String nombreOriginal, String nuevoNombre, String nuevaDescripcion, double nuevoPrecio, int nuevaDuracion) {
        Conexion.ejecutar("UPDATE paquetes SET nombre=?,descripcion=?,precio=?,duracion_minutos=? WHERE nombre=?", nuevoNombre, nuevaDescripcion, nuevoPrecio, nuevaDuracion, nombreOriginal);
        return paquetes.actualizar(nombreOriginal, nuevoNombre, nuevaDescripcion, nuevoPrecio, nuevaDuracion);
    }

    public static boolean eliminar(String nombre) {
        Conexion.ejecutar("DELETE FROM paquetes WHERE nombre=?", nombre);
        return paquetes.eliminar(nombre);
    }

    public static void cambiarEstado(String nombre) {
        Paquete p = buscar(nombre);
        Conexion.ejecutar("UPDATE paquetes SET activo=? WHERE nombre=?", !p.activo, nombre);
        p.activo = !p.activo;
    }

    public static ListaDoblePaquetes obtenerTodos() {
        return paquetes;
    }
}