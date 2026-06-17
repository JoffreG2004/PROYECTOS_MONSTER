<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Monster Enterprise | Restablecer contraseña</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/bootstrap/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/bootstrap-icons/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/sweetalert2/sweetalert2.min.css">
    <style>
        :root { --primary: #073a40; --gold: #a69076; --light: #f2f2f2; }
        * { box-sizing: border-box; }
        body { color: var(--light); font-family: "Segoe UI Variable", "Segoe UI", Arial, sans-serif; min-height: 100vh; }
        .login-page { background: radial-gradient(circle at 50% 42%, rgba(242, 242, 242, 0.12), transparent 24%), linear-gradient(90deg, rgba(32, 37, 38, 0.92), rgba(7, 58, 64, 0.95)); display: flex; min-height: 100vh; }
        .login-stage { align-items: center; display: flex; flex: 1; justify-content: center; padding: 34px 16px; }
        .login-card { background: linear-gradient(135deg, rgba(242, 242, 242, 0.24), rgba(7, 58, 64, 0.16)), rgba(6, 50, 59, 0.58); border: 1px solid rgba(214, 234, 232, 0.58); border-radius: 8px; box-shadow: 0 28px 90px rgba(0, 0, 0, 0.40); max-width: 540px; overflow: hidden; width: 100%; }
        .card-top { background: rgba(7, 58, 64, 0.38); border-bottom: 1px solid rgba(242, 242, 242, 0.16); padding: 34px 44px 24px; }
        .card-body { padding: 28px 44px 34px; }
        .card-brand { margin-bottom: 28px; text-align: center; }
        .card-logo { height: 64px; margin-bottom: 14px; object-fit: contain; width: 64px; }
        .card-brand h1 { color: #ffffff; font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif; font-size: 28px; font-weight: 850; letter-spacing: 0.16em; margin-bottom: 8px; }
        .card-brand span { color: var(--gold); font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif; font-size: 13px; letter-spacing: 0.22em; text-transform: uppercase; }
        .form-label { color: #ffffff; font-size: 14px; font-weight: 700; margin-bottom: 8px; }
        .input-group { background: rgba(242, 242, 242, 0.08); border: 1px solid rgba(242, 242, 242, 0.26); border-radius: 8px; overflow: hidden; }
        .input-group-text { background: transparent; border: 0; color: rgba(242, 242, 242, 0.82); justify-content: center; min-width: 54px; }
        .form-control { background: transparent; border: 0; color: #ffffff; height: 52px; }
        .form-control:focus { background: transparent; box-shadow: none; color: #ffffff; }
        .form-control::placeholder { color: rgba(242, 242, 242, 0.58); }
        .login-button { background: var(--primary); border: 1px solid rgba(37, 215, 210, 0.28); border-radius: 8px; color: #ffffff; font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif; font-weight: 850; height: 54px; width: 100%; }
        .back-link { color: var(--gold); display: inline-block; font-weight: 800; margin-top: 18px; text-decoration: none; }
        .back-link:hover { color: #ffffff; text-decoration: underline; }
        .invalid-box { color: rgba(242, 242, 242, 0.82); line-height: 1.6; text-align: center; }
        .security-note { align-items: flex-start; background: rgba(242, 242, 242, 0.08); border: 1px solid rgba(242, 242, 242, 0.16); border-radius: 8px; color: rgba(242, 242, 242, 0.72); display: flex; gap: 12px; font-size: 13px; line-height: 1.5; margin-bottom: 22px; padding: 12px 14px; }
        .security-note i { color: var(--gold); font-size: 18px; margin-top: 1px; }
        .password-hint { color: rgba(242, 242, 242, 0.72); display: block; font-size: 12px; line-height: 1.45; margin-top: 8px; }
    </style>
</head>
<body>
<main class="login-page">
    <section class="login-stage">
        <section class="login-card">
            <div class="card-top">
                <div class="card-brand">
                    <img class="card-logo" src="${pageContext.request.contextPath}/img/monster-logo.png" alt="Monster">
                    <h1>NUEVA CLAVE</h1>
                    <span>Restablecimiento seguro</span>
                </div>
            </div>

            <div class="card-body">
            <% if (Boolean.TRUE.equals(request.getAttribute("tokenValido"))) { %>
            <div class="security-note">
                <i class="bi bi-key"></i>
                <span>El enlace fue validado. Crea una contraseña nueva y guárdala en un lugar seguro.</span>
            </div>
            <form action="${pageContext.request.contextPath}/restablecer-password" method="post" autocomplete="off">
                <input type="hidden" name="token" value="${token}">
                <div class="form-group">
                    <label for="password" class="form-label">Nueva contraseña</label>
                    <div class="input-group">
                        <div class="input-group-prepend">
                            <span class="input-group-text"><i class="bi bi-lock"></i></span>
                        </div>
                        <input type="password" class="form-control" id="password" name="password"
                               minlength="8" pattern="(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z0-9]).{8,}"
                               title="Mínimo 8 caracteres, una mayúscula, una minúscula, un número y un símbolo"
                               placeholder="Mínimo 8 caracteres" required autofocus>
                    </div>
                    <small class="password-hint">Debe incluir mayúscula, minúscula, número y símbolo.</small>
                </div>
                <div class="form-group mt-3">
                    <label for="confirmacion" class="form-label">Confirmar contraseña</label>
                    <div class="input-group">
                        <div class="input-group-prepend">
                            <span class="input-group-text"><i class="bi bi-shield-check"></i></span>
                        </div>
                        <input type="password" class="form-control" id="confirmacion" name="confirmacion"
                               minlength="8" placeholder="Repite la contraseña" required>
                    </div>
                </div>
                <button type="submit" class="btn login-button mt-4">Actualizar contraseña</button>
            </form>
            <% } else { %>
            <div class="invalid-box">
                Este enlace ya fue usado, venció o no es válido.
                <br>
                Solicita uno nuevo para continuar.
            </div>
            <% } %>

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
        title: "Contraseña actualizada",
        text: "<%= request.getAttribute("mensaje") %>",
        confirmButtonColor: "#073a40"
    });
</script>
<% } %>
<% if (request.getAttribute("error") != null) { %>
<script>
    Swal.fire({
        icon: "error",
        title: "No se pudo actualizar",
        text: "<%= request.getAttribute("error") %>",
        confirmButtonColor: "#073a40"
    });
</script>
<% } %>
</body>
</html>
