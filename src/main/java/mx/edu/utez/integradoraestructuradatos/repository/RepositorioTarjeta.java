package mx.edu.utez.integradoraestructuradatos.repository;

import mx.edu.utez.integradoraestructuradatos.estructurasDatos.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.*;
import java.sql.*;
import java.time.LocalDate;

public class RepositorioTarjeta {
    public static final int COMPRAS_POR_CORTESIA = 5;
    private static ListaTarjeta tarjetas = new ListaTarjeta();

    static {
        try (Connection c = Conexion.abrir(); ResultSet r = c.createStatement().executeQuery("SELECT * FROM tarjetas")) {
            while (r.next()) {
                Tarjeta t = new Tarjeta(r.getString("numero_binario"));
                t.paquete = r.getString("paquete");
                t.contador = r.getInt("contador");
                tarjetas.insertar(t);
            }
        } catch (SQLException e) {
            throw new RuntimeException("No se pudo cargar la base de datos", e);
        }
    }

    public static boolean existeTarjeta(String numeroBinario) {
        Tarjeta encontrada = tarjetas.busquedaBinaria(numeroBinario);
        return encontrada != null;
    }

    public static boolean esBinarioValido(String numeroBinario) {
        if (numeroBinario == null) {
            return false;
        }
        if (numeroBinario.length() != 8) {
            return false;
        }
        int i = 0;
        while (i < numeroBinario.length()) {
            char c = numeroBinario.charAt(i);
            if (c != '0' && c != '1') {
                return false;
            }
            i = i + 1;
        }
        return true;
    }

    public static void registrar(String numeroBinario) {
        Conexion.ejecutar("INSERT INTO tarjetas (numero_binario) VALUES (?)", numeroBinario);
        Tarjeta nueva = new Tarjeta(numeroBinario);
        tarjetas.insertar(nueva);
    }

    public static boolean eliminar(String numeroBinario) {
        Conexion.ejecutar("DELETE FROM tarjetas WHERE numero_binario=?", numeroBinario);
        return tarjetas.eliminar(numeroBinario);
    }

    public static Tarjeta buscar(String numeroBinario) {
        return tarjetas.busquedaBinaria(numeroBinario);
    }

    public static synchronized int siguienteCompra(String numeroBinario, String paquete) {
        Tarjeta tarjeta = buscar(numeroBinario);
        return tarjeta != null && paquete.equals(tarjeta.paquete)
                ? tarjeta.contador + 1
                : 1;
    }

    public static synchronized boolean acumular(String numeroBinario, String paquete) {
        Tarjeta tarjeta = buscar(numeroBinario);
        int compra = siguienteCompra(numeroBinario, paquete);
        boolean gratis = compra == COMPRAS_POR_CORTESIA;
        int contador = gratis ? 0 : compra;

        Conexion.ejecutar(
                "UPDATE tarjetas SET paquete=?,contador=? WHERE numero_binario=?",
                paquete, contador, numeroBinario
        );

        tarjeta.paquete = paquete;
        tarjeta.contador = contador;
        return gratis;
    }

    public static void recalcular(String numeroBinario, PilaServicio ventas) {
        Tarjeta t = buscar(numeroBinario);
        t.paquete = ventas.estaVacia() ? null : ventas.cima.dato.paquete;
        int seguidas = 0;
        NodoServicio actual = ventas.cima;
        while (actual != null && actual.dato.paquete.equals(t.paquete)) {
            seguidas = seguidas + 1;
            actual = actual.siguiente;
        }
        t.contador = seguidas % 5;
        Conexion.ejecutar("UPDATE tarjetas SET paquete=?,contador=? WHERE numero_binario=?", t.paquete, t.contador, numeroBinario);
    }

    public static ListaTarjeta obtenerTodas() {
        return tarjetas;
    }
}