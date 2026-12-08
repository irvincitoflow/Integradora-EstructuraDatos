package mx.edu.utez.integradoraestructuradatos.servlets;

import mx.edu.utez.integradoraestructuradatos.repository.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/UsuarioServlet")
public class UsuarioServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String nombre = Validar.texto(req, "nombre");
        String usuario = Validar.texto(req, "usuario");
        String password = Validar.texto(req, "password");
        String rol = Validar.texto(req, "rol");
        boolean nuevo = "crear".equals(req.getParameter("accion"));
        String error = null;
        if (!nombre.matches(Validar.PERSONA)) error = "Nombre: solo letras, de 3 a 60.";
        else if (!usuario.matches("[A-Za-z0-9_]{3,20}")) error = "Usuario: 3 a 20 letras, numeros o guion bajo.";
        else if (!password.matches("[!-~]{4,20}")) error = "Contrasena: 4 a 20 caracteres sin espacios ni acentos.";
        else if (!rol.matches("ADMINISTRADOR|VENDEDOR")) error = "Rol no valido.";
        else if (nuevo && RepositorioUsuarios.buscar(usuario) != null) error = "Ese usuario ya existe.";
        else if (!nuevo && RepositorioUsuarios.buscar(usuario) == null) error = "El usuario no existe.";
        else if (usuario.equals(req.getSession().getAttribute("usuarioLogueado")) && !rol.equals("ADMINISTRADOR")) error = "No puedes quitarte el rol de administrador.";
        if (error != null) {
            Validar.volver(req, res, "Usuarios.jsp", "error", error);
            return;
        }
        RepositorioUsuarios.guardar(nombre, usuario, password, rol);
        Validar.volver(req, res, "Usuarios.jsp", "ok", "Usuario guardado.");
    }
}
