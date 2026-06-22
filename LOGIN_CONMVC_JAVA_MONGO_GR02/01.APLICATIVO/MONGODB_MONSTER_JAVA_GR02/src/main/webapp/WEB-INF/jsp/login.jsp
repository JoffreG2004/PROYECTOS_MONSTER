<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Monster Enterprise | Acceso</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/bootstrap/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/bootstrap-icons/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/sweetalert2/sweetalert2.min.css">
    <style>
        :root {
            --primary: #073a40;
            --secondary: #06323b;
            --gold: #a69076;
            --stone: #a69f97;
            --light: #f2f2f2;
            --line: rgba(242, 242, 242, 0.22);
            --glass: rgba(242, 242, 242, 0.11);
        }

        * {
            box-sizing: border-box;
        }

        body {
            color: var(--light);
            font-family: "Segoe UI Variable", "Segoe UI", Arial, sans-serif;
            min-height: 100vh;
            overflow-x: hidden;
        }

        .login-page {
            background:
                radial-gradient(circle at 50% 42%, rgba(242, 242, 242, 0.12), transparent 24%),
                radial-gradient(circle at 68% 42%, rgba(7, 58, 64, 0.54), transparent 34%),
                linear-gradient(90deg, rgba(32, 37, 38, 0.92) 0%, rgba(32, 37, 38, 0.90) 38%, rgba(25, 55, 57, 0.92) 53%, rgba(7, 58, 64, 0.93) 70%, rgba(6, 50, 59, 0.96) 100%),
                radial-gradient(circle at 18% 34%, rgba(166, 159, 151, 0.18), transparent 22%),
                radial-gradient(circle at 78% 28%, rgba(166, 144, 118, 0.18), transparent 26%);
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            position: relative;
        }

        .login-page::before {
            background:
                linear-gradient(120deg, transparent 0 28%, rgba(242, 242, 242, 0.08) 28.2%, transparent 28.7%),
                linear-gradient(148deg, transparent 0 62%, rgba(166, 144, 118, 0.16) 62.2%, transparent 62.5%),
                repeating-linear-gradient(90deg, rgba(255, 255, 255, 0.035) 0 1px, transparent 1px 92px);
            content: "";
            inset: 0;
            opacity: 0.78;
            pointer-events: none;
            position: absolute;
        }

        .login-page::after {
            border: 1px solid rgba(242, 242, 242, 0.12);
            border-radius: 8px;
            content: "";
            height: 260px;
            left: 5%;
            opacity: 0.26;
            position: absolute;
            top: 23%;
            transform: skewX(-24deg);
            width: 230px;
        }

        .top-brand {
            align-items: center;
            display: flex;
            justify-content: space-between;
            padding: 34px 48px;
            position: relative;
            z-index: 1;
        }

        .brand-lockup {
            align-items: center;
            display: flex;
            gap: 16px;
        }

        .brand-symbol {
            align-items: center;
            border: 1px solid var(--gold);
            border-radius: 8px;
            color: var(--gold);
            display: inline-flex;
            font-size: 28px;
            height: 52px;
            justify-content: center;
            width: 52px;
        }

        .brand-logo {
            height: 36px;
            object-fit: contain;
            width: 36px;
        }

        .brand-name {
            color: #ffffff;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 30px;
            font-weight: 850;
            letter-spacing: 0.22em;
            line-height: 1;
        }

        .brand-subtitle {
            color: var(--gold);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 12px;
            letter-spacing: 0.34em;
            margin-top: 8px;
            text-transform: uppercase;
        }

        .brand-slogan {
            color: rgba(242, 242, 242, 0.90);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 13px;
            font-weight: 700;
            letter-spacing: 0.28em;
            text-align: right;
            text-transform: uppercase;
        }

        .brand-slogan span {
            color: var(--gold);
        }

        .login-stage {
            align-items: center;
            display: flex;
            flex: 1;
            justify-content: center;
            padding: 26px 16px 54px;
            position: relative;
            z-index: 1;
        }

        .login-card {
            background:
                radial-gradient(circle at 50% -8%, rgba(37, 215, 210, 0.20), transparent 28%),
                linear-gradient(135deg, rgba(242, 242, 242, 0.24), rgba(7, 58, 64, 0.16)),
                rgba(6, 50, 59, 0.58);
            border: 1px solid rgba(214, 234, 232, 0.58);
            border-radius: 8px;
            box-shadow:
                0 28px 90px rgba(0, 0, 0, 0.40),
                0 0 54px rgba(37, 215, 210, 0.24),
                inset 0 1px 0 rgba(255, 255, 255, 0.22),
                inset 0 0 42px rgba(242, 242, 242, 0.06);
            max-width: 520px;
            padding: 42px 44px 34px;
            position: relative;
            width: 100%;
        }

        .login-card::before,
        .login-card::after {
            background: linear-gradient(90deg, transparent, #25d7d2, transparent);
            content: "";
            height: 1px;
            left: 78px;
            opacity: 0.72;
            position: absolute;
            right: 78px;
        }

        .login-card::before {
            box-shadow: 0 0 18px rgba(37, 215, 210, 0.88);
            top: -1px;
        }

        .login-card::after {
            box-shadow: 0 0 18px rgba(37, 215, 210, 0.72);
            bottom: -1px;
        }

        .login-card .edge-light-left,
        .login-card .edge-light-right {
            background: linear-gradient(180deg, transparent, rgba(37, 215, 210, 0.34), transparent);
            bottom: 64px;
            content: "";
            pointer-events: none;
            position: absolute;
            top: 64px;
            width: 1px;
        }

        .login-card .edge-light-left {
            left: -1px;
        }

        .login-card .edge-light-right {
            right: -1px;
        }

        .card-brand {
            margin-bottom: 30px;
            text-align: center;
        }

        .card-symbol {
            color: var(--gold);
            font-size: 44px;
            margin-bottom: 14px;
        }

        .card-logo {
            filter: drop-shadow(0 8px 18px rgba(37, 215, 210, 0.28));
            height: 64px;
            margin-bottom: 14px;
            object-fit: contain;
            width: 64px;
        }

        .card-brand h1 {
            color: #ffffff;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 32px;
            font-weight: 850;
            letter-spacing: 0.24em;
            margin-bottom: 8px;
        }

        .card-brand span {
            color: var(--gold);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 13px;
            letter-spacing: 0.38em;
            text-transform: uppercase;
        }

        .divider {
            background: linear-gradient(90deg, transparent, rgba(242, 242, 242, 0.36), transparent);
            height: 1px;
            margin: 28px 0 30px;
            position: relative;
        }

        .divider::after {
            background: #25d7d2;
            border-radius: 99px;
            box-shadow: 0 0 18px #25d7d2;
            content: "";
            height: 3px;
            left: 50%;
            position: absolute;
            top: -1px;
            transform: translateX(-50%);
            width: 36px;
        }

        .welcome-text {
            color: rgba(242, 242, 242, 0.75);
            font-size: 17px;
            line-height: 1.6;
            margin-bottom: 28px;
            text-align: center;
        }

        .welcome-text strong {
            color: #ffffff;
            display: block;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 19px;
            font-weight: 650;
        }

        .form-label {
            color: #ffffff;
            font-size: 14px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .input-group {
            background: rgba(242, 242, 242, 0.08);
            border: 1px solid rgba(242, 242, 242, 0.26);
            border-radius: 8px;
            overflow: hidden;
        }

        .input-group-text {
            background: transparent;
            border: 0;
            color: rgba(242, 242, 242, 0.82);
            justify-content: center;
            min-width: 54px;
        }

        .form-control {
            background: transparent;
            border: 0;
            color: #ffffff;
            height: 52px;
        }

        .form-control::placeholder {
            color: rgba(242, 242, 242, 0.58);
        }

        .form-control:focus {
            background: transparent;
            box-shadow: none;
            color: #ffffff;
        }

        .input-group:focus-within {
            border-color: rgba(37, 215, 210, 0.72);
            box-shadow: 0 0 0 3px rgba(37, 215, 210, 0.12);
        }

        .login-button {
            align-items: center;
            background: linear-gradient(90deg, #01191d 0%, #06323b 34%, #0b5358 68%, #121616 100%);
            border: 1px solid rgba(37, 215, 210, 0.28);
            border-radius: 8px;
            box-shadow:
                0 12px 30px rgba(7, 58, 64, 0.38),
                inset 0 1px 0 rgba(242, 242, 242, 0.16);
            color: #ffffff;
            display: inline-flex;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-weight: 850;
            height: 54px;
            justify-content: center;
            letter-spacing: 0.16em;
            text-transform: uppercase;
            width: 100%;
        }

        .login-button:hover {
            background: linear-gradient(90deg, #010f12 0%, #052a31 34%, #0a666b 68%, #050707 100%);
            box-shadow:
                0 14px 34px rgba(7, 58, 64, 0.46),
                inset 0 1px 0 rgba(242, 242, 242, 0.18);
            color: #ffffff;
            filter: none;
        }

        .recovery-action {
            align-items: center;
            background: rgba(242, 242, 242, 0.08);
            border: 1px solid rgba(242, 242, 242, 0.18);
            border-radius: 8px;
            color: rgba(242, 242, 242, 0.86);
            display: grid;
            gap: 12px;
            grid-template-columns: 40px minmax(0, 1fr) 24px;
            margin: 16px 0 24px;
            padding: 12px 14px;
            text-decoration: none;
            transition: border-color 0.18s ease, background 0.18s ease, transform 0.18s ease;
        }

        .recovery-action:hover {
            background: rgba(242, 242, 242, 0.12);
            border-color: rgba(37, 215, 210, 0.46);
            color: #ffffff;
            text-decoration: none;
            transform: translateY(-1px);
        }

        .recovery-icon {
            align-items: center;
            background: rgba(166, 144, 118, 0.18);
            border: 1px solid rgba(166, 144, 118, 0.40);
            border-radius: 8px;
            color: var(--gold);
            display: inline-flex;
            height: 40px;
            justify-content: center;
            width: 40px;
        }

        .recovery-copy {
            min-width: 0;
        }

        .recovery-copy strong {
            color: #ffffff;
            display: block;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 14px;
            font-weight: 850;
            line-height: 1.2;
        }

        .recovery-copy span {
            color: rgba(242, 242, 242, 0.62);
            display: block;
            font-size: 12px;
            line-height: 1.3;
            margin-top: 3px;
        }

        .recovery-arrow {
            color: var(--gold);
            font-size: 18px;
            text-align: right;
        }

        .login-footer {
            align-items: center;
            border-top: 1px solid rgba(242, 242, 242, 0.14);
            color: rgba(242, 242, 242, 0.62);
            display: flex;
            gap: 14px;
            justify-content: center;
            margin-top: 34px;
            padding-top: 22px;
        }

        .bottom-bar {
            background: rgba(6, 50, 59, 0.92);
            border-top: 1px solid rgba(166, 144, 118, 0.28);
            color: rgba(242, 242, 242, 0.66);
            padding: 18px 0;
            position: relative;
            z-index: 1;
        }

        .bottom-bar .container {
            align-items: center;
            display: flex;
            justify-content: space-between;
        }

        @media (max-width: 860px) {
            .top-brand {
                align-items: flex-start;
                flex-direction: column;
                gap: 18px;
                padding: 26px 22px;
            }

            .brand-slogan {
                text-align: left;
            }

            .login-card {
                padding: 34px 24px 28px;
            }

            .card-brand h1 {
                font-size: 25px;
            }

            .bottom-bar .container {
                align-items: flex-start;
                flex-direction: column;
                gap: 12px;
            }
        }
    </style>
</head>
<body>
<main class="login-page">
    <header class="top-brand">
        <div class="brand-lockup">
            <span class="brand-symbol">
                <img class="brand-logo" src="${pageContext.request.contextPath}/img/monster-logo.png" alt="Monster">
            </span>
            <div>
                <div class="brand-name">Monster Enterprise</div>
                <div class="brand-subtitle">Talento humano | Gestión integral</div>
            </div>
        </div>
        <div class="brand-slogan">Gestionamos <span>personas</span>. Construimos <span>control</span>.</div>
    </header>

    <section class="login-stage">
        <section class="login-card">
            <span class="edge-light-left"></span>
            <span class="edge-light-right"></span>
            <div class="card-brand">
                <img class="card-logo" src="${pageContext.request.contextPath}/img/monster-logo.png" alt="Monster">
                <h1>Monster Enterprise</h1>
                <span>Acceso corporativo</span>
            </div>

            <div class="divider"></div>

            <div class="welcome-text">
                <strong>Bienvenido de nuevo.</strong>
                Inicia sesión para continuar.
            </div>

            <form action="${pageContext.request.contextPath}/login" method="post" autocomplete="off">
                <div class="form-group">
                    <label for="codigoUsuario" class="form-label">Usuario</label>
                    <div class="input-group">
                        <div class="input-group-prepend">
                            <span class="input-group-text"><i class="bi bi-person-badge"></i></span>
                        </div>
                        <input type="text" class="form-control" id="codigoUsuario" name="codigoUsuario"
                               maxlength="20" value="${codigoUsuario}" placeholder="Ejemplo: jegomez" required autofocus>
                    </div>
                </div>

                <div class="form-group">
                    <label for="password" class="form-label">Contraseña</label>
                    <div class="input-group">
                        <div class="input-group-prepend">
                            <span class="input-group-text"><i class="bi bi-lock"></i></span>
                        </div>
                        <input type="password" class="form-control" id="password" name="password"
                               placeholder="Ingresa tu contraseña" required>
                    </div>
                </div>

                <a class="recovery-action" href="#" id="recuperarLink">
                    <span class="recovery-icon"><i class="bi bi-key"></i></span>
                    <span class="recovery-copy">
                        <strong>¿Olvidaste tu contraseña?</strong>
                        <span>Disponible próximamente</span>
                    </span>
                    <span class="recovery-arrow"><i class="bi bi-arrow-right"></i></span>
                </a>

                <button type="submit" class="btn login-button">
                    Iniciar sesión
                    <i class="bi bi-arrow-right ml-3"></i>
                </button>
            </form>

            <div class="login-footer">
                <i class="bi bi-shield-check"></i>
                Seguridad y confianza en cada acceso
            </div>
        </section>
    </section>

    <footer class="bottom-bar">
        <div class="container">
            <span><i class="bi bi-shield-lock mr-2"></i> Contraseñas protegidas con SHA-256</span>
            <span>Monster Enterprise | Gestión integral</span>
        </div>
    </footer>
</main>

<script src="${pageContext.request.contextPath}/lib/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/lib/sweetalert2/sweetalert2.all.min.js"></script>
<script>
    (function () {
        var link = document.getElementById("recuperarLink");
        if (link) {
            link.addEventListener("click", function (e) {
                e.preventDefault();
                var sweetAlert = window.Swal || window.Sweetalert2;
                if (sweetAlert) {
                    sweetAlert.fire({
                        icon: "info",
                        title: "Próximamente",
                        text: "La recuperación de contraseña se habilitará más adelante.",
                        confirmButtonColor: "#073a40"
                    });
                }
            });
        }
    })();
</script>

<% if (request.getAttribute("error") != null) { %>
<script>
    Swal.fire({
        icon: "error",
        title: "Acceso denegado",
        text: "<%= request.getAttribute("error") %>",
        confirmButtonText: "Intentar de nuevo",
        confirmButtonColor: "#073a40",
        allowOutsideClick: false,
        allowEscapeKey: true
    });
</script>
<% } %>

<% if (request.getParameter("logout") != null) { %>
<script>
    Swal.fire({
        icon: "success",
        title: "Sesión cerrada",
        text: "Has salido correctamente del sistema.",
        confirmButtonText: "Aceptar",
        confirmButtonColor: "#073a40",
        allowOutsideClick: false,
        allowEscapeKey: true
    });
</script>
<% } %>

<% if (request.getParameter("sinPermiso") != null) { %>
<script>
    Swal.fire({
        icon: "warning",
        title: "Acceso restringido",
        text: "Solo usuarios activos con perfil RRHH pueden gestionar departamentos.",
        confirmButtonText: "Aceptar",
        confirmButtonColor: "#073a40",
        allowOutsideClick: false,
        allowEscapeKey: true
    });
</script>
<% } %>
</body>
</html>
