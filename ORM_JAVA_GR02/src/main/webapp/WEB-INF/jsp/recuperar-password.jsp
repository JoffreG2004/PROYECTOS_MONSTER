<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Monster Enterprise | Recuperar contraseña</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/bootstrap/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/bootstrap-icons/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/sweetalert2/sweetalert2.min.css">
    <style>
        :root { --primary: #073a40; --gold: #a69076; --light: #f2f2f2; }
        * { box-sizing: border-box; }
        body { color: var(--light); font-family: "Segoe UI Variable", "Segoe UI", Arial, sans-serif; min-height: 100vh; }
        .login-page {
            background:
                radial-gradient(circle at 50% 42%, rgba(242, 242, 242, 0.12), transparent 24%),
                linear-gradient(90deg, rgba(32, 37, 38, 0.92), rgba(7, 58, 64, 0.95));
            display: flex; flex-direction: column; min-height: 100vh; position: relative;
        }
        .login-stage { align-items: center; display: flex; flex: 1; justify-content: center; padding: 34px 16px; }
        .login-card {
            background: linear-gradient(135deg, rgba(242, 242, 242, 0.24), rgba(7, 58, 64, 0.16)), rgba(6, 50, 59, 0.58);
            border: 1px solid rgba(214, 234, 232, 0.58); border-radius: 8px;
            box-shadow: 0 28px 90px rgba(0, 0, 0, 0.40); max-width: 540px; overflow: hidden; width: 100%;
        }
        .card-top { background: rgba(7, 58, 64, 0.38); border-bottom: 1px solid rgba(242, 242, 242, 0.16); padding: 34px 44px 24px; }
        .card-body { padding: 28px 44px 34px; }
        .card-brand { margin-bottom: 28px; text-align: center; }
        .card-logo { height: 64px; margin-bottom: 14px; object-fit: contain; width: 64px; }
        .card-brand h1 { color: #ffffff; font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif; font-size: 28px; font-weight: 850; letter-spacing: 0.16em; margin-bottom: 8px; }
        .card-brand span { color: var(--gold); font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif; font-size: 13px; letter-spacing: 0.22em; text-transform: uppercase; }
        .welcome-text { color: rgba(242, 242, 242, 0.78); line-height: 1.6; margin: 0; text-align: center; }
        .security-note { align-items: flex-start; background: rgba(242, 242, 242, 0.08); border: 1px solid rgba(242, 242, 242, 0.16); border-radius: 8px; color: rgba(242, 242, 242, 0.72); display: flex; gap: 12px; font-size: 13px; line-height: 1.5; margin-bottom: 22px; padding: 12px 14px; }
        .security-note i { color: var(--gold); font-size: 18px; margin-top: 1px; }
        .form-label { color: #ffffff; font-size: 14px; font-weight: 700; margin-bottom: 8px; }
        .input-group { background: rgba(242, 242, 242, 0.08); border: 1px solid rgba(242, 242, 242, 0.26); border-radius: 8px; overflow: hidden; }
        .input-group-text { background: transparent; border: 0; color: rgba(242, 242, 242, 0.82); justify-content: center; min-width: 54px; }
        .form-control { background: transparent; border: 0; color: #ffffff; height: 52px; }
        .form-control:focus { background: transparent; box-shadow: none; color: #ffffff; }
        .form-control::placeholder { color: rgba(242, 242, 242, 0.58); }
        .login-button { background: var(--primary); border: 1px solid rgba(37, 215, 210, 0.28); border-radius: 8px; color: #ffffff; font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif; font-weight: 850; height: 54px; width: 100%; }
        .back-link { color: var(--gold); display: inline-block; font-weight: 800; margin-top: 18px; text-decoration: none; }
        .back-link:hover { color: #ffffff; text-decoration: underline; }
    </style>
</head>
<body>
<main class="login-page">
    <section class="login-stage">
        <section class="login-card">
            <div class="card-top">
                <div class="card-brand">
                    <img class="card-logo" src="${pageContext.request.contextPath}/img/monster-logo.png" alt="Monster">
                    <h1>RECUPERAR</h1>
                    <span>Segundo factor por correo</span>
                </div>
                <p class="welcome-text">Usaremos tu correo personal de recuperación para enviarte un enlace temporal.</p>
            </div>
            <div class="card-body">
                <div class="security-note">
                    <i class="bi bi-shield-lock"></i>
                    <span>Por seguridad no mostraremos si el correo existe o no. Si está registrado, recibirás instrucciones.</span>
                </div>
                <form action="${pageContext.request.contextPath}/recuperar-password" method="post" autocomplete="off">
                    <div class="form-group">
                        <label for="correoRecuperacion" class="form-label">Correo de recuperación</label>
                        <div class="input-group">
                            <div class="input-group-prepend">
                                <span class="input-group-text"><i class="bi bi-envelope-at"></i></span>
                            </div>
                            <input type="email" class="form-control" id="correoRecuperacion" name="correoRecuperacion"
                                   placeholder="tu-correo@gmail.com" required autofocus>
                        </div>
                    </div>
                    <button type="submit" class="btn login-button mt-4">Enviar enlace</button>
                </form>
                <a class="back-link" href="${pageContext.request.contextPath}/login">Volver al inicio de sesión</a>
            </div>
        </section>
    </section>
</main>
<script src="${pageContext.request.contextPath}/lib/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/lib/sweetalert2/sweetalert2.all.min.js"></script>
<% if (request.getAttribute("mensaje") != null) { %>
<script>
    Swal.fire({
        icon: "success",
        title: "Revisa tu correo",
        text: "<%= request.getAttribute("mensaje") %>",
        confirmButtonColor: "#073a40"
    });
</script>
<% } %>
<% if (request.getAttribute("error") != null) { %>
<script>
    Swal.fire({
        icon: "warning",
        title: "Demasiados intentos",
        text: "<%= request.getAttribute("error") %>",
        confirmButtonColor: "#073a40"
    });
</script>
<% } %>
</body>
</html>
