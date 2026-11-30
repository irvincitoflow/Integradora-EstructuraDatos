package mx.edu.utez.integradoraestructuradatos.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import mx.edu.utez.integradoraestructuradatos.repository.RepositorioUsuarios;

import java.io.IOException;

@WebServlet("/RegistroServlet")
public class RegistroServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String usuario = request.getParameter("usuario");
        String password = request.getParameter("password");

        if (usuario == null || usuario.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/Registro.jsp?error=vacios");
            return;
        }

        usuario = usuario.trim();

        synchronized (RepositorioUsuarios.class) {
            if (RepositorioUsuarios.existeUsuario(usuario)) {
                response.sendRedirect(request.getContextPath() + "/index.jsp?aviso=ya_existe");
                return;
            }
            RepositorioUsuarios.registrar(usuario, password);
        }

        response.sendRedirect(request.getContextPath() + "/index.jsp?aviso=registrado");
    }
}