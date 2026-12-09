package mx.edu.utez.integradoraestructuradatos.servlets;

import mx.edu.utez.integradoraestructuradatos.repository.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String usuario = Validar.texto(req, "usuario");
        if (!RepositorioUsuarios.validarLogin(usuario, Validar.texto(req, "password"))) {
            Validar.volver(req, res, "index.jsp", "error", "Usuario o contrasena incorrectos.");
            return;
        }
        req.getSession().setAttribute("usuarioLogueado", usuario);
        req.getSession().setAttribute("rol", RepositorioUsuarios.buscar(usuario).rol);
        res.sendRedirect(req.getContextPath() + "/PantallaInicio.jsp");
    }
}
