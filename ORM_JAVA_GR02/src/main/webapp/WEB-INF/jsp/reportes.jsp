<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Boolean permisoDeptAttr = (Boolean) request.getAttribute("puedeGestionarDepartamentos");
    boolean puedeGestionarDepartamentos = permisoDeptAttr != null && permisoDeptAttr;
    String codigoUsuario = request.getAttribute("codigoUsuario") != null
            ? request.getAttribute("codigoUsuario").toString() : "";
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Monster Enterprise | Reportes</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/bootstrap/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/bootstrap-icons/bootstrap-icons.css">
    <style>
        :root {
            --ink: #202526;
            --primary: #073a40;
            --secondary: #06323b;
            --gold: #a69076;
            --stone: #a69f97;
            --paper: #f4f3f0;
            --card: #ffffff;
            --line: #dedbd5;
            --danger: #bb4a57;
            --teal-light: #1a8a96;
        }

        * { box-sizing: border-box; }

        body {
            background: linear-gradient(120deg,rgba(244,243,240,.96),rgba(237,235,230,.98)),
                        repeating-linear-gradient(90deg,rgba(7,58,64,.035) 0 1px,transparent 1px 96px);
            color: var(--ink);
            font-family: "Segoe UI Variable","Segoe UI",Arial,sans-serif;
            min-height: 100vh;
        }

        /* ── TOPBAR ── */
        .topbar {
            background: linear-gradient(135deg,rgba(7,58,64,.98),rgba(9,78,86,.96)),
                        linear-gradient(90deg,rgba(166,144,118,.24),transparent);
            border-bottom: 1px solid rgba(166,144,118,.42);
            box-shadow: 0 18px 38px rgba(7,58,64,.18);
            color: #fff;
            padding: 16px 0;
        }
        .topbar-inner { align-items: center; display: flex; gap: 16px; justify-content: space-between; }
        .brand-lockup { align-items: center; display: flex; gap: 14px; }
        .brand-symbol {
            align-items: center;
            background: rgba(255,255,255,.12);
            border: 1px solid rgba(255,255,255,.22);
            border-radius: 8px;
            display: inline-flex; height: 50px; justify-content: center; width: 50px;
        }
        .brand-logo { height: 34px; object-fit: contain; width: 34px; }
        .brand-name { font-family: "Bahnschrift","Segoe UI",Arial,sans-serif; font-size: 22px; font-weight: 850; line-height: 1; }
        .brand-subtitle { color: rgba(242,242,242,.8); font-size: 12px; margin-top: 5px; }
        .topbar-actions { align-items: center; display: flex; gap: 10px; }
        .session-pill {
            align-items: center; background: rgba(255,255,255,.12); border: 1px solid rgba(255,255,255,.2);
            border-radius: 999px; color: #fff; display: inline-flex; font-size: 12px;
            font-weight: 800; gap: 6px; min-height: 36px; padding: 6px 12px;
            font-family: "Bahnschrift","Segoe UI",Arial,sans-serif;
        }
        .btn-topbar {
            align-items: center; background: rgba(255,255,255,.10); border: 1px solid rgba(242,242,242,.28);
            border-radius: 8px; color: #fff; display: inline-flex; font-family: "Bahnschrift","Segoe UI",Arial,sans-serif;
            font-weight: 800; gap: 6px; min-height: 36px; padding: 6px 14px; text-decoration: none;
        }
        .btn-topbar:hover { background: rgba(255,255,255,.16); color: #fff; }

        /* ── PÁGINA ── */
        .page-shell { padding: 34px 0 60px; }
        .page-kicker {
            color: var(--gold); font-family: "Bahnschrift","Segoe UI",Arial,sans-serif;
            font-size: 11px; font-weight: 850; letter-spacing: .18em;
            margin-bottom: 8px; text-transform: uppercase;
        }
        .page-title {
            color: var(--primary); font-family: "Bahnschrift","Segoe UI",Arial,sans-serif;
            font-size: 32px; font-weight: 850; margin-bottom: 6px;
        }
        .page-copy { color: #74736f; margin: 0; }

        /* ── STAT CARDS ── */
        .stats-grid {
            display: grid; gap: 16px;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            margin-bottom: 28px;
        }
        .stat-card {
            border-radius: 12px; overflow: hidden; padding: 22px 20px;
            position: relative; transition: transform .15s ease, box-shadow .15s ease;
        }
        .stat-card:hover { transform: translateY(-2px); box-shadow: 0 20px 44px rgba(32,37,38,.14); }
        .stat-card::before {
            border-radius: 50%; content: ""; height: 120px; opacity: .12;
            position: absolute; right: -20px; top: -20px; width: 120px;
        }
        .stat-card-teal   { background: linear-gradient(135deg,#073a40,#0b5560); color: #fff; }
        .stat-card-teal::before { background: #fff; }
        .stat-card-gold   { background: linear-gradient(135deg,#8c7255,#a69076); color: #fff; }
        .stat-card-gold::before { background: #fff; }
        .stat-card-cyan   { background: linear-gradient(135deg,#1a8a96,#2aa8b6); color: #fff; }
        .stat-card-cyan::before { background: #fff; }
        .stat-card-soft   { background: linear-gradient(135deg,#f4f3f0,#eae7e0); border: 1px solid var(--line); }
        .stat-card-soft::before { background: var(--primary); }
        .stat-icon { font-size: 28px; margin-bottom: 10px; opacity: .88; }
        .stat-value {
            font-family: "Bahnschrift","Segoe UI",Arial,sans-serif;
            font-size: 42px; font-weight: 850; line-height: 1;
        }
        .stat-label {
            font-family: "Bahnschrift","Segoe UI",Arial,sans-serif;
            font-size: 12px; font-weight: 800; letter-spacing: .06em;
            margin-top: 6px; opacity: .82; text-transform: uppercase;
        }
        .stat-card-soft .stat-value { color: var(--primary); }
        .stat-card-soft .stat-label { color: var(--stone); opacity: 1; }
        .stat-card-soft .stat-icon  { color: var(--primary); }

        /* ── CHARTS ── */
        .charts-grid { display: grid; gap: 20px; grid-template-columns: 1.5fr 1fr; margin-bottom: 28px; }
        .chart-panel {
            background: var(--card); border: 1px solid var(--line); border-radius: 12px;
            box-shadow: 0 14px 32px rgba(32,37,38,.08); padding: 22px 22px 18px;
        }
        .chart-panel-title {
            color: var(--primary); font-family: "Bahnschrift","Segoe UI",Arial,sans-serif;
            font-size: 15px; font-weight: 850; margin-bottom: 4px;
        }
        .chart-panel-sub { color: #8c897f; font-size: 12px; margin-bottom: 18px; }
        .chart-wrap { position: relative; }

        /* ── REPORT CARDS ── */
        .reports-grid { display: grid; gap: 20px; grid-template-columns: repeat(3, minmax(0,1fr)); }
        .report-card {
            background: var(--card); border: 1px solid var(--line); border-radius: 12px;
            box-shadow: 0 14px 32px rgba(32,37,38,.08); overflow: hidden;
            transition: transform .15s ease, box-shadow .15s ease;
        }
        .report-card:hover { box-shadow: 0 20px 44px rgba(7,58,64,.13); transform: translateY(-2px); }
        .report-card-header {
            align-items: center; display: flex; gap: 14px;
            padding: 18px 20px 16px;
        }
        .report-card-icon {
            align-items: center; border-radius: 10px; display: inline-flex;
            font-size: 22px; height: 50px; justify-content: center; width: 50px;
        }
        .icon-teal  { background: linear-gradient(135deg,#e7f0ee,#d8ece8); color: var(--primary); }
        .icon-gold  { background: linear-gradient(135deg,#f5ede4,#ede0d0); color: #7a5f40; }
        .icon-cyan  { background: linear-gradient(135deg,#daf0f3,#c8e8ec); color: #105e68; }
        .report-card-title {
            color: var(--primary); font-family: "Bahnschrift","Segoe UI",Arial,sans-serif;
            font-size: 16px; font-weight: 850;
        }
        .report-card-sub { color: #8c897f; font-size: 12px; margin-top: 2px; }
        .report-divider { border: 0; border-top: 1px solid var(--line); margin: 0; }
        .report-preview {
            font-size: 12px; max-height: 180px; overflow-y: auto; padding: 0;
        }
        .report-preview table { border-collapse: collapse; margin: 0; width: 100%; }
        .report-preview thead th {
            background: #f2f0eb; color: var(--primary);
            font-family: "Bahnschrift","Segoe UI",Arial,sans-serif;
            font-size: 10px; font-weight: 850; letter-spacing: .06em;
            padding: 8px 12px; text-transform: uppercase;
        }
        .report-preview tbody td {
            border-top: 1px solid #f0ede7; color: #4e514f; padding: 7px 12px;
        }
        .report-preview tbody tr:hover td { background: #f8f7f4; }
        .code-badge {
            background: #e7f0ee; border: 1px solid #c9dbd7; border-radius: 6px;
            color: var(--primary); display: inline-block;
            font-family: "Bahnschrift","Segoe UI",Arial,sans-serif;
            font-size: 11px; font-weight: 850; padding: 2px 7px;
        }
        .report-actions {
            align-items: center; display: flex; gap: 10px;
            justify-content: flex-end; padding: 14px 18px;
        }
        .btn-excel {
            align-items: center; background: #1a7a3e; border: 1px solid #1a7a3e;
            border-radius: 8px; color: #fff; display: inline-flex;
            font-family: "Bahnschrift","Segoe UI",Arial,sans-serif;
            font-size: 12px; font-weight: 800; gap: 6px; padding: 8px 16px;
            text-decoration: none; transition: background .15s ease;
        }
        .btn-excel:hover { background: #145f30; border-color: #145f30; color: #fff; }
        .btn-pdf {
            align-items: center; background: var(--danger); border: 1px solid var(--danger);
            border-radius: 8px; color: #fff; display: inline-flex;
            font-family: "Bahnschrift","Segoe UI",Arial,sans-serif;
            font-size: 12px; font-weight: 800; gap: 6px; padding: 8px 16px;
            text-decoration: none; transition: background .15s ease;
        }
        .btn-pdf:hover { background: #a53d49; border-color: #a53d49; color: #fff; }
        .btn-loading { opacity: .6; pointer-events: none; }

        /* ── SECTION HEADER ── */
        .section-kicker {
            color: var(--gold); font-family: "Bahnschrift","Segoe UI",Arial,sans-serif;
            font-size: 11px; font-weight: 850; letter-spacing: .18em;
            margin-bottom: 14px; text-transform: uppercase;
        }

        /* ── LOADING ── */
        .skeleton {
            animation: shimmer 1.4s ease infinite;
            background: linear-gradient(90deg,#eee 25%,#f5f5f5 50%,#eee 75%);
            background-size: 200% 100%;
            border-radius: 6px; height: 36px;
        }
        @keyframes shimmer { 0%{background-position:200%} 100%{background-position:-200%} }

        @media(max-width:900px) {
            .stats-grid  { grid-template-columns: repeat(2,minmax(0,1fr)); }
            .charts-grid { grid-template-columns: 1fr; }
            .reports-grid{ grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<!-- TOPBAR -->
<header class="topbar">
    <div class="container topbar-inner">
        <div class="brand-lockup">
            <span class="brand-symbol">
                <img class="brand-logo" src="${pageContext.request.contextPath}/img/monster-logo.png" alt="Monster">
            </span>
            <div>
                <div class="brand-name">Monster Enterprise</div>
                <div class="brand-subtitle">Panel de Reportes y Análisis</div>
            </div>
        </div>
        <div class="topbar-actions">
            <span class="session-pill"><i class="bi bi-person-circle"></i><%= codigoUsuario.isBlank() ? "Usuario" : codigoUsuario %></span>
            <a class="btn-topbar" href="${pageContext.request.contextPath}/inicio">
                <i class="bi bi-arrow-left"></i> Panel principal
            </a>
            <a class="btn-topbar" href="${pageContext.request.contextPath}/logout">
                <i class="bi bi-box-arrow-right"></i> Salir
            </a>
        </div>
    </div>
</header>

<main class="container page-shell">

    <!-- Cabecera -->
    <div class="page-head mb-4">
        <div>
            <div class="page-kicker">Monster Enterprise · Talento Humano</div>
            <h1 class="page-title">Panel de Reportes</h1>
            <p class="page-copy">Visualiza estadísticas y descarga reportes en Excel o PDF.</p>
        </div>
    </div>

    <!-- STATS -->
    <div class="stats-grid" id="statsGrid">
        <div class="stat-card stat-card-teal">
            <div class="stat-icon"><i class="bi bi-people-fill"></i></div>
            <div class="stat-value" id="statEmpleados">—</div>
            <div class="stat-label">Empleados</div>
        </div>
        <div class="stat-card stat-card-gold">
            <div class="stat-icon"><i class="bi bi-diagram-3-fill"></i></div>
            <div class="stat-value" id="statDepartamentos">—</div>
            <div class="stat-label">Departamentos</div>
        </div>
        <div class="stat-card stat-card-cyan">
            <div class="stat-icon"><i class="bi bi-person-badge-fill"></i></div>
            <div class="stat-value" id="statCargos">—</div>
            <div class="stat-label">Cargos</div>
        </div>
        <div class="stat-card stat-card-soft">
            <div class="stat-icon"><i class="bi bi-exclamation-circle"></i></div>
            <div class="stat-value" id="statSinDepto">—</div>
            <div class="stat-label">Sin departamento</div>
        </div>
    </div>

    <!-- CHARTS -->
    <div class="charts-grid">
        <div class="chart-panel">
            <div class="chart-panel-title"><i class="bi bi-bar-chart-fill mr-2" style="color:var(--teal-light)"></i>Empleados por departamento</div>
            <div class="chart-panel-sub">Distribución del personal en cada área</div>
            <div class="chart-wrap"><canvas id="chartEmpleados" height="180"></canvas></div>
        </div>
        <div class="chart-panel">
            <div class="chart-panel-title"><i class="bi bi-pie-chart-fill mr-2" style="color:var(--gold)"></i>Cargos por departamento</div>
            <div class="chart-panel-sub">Número de cargos asignados a cada área</div>
            <div class="chart-wrap"><canvas id="chartCargos" height="180"></canvas></div>
        </div>
    </div>

    <!-- REPORTS -->
    <div class="section-kicker">Exportar reportes</div>
    <div class="reports-grid">

        <!-- Empleados -->
        <div class="report-card">
            <div class="report-card-header">
                <div class="report-card-icon icon-teal"><i class="bi bi-people-fill"></i></div>
                <div>
                    <div class="report-card-title">Empleados</div>
                    <div class="report-card-sub">Datos completos del personal</div>
                </div>
            </div>
            <hr class="report-divider">
            <div class="report-preview" id="previewEmpleados">
                <table>
                    <thead><tr><th>Código</th><th>Nombre</th><th>Departamento</th></tr></thead>
                    <tbody id="previewEmpleadosTbody">
                        <tr><td colspan="3" style="text-align:center;padding:20px;color:#aaa">Cargando...</td></tr>
                    </tbody>
                </table>
            </div>
            <hr class="report-divider">
            <div class="report-actions">
                <a class="btn-excel" href="${pageContext.request.contextPath}/reportes/empleados/excel" id="btnEmpleadosExcel">
                    <i class="bi bi-file-earmark-excel-fill"></i> Excel
                </a>
                <a class="btn-pdf" href="${pageContext.request.contextPath}/reportes/empleados/pdf" id="btnEmpleadosPdf">
                    <i class="bi bi-file-earmark-pdf-fill"></i> PDF
                </a>
            </div>
        </div>

        <!-- Departamentos -->
        <div class="report-card">
            <div class="report-card-header">
                <div class="report-card-icon icon-gold"><i class="bi bi-diagram-3-fill"></i></div>
                <div>
                    <div class="report-card-title">Departamentos</div>
                    <div class="report-card-sub">Áreas y responsables</div>
                </div>
            </div>
            <hr class="report-divider">
            <div class="report-preview" id="previewDepartamentos">
                <table>
                    <thead><tr><th>Código</th><th>Nombre</th><th>Jefe</th></tr></thead>
                    <tbody id="previewDeptTbody">
                        <tr><td colspan="3" style="text-align:center;padding:20px;color:#aaa">Cargando...</td></tr>
                    </tbody>
                </table>
            </div>
            <hr class="report-divider">
            <div class="report-actions">
                <a class="btn-excel" href="${pageContext.request.contextPath}/reportes/departamentos/excel" id="btnDeptoExcel">
                    <i class="bi bi-file-earmark-excel-fill"></i> Excel
                </a>
                <a class="btn-pdf" href="${pageContext.request.contextPath}/reportes/departamentos/pdf" id="btnDeptoPdf">
                    <i class="bi bi-file-earmark-pdf-fill"></i> PDF
                </a>
            </div>
        </div>

        <!-- Cargos -->
        <div class="report-card">
            <div class="report-card-header">
                <div class="report-card-icon icon-cyan"><i class="bi bi-person-badge-fill"></i></div>
                <div>
                    <div class="report-card-title">Cargos</div>
                    <div class="report-card-sub">Roles por departamento</div>
                </div>
            </div>
            <hr class="report-divider">
            <div class="report-preview" id="previewCargos">
                <table>
                    <thead><tr><th>Código</th><th>Descripción</th><th>Departamento</th></tr></thead>
                    <tbody id="previewCargosTbody">
                        <tr><td colspan="3" style="text-align:center;padding:20px;color:#aaa">Cargando...</td></tr>
                    </tbody>
                </table>
            </div>
            <hr class="report-divider">
            <div class="report-actions">
                <a class="btn-excel" href="${pageContext.request.contextPath}/reportes/cargos/excel" id="btnCargosExcel">
                    <i class="bi bi-file-earmark-excel-fill"></i> Excel
                </a>
                <a class="btn-pdf" href="${pageContext.request.contextPath}/reportes/cargos/pdf" id="btnCargosPdf">
                    <i class="bi bi-file-earmark-pdf-fill"></i> PDF
                </a>
            </div>
        </div>

    </div>
</main>

<!-- Chart.js CDN -->
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
<script>
    const ctx = "${pageContext.request.contextPath}";

    const COLORS = [
        "#073a40","#1a8a96","#a69076","#bb4a57",
        "#2d7a62","#4a6fa5","#7a5f40","#5c7a74",
        "#8c4a6e","#4a7a8a"
    ];

    async function cargarDashboard() {
        try {
            const res = await fetch(ctx + "/reportes/estadisticas");
            if (!res.ok) return;
            const d = await res.json();

            // Stats
            animarContador("statEmpleados",    d.totalEmpleados);
            animarContador("statDepartamentos", d.totalDepartamentos);
            animarContador("statCargos",        d.totalCargos);
            animarContador("statSinDepto",      d.sinDepartamento);

            // Chart — Empleados por departamento (horizontal bar)
            new Chart(document.getElementById("chartEmpleados"), {
                type: "bar",
                data: {
                    labels: d.labelsDepto,
                    datasets: [{
                        label: "Empleados",
                        data: d.dataEmpleados,
                        backgroundColor: d.labelsDepto.map((_, i) => COLORS[i % COLORS.length]),
                        borderRadius: 6,
                        borderSkipped: false
                    }]
                },
                options: {
                    indexAxis: "y",
                    responsive: true,
                    plugins: {
                        legend: { display: false },
                        tooltip: {
                            callbacks: {
                                label: ctx => " " + ctx.raw + " empleado" + (ctx.raw !== 1 ? "s" : "")
                            }
                        }
                    },
                    scales: {
                        x: {
                            beginAtZero: true,
                            ticks: { stepSize: 1, color: "#7a7671" },
                            grid: { color: "rgba(0,0,0,.06)" }
                        },
                        y: { ticks: { color: "#4e514f", font: { weight: "600" } }, grid: { display: false } }
                    }
                }
            });

            // Chart — Cargos por departamento (doughnut)
            new Chart(document.getElementById("chartCargos"), {
                type: "doughnut",
                data: {
                    labels: d.labelsDepto,
                    datasets: [{
                        data: d.dataCargos,
                        backgroundColor: d.labelsDepto.map((_, i) => COLORS[i % COLORS.length]),
                        borderWidth: 2,
                        borderColor: "#f4f3f0",
                        hoverOffset: 6
                    }]
                },
                options: {
                    responsive: true,
                    cutout: "62%",
                    plugins: {
                        legend: {
                            position: "bottom",
                            labels: { color: "#4e514f", font: { size: 11 }, padding: 12, boxWidth: 12 }
                        },
                        tooltip: {
                            callbacks: {
                                label: c => " " + c.label + ": " + c.raw + " cargo" + (c.raw !== 1 ? "s" : "")
                            }
                        }
                    }
                }
            });

        } catch (e) {
            console.error("Error cargando estadísticas:", e);
        }
    }

    async function cargarPreviews() {
        try {
            const [rEmp, rDept, rCargo] = await Promise.all([
                fetch(ctx + "/api/empleados"),
                fetch(ctx + "/api/departamentos"),
                fetch(ctx + "/api/cargos")
            ]);

            if (rEmp.ok) {
                const empleados = await rEmp.json();
                const tbody = document.getElementById("previewEmpleadosTbody");
                if (!empleados.length) {
                    tbody.innerHTML = "<tr><td colspan='3' style='text-align:center;padding:16px;color:#aaa'>Sin datos</td></tr>";
                } else {
                    tbody.innerHTML = empleados.slice(0, 6).map(e => {
                        const nombre = [e.apellidos, e.primerNombre].filter(Boolean).join(", ");
                        const depto  = e.codigoDepartamento || "—";
                        return "<tr><td><span class='code-badge'>" + esc(e.codigoEmpleado) + "</span></td>"
                             + "<td>" + esc(nombre) + "</td>"
                             + "<td>" + esc(depto) + "</td></tr>";
                    }).join("");
                    if (empleados.length > 6) {
                        tbody.innerHTML += "<tr><td colspan='3' style='text-align:center;color:#a69076;font-style:italic;padding:6px'>+"
                            + (empleados.length - 6) + " más…</td></tr>";
                    }
                }
            }

            if (rDept.ok) {
                const deptos = await rDept.json();
                const tbody = document.getElementById("previewDeptTbody");
                if (!deptos.length) {
                    tbody.innerHTML = "<tr><td colspan='3' style='text-align:center;padding:16px;color:#aaa'>Sin datos</td></tr>";
                } else {
                    tbody.innerHTML = deptos.slice(0, 6).map(d => {
                        const jefe = d.nombreEmpleadoJefe || d.codigoEmpleadoJefe || "—";
                        return "<tr><td><span class='code-badge'>" + esc(d.codigoDepartamento) + "</span></td>"
                             + "<td>" + esc(d.nombreDepartamento) + "</td>"
                             + "<td>" + esc(jefe) + "</td></tr>";
                    }).join("");
                }
            }

            if (rCargo.ok) {
                const cargos = await rCargo.json();
                const tbody = document.getElementById("previewCargosTbody");
                if (!cargos.length) {
                    tbody.innerHTML = "<tr><td colspan='3' style='text-align:center;padding:16px;color:#aaa'>Sin datos</td></tr>";
                } else {
                    tbody.innerHTML = cargos.slice(0, 6).map(c => {
                        return "<tr><td><span class='code-badge'>" + esc(c.codigoCargo) + "</span></td>"
                             + "<td>" + esc(c.descripcionCargo) + "</td>"
                             + "<td>" + esc(c.codigoDepartamento || "—") + "</td></tr>";
                    }).join("");
                    if (cargos.length > 6) {
                        tbody.innerHTML += "<tr><td colspan='3' style='text-align:center;color:#a69076;font-style:italic;padding:6px'>+"
                            + (cargos.length - 6) + " más…</td></tr>";
                    }
                }
            }
        } catch (e) {
            console.error("Error cargando previews:", e);
        }
    }

    function animarContador(id, destino) {
        const el = document.getElementById(id);
        if (!el || destino === undefined) return;
        const dur = 700, step = 16;
        const steps = Math.ceil(dur / step);
        let i = 0;
        const interval = setInterval(() => {
            i++;
            el.textContent = Math.round(destino * (i / steps));
            if (i >= steps) { el.textContent = destino; clearInterval(interval); }
        }, step);
    }

    function esc(s) {
        if (s == null) return "—";
        return String(s)
            .replace(/&/g, "&amp;").replace(/</g, "&lt;")
            .replace(/>/g, "&gt;").replace(/"/g, "&quot;");
    }

    document.addEventListener("DOMContentLoaded", () => {
        cargarDashboard();
        cargarPreviews();
    });
</script>
</body>
</html>
