package mx.edu.utez.integradoraestructuradatos.servlets;

import mx.edu.utez.integradoraestructuradatos.repository.*;
import mx.edu.utez.integradoraestructuradatos.estructurasDatos.tda.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

@WebFilter("/*")
public class Filtro implements Filter {
    @Override
    public void doFilter(ServletRequest a, ServletResponse b, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) a;
        HttpServletResponse res = (HttpServletResponse) b;
        req.setCharacterEncoding("UTF-8");
        String ruta = req.getServletPath();
        boolean libre = ruta.equals("/") || ruta.equals("/index.jsp") || ruta.equals("/LoginServlet") || ruta.startsWith("/css/") || ruta.startsWith("/assets/");
        HttpSession s = req.getSession(false);
        if (!libre && (s == null || s.getAttribute("usuarioLogueado") == null)) {
            res.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }
        boolean soloAdmin = ruta.matches("/(Usuarios\\.jsp|Reportes\\.jsp|GestionPaquetes\\.jsp|EdicionPaquetes\\.jsp|paquetes\\.jsp|UsuarioServlet|PaqueteServlet)");
        if (soloAdmin && !"ADMINISTRADOR".equals(s.getAttribute("rol"))) {
            Validar.volver(req, res, "PantallaInicio.jsp", "error", "No tienes permiso para esa seccion.");
            return;
        }
        try {
            chain.doFilter(req, res);
        } catch (Exception e) {
            e.printStackTrace();
            Validar.volver(req, res, libre ? "index.jsp" : "PantallaInicio.jsp", "error", "No se pudo completar la accion. Revisa los datos e intenta de nuevo.");
        }
    }
}
