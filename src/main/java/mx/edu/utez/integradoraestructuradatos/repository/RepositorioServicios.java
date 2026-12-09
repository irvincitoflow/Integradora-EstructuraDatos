package mx.edu.utez.integradoraestructuradatos.repository;

import mx.edu.utez.integradoraestructuradatos.estructurasDatos.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.*;
import java.sql.*;
import java.time.LocalDate;

public class RepositorioServicios {

    private static PilaServicio historial = new PilaServicio();

    static {
        Conexion.ejecutar("ALTER TABLE servicios MODIFY numero_tarjeta CHAR(8) NULL");
        try (Connection c = Conexion.abrir(); ResultSet r = c.createStatement().executeQuery("SELECT * FROM servicios ORDER BY id")) {
            while (r.next()) {
                Servicio s = new Servicio(r.getString("numero_tarjeta"), r.getString("nombre_cliente"), r.getString("nombre_empleado"), r.getString("matriculas"), r.getString("paquete"), r.getDouble("precio"), r.getDate("fecha").toLocalDate());
                s.gratis = r.getBoolean("gratis");
                s.folio = r.getLong("id");
                s.hora = r.getTimestamp("creado_en").toLocalDateTime().toLocalTime().toString();
                if (s.numeroTarjeta == null) {
                    s.numeroTarjeta = "";
                }
                historial.apilar(s);
            }
        } catch (SQLException e) {
            throw new RuntimeException("No se pudo cargar la base de datos", e);
        }
    }

    public static void registrar(String numeroTarjeta, String nombreCliente, String nombreEmpleado, String matriculas, String paquete, double precio, LocalDate fecha) {
        boolean gratis = !numeroTarjeta.isEmpty() && RepositorioTarjeta.acumular(numeroTarjeta, paquete);
        precio = gratis ? 0 : RepositorioPaquetes.buscar(paquete).precio;
        long folio = Conexion.ejecutar("INSERT INTO servicios (numero_tarjeta,nombre_cliente,nombre_empleado,matriculas,paquete,precio,gratis,fecha) VALUES (?,?,?,?,?,?,?,?)", numeroTarjeta.isEmpty() ? null : numeroTarjeta, nombreCliente, nombreEmpleado, matriculas, paquete, precio, gratis, fecha.toString());
        Servicio nuevo = new Servicio(numeroTarjeta, nombreCliente, nombreEmpleado, matriculas, paquete, precio, fecha);
        nuevo.gratis = gratis;
        nuevo.folio = folio;
        nuevo.hora = java.time.LocalTime.now().withNano(0).toString();
        historial.apilar(nuevo);
    }

    public static Servicio deshacerUltimo() {
        if (!historial.estaVacia()) {
            Conexion.ejecutar("DELETE FROM servicios ORDER BY id DESC LIMIT 1");
        }
        Servicio quitado = historial.desapilar();
        if (quitado != null && !quitado.numeroTarjeta.isEmpty()) {
            RepositorioTarjeta.recalcular(quitado.numeroTarjeta, historial.filtrarPorTarjeta(quitado.numeroTarjeta));
        }
        return quitado;
    }

    public static PilaServicio obtenerTodos() {
        return historial;
    }

    public static PilaServicio obtenerPorTarjeta(String numeroTarjeta) {
        return historial.filtrarPorTarjeta(numeroTarjeta);
    }

    public static int contarServiciosTarjeta(String numeroTarjeta) {
        Tarjeta t = RepositorioTarjeta.buscar(numeroTarjeta);
        return t == null ? 0 : t.contador;
    }

    public static final int SERVICIOS_PARA_GRATIS = 5;

    public static int contadorCiclo(String numeroTarjeta) {
        return historial.contarPorTarjeta(numeroTarjeta) % SERVICIOS_PARA_GRATIS;
    }

    public static boolean esServicioGratis(String numeroTarjeta) {
        return contadorCiclo(numeroTarjeta) == SERVICIOS_PARA_GRATIS - 1;
    }

    public static double obtenerTotalIngresos() {
        return historial.calcularTotalIngresos();
    }
}