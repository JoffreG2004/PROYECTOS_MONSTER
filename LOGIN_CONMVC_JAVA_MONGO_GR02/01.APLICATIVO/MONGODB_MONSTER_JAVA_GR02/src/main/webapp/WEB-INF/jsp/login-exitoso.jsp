<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Object codigoUsuarioSesion = session.getAttribute("codigoUsuario");
    String codigoUsuario = codigoUsuarioSesion == null ? "" : codigoUsuarioSesion.toString();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Monster Enterprise | Acceso permitido</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/bootstrap/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/bootstrap-icons/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/sweetalert2/sweetalert2.min.css">
    <style>
        body {
            align-items: center;
            background:
                radial-gradient(circle at 50% 35%, rgba(242, 242, 242, 0.10), transparent 26%),
                linear-gradient(120deg, #202526 0%, #073a40 58%, #06323b 100%);
            color: #f2f2f2;
            display: flex;
            font-family: "Segoe UI Variable", "Segoe UI", Arial, sans-serif;
            justify-content: center;
            margin: 0;
            min-height: 100vh;
        }

        .loader-card {
            text-align: center;
        }

        .loader-card img {
            filter: drop-shadow(0 10px 22px rgba(37, 215, 210, 0.28));
            height: 72px;
            margin-bottom: 18px;
            object-fit: contain;
            width: 72px;
        }

        .loader-card h1 {
            color: #ffffff;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 24px;
            font-weight: 850;
            letter-spacing: 0.12em;
            margin: 0 0 8px;
            text-transform: uppercase;
        }

        .loader-card p {
            color: rgba(242, 242, 242, 0.72);
            margin: 0;
        }
    </style>
</head>
<body>
<section class="loader-card">
    <img src="${pageContext.request.contextPath}/img/monster-logo.png" alt="Monster">
    <h1>Monster Enterprise</h1>
    <p>Preparando el panel para <%= codigoUsuario %>...</p>
</section>
<script src="${pageContext.request.contextPath}/lib/sweetalert2/sweetalert2.all.min.js"></script>
<script>
    const destino = "${pageContext.request.contextPath}/inicio";
    const sweetAlert = window.Swal || window.Sweetalert2;

    if (sweetAlert) {
        sweetAlert.fire({
            icon: "success",
            title: "Acceso permitido",
            text: "Bienvenido, <%= codigoUsuario %>.",
            confirmButtonText: "Continuar",
            confirmButtonColor: "#073a40",
            timer: 1800,
            timerProgressBar: true
        }).then(function () {
            window.location.href = destino;
        });
    } else {
        window.location.href = destino;
    }
</script>
</body>
</html>
