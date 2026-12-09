package mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda;

public class Usuario {
    public String nombre;
    public String usuario;
    public String contrasena;
    public String rol;

    public Usuario(String nombre, String usuario, String contrasena, String rol) {
        this.nombre = nombre;
        this.usuario = usuario;
        this.contrasena = contrasena;
        this.rol = rol;
    }
}
