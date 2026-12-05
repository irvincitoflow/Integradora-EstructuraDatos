<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Crear Cuenta - Car Wash</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/login.css">
</head>
<body>

<main class="login-wrapper">
    <section class="login-panel">
        <div class="login-box">
            <div class="logo-container">
                <img src="${pageContext.request.contextPath}/assets/img/LogoCarwash.png" alt="Logo Car Wash Blanco" class="logo-img">
            </div>

            <h1>Crear Cuenta</h1>

            <% if ("vacios".equals(request.getParameter("error"))) { %>
            <p style="color: red;">Debes llenar todos los campos.</p>
            <% } %>

            <form action="${pageContext.request.contextPath}/RegistroServlet" method="post" class="login-form">
                <div class="form-group">
                    <label for="usuario">Nombre de usuario</label>
                    <input type="text" id="usuario" name="usuario" required autocomplete="username">
                </div>

                <div class="form-group">
                    <label for="password">Contraseña</label>
                    <input type="password" id="password" name="password" required autocomplete="new-password">
                </div>

                <button type="submit" class="btn-login">Crear Cuenta</button>
            </form>

            <div class="login-links">
                <p class="register-text">
                    ¿Ya tienes cuenta? <a href="${pageContext.request.contextPath}/index.jsp" class="register-link">Inicia sesión aquí</a>
                </p>
            </div>
        </div>
    </section>
    <section class="welcome-panel">
        <div class="welcome-content">
            <img src="${pageContext.request.contextPath}/assets/img/LogoCarW.png" alt="Logo Car Wash Oscuro" class="welcome-logo">
            <h2>¡Bienvenido a tu Car Wash!</h2>
            <p>La forma más rápida de mantener tu auto impecable</p>
        </div>
    </section>
</main>

</body>
</html>