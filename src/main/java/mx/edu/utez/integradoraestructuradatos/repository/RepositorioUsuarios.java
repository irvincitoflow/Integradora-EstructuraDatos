package mx.edu.utez.integradoraestructuradatos.repository;

import mx.edu.utez.integradoraestructuradatos.estructurasDatos.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.nodos.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.*;
import java.sql.*;
import java.time.LocalDate;

public class RepositorioUsuarios {

    private static final ListaUsuario usuarios = new ListaUsuario();

    static {
        try (Connection c = Conexion.abrir(); ResultSet r = c.createStatement().executeQuery("SELECT * FROM usuarios WHERE activo")) {
            while (r.next()) {
                usuarios.insertar(new Usuario(r.getString("nombre"), r.getString("usuario"), Cifrado.descifrar(r.getString("password_cifrada")), r.getString("rol")));
            }
        } catch (SQLException e) {
            throw new RuntimeException("No se pudo cargar la base de datos", e);
        }
    }

    public static boolean existeUsuario(String usuario) {
        Usuario encontrado = usuarios.buscar(usuario);
        if (encontrado != null) {
            return true;
        } else {
            return false;
        }
    }

    public static void registrar(String usuario, String password) {
        Conexion.ejecutar("INSERT INTO usuarios (nombre,usuario,password_cifrada) VALUES (?,?,?)", usuario, usuario, Cifrado.cifrar(password));
        Usuario nuevo = new Usuario(usuario, usuario, password, "VENDEDOR");
        usuarios.insertar(nuevo);
    }

    public static Usuario buscar(String usuario) {
        return usuarios.buscar(usuario);
    }

    public static ListaUsuario obtenerTodos() {
        return usuarios;
    }

    public static void guardar(String nombre, String usuario, String password, String rol) {
        Usuario u = buscar(usuario);
        if (u == null) {
            Conexion.ejecutar("INSERT INTO usuarios (nombre,usuario,password_cifrada,rol) VALUES (?,?,?,?)", nombre, usuario, Cifrado.cifrar(password), rol);
            usuarios.insertar(new Usuario(nombre, usuario, password, rol));
        } else {
            Conexion.ejecutar("UPDATE usuarios SET nombre=?,password_cifrada=?,rol=? WHERE usuario=?", nombre, Cifrado.cifrar(password), rol, usuario);
            u.nombre = nombre;
            u.contrasena = password;
            u.rol = rol;
        }
    }

    public static boolean validarLogin(String usuario, String password) {
        boolean valido = usuarios.validarLogin(usuario, password);
        return valido;
    }
}