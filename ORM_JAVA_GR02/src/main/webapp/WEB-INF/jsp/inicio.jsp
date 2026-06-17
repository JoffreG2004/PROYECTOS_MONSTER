<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Boolean permisoDepartamentosAttr = (Boolean) request.getAttribute("puedeGestionarDepartamentos");
    boolean puedeGestionarDepartamentos = permisoDepartamentosAttr != null && permisoDepartamentosAttr;
    String codigoUsuario = request.getAttribute("codigoUsuario") != null
            ? request.getAttribute("codigoUsuario").toString()
            : "";
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Monster Enterprise | Talento Humano</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/bootstrap/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/bootstrap-icons/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/lib/sweetalert2/sweetalert2.min.css">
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
        }

        * {
            box-sizing: border-box;
        }

        body {
            background:
                linear-gradient(120deg, rgba(244, 243, 240, 0.96), rgba(237, 235, 230, 0.98)),
                repeating-linear-gradient(90deg, rgba(7, 58, 64, 0.035) 0 1px, transparent 1px 96px);
            color: var(--ink);
            font-family: "Segoe UI Variable", "Segoe UI", Arial, sans-serif;
            min-height: 100vh;
        }

        .topbar {
            background:
                linear-gradient(135deg, rgba(7, 58, 64, 0.98), rgba(9, 78, 86, 0.96)),
                linear-gradient(90deg, rgba(166, 144, 118, 0.24), transparent);
            border-bottom: 1px solid rgba(166, 144, 118, 0.42);
            box-shadow: 0 18px 38px rgba(7, 58, 64, 0.18);
            color: #ffffff;
            padding: 18px 0;
            position: relative;
            z-index: 5;
        }

        .topbar-inner {
            align-items: center;
            display: grid;
            gap: 18px;
            grid-template-columns: minmax(260px, 1fr) auto;
        }

        .brand-lockup {
            align-items: center;
            display: flex;
            gap: 16px;
            min-width: 0;
        }

        .brand-symbol {
            align-items: center;
            background: linear-gradient(135deg, rgba(255, 255, 255, 0.16), rgba(255, 255, 255, 0.08));
            border: 1px solid rgba(242, 242, 242, 0.26);
            border-radius: 8px;
            box-shadow: inset 0 0 0 1px rgba(255, 255, 255, 0.06), 0 10px 24px rgba(0, 0, 0, 0.14);
            display: inline-flex;
            height: 58px;
            justify-content: center;
            width: 58px;
        }

        .brand-logo {
            height: 40px;
            object-fit: contain;
            width: 40px;
        }

        .brand-name {
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 25px;
            font-weight: 850;
            letter-spacing: 0.02em;
            line-height: 1;
        }

        .brand-subtitle {
            color: rgba(242, 242, 242, 0.84);
            font-size: 13px;
            margin-top: 6px;
        }

        .brand-product-line {
            align-items: center;
            color: rgba(255, 255, 255, 0.78);
            display: flex;
            flex-wrap: wrap;
            font-size: 12px;
            gap: 8px;
            margin-top: 8px;
        }

        .brand-dot {
            background: rgba(166, 144, 118, 0.92);
            border-radius: 999px;
            display: inline-block;
            height: 6px;
            width: 6px;
        }

        .topbar-actions {
            align-items: center;
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            justify-content: flex-end;
        }

        .session-pill,
        .role-pill {
            align-items: center;
            border-radius: 999px;
            display: inline-flex;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 12px;
            font-weight: 800;
            gap: 7px;
            min-height: 38px;
            padding: 8px 12px;
            white-space: nowrap;
        }

        .session-pill {
            background: rgba(255, 255, 255, 0.12);
            border: 1px solid rgba(255, 255, 255, 0.20);
            color: #ffffff;
        }

        .role-pill {
            background: rgba(166, 144, 118, 0.18);
            border: 1px solid rgba(166, 144, 118, 0.34);
            color: rgba(255, 255, 255, 0.92);
        }

        .btn-exit,
        .btn-main,
        .btn-edit,
        .btn-soft,
        .icon-btn {
            border-radius: 8px;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-weight: 800;
        }

        .btn-exit {
            background: rgba(255, 255, 255, 0.10);
            border: 1px solid rgba(242, 242, 242, 0.28);
            color: #ffffff;
            min-height: 38px;
            padding: 8px 12px;
        }

        .btn-exit:hover {
            background: rgba(242, 242, 242, 0.10);
            color: #ffffff;
        }

        .btn-main {
            background: var(--primary);
            border: 1px solid var(--primary);
            color: #ffffff;
        }

        .btn-main:hover {
            background: var(--secondary);
            border-color: var(--secondary);
            color: #ffffff;
        }

        .btn-edit {
            background: #1a8a96;
            border: 1px solid #1a8a96;
            color: #ffffff;
        }

        .btn-edit:hover {
            background: var(--primary);
            border-color: var(--primary);
            color: #ffffff;
        }

        /* Garantiza teal aunque el DOM todavía tenga la clase btn-soft en botones de edición */
        .result-actions .btn-soft.icon-btn,
        .cargo-toolbar-actions .btn-soft.icon-btn {
            background: #1a8a96 !important;
            border-color: #1a8a96 !important;
            color: #ffffff !important;
        }

        .result-actions .btn-soft.icon-btn:hover,
        .cargo-toolbar-actions .btn-soft.icon-btn:hover {
            background: var(--primary) !important;
            border-color: var(--primary) !important;
        }

        .btn-soft {
            background: #ebe8e2;
            border: 1px solid #dedbd5;
            color: var(--primary);
        }

        .btn-soft:hover {
            background: #e2ded6;
            color: var(--primary);
        }

        .page-shell {
            padding: 30px 0 54px;
        }

        .page-head {
            align-items: flex-end;
            display: flex;
            justify-content: space-between;
            margin-bottom: 24px;
        }

        .page-kicker {
            color: var(--gold);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 12px;
            font-weight: 850;
            letter-spacing: 0.16em;
            margin-bottom: 8px;
            text-transform: uppercase;
        }

        .page-title {
            color: var(--primary);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 34px;
            font-weight: 850;
            margin-bottom: 6px;
        }

        .page-copy {
            color: #74736f;
            margin: 0;
        }

        .module-tabs {
            background: rgba(255, 255, 255, 0.78);
            border: 1px solid rgba(222, 219, 213, 0.96);
            border-radius: 8px;
            box-shadow: 0 16px 34px rgba(32, 37, 38, 0.10);
            display: grid;
            gap: 8px;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            margin-bottom: 26px;
            padding: 8px;
        }

        .module-tab {
            align-items: center;
            background: transparent;
            border: 1px solid transparent;
            border-radius: 8px;
            color: var(--primary);
            display: grid;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-weight: 850;
            gap: 8px;
            grid-template-columns: 42px minmax(0, 1fr);
            min-height: 64px;
            padding: 10px 12px;
            text-align: left;
            transition: background 0.15s ease, border-color 0.15s ease, color 0.15s ease, transform 0.15s ease, box-shadow 0.15s ease;
            width: 100%;
        }

        .module-tab i {
            align-items: center;
            background: #e7f0ee;
            border-radius: 8px;
            display: inline-flex;
            font-size: 18px;
            height: 42px;
            justify-content: center;
            width: 42px;
        }

        .module-title {
            display: block;
            font-size: 15px;
            line-height: 1.1;
        }

        .module-subtitle {
            color: #77746e;
            display: block;
            font-family: "Segoe UI Variable", "Segoe UI", Arial, sans-serif;
            font-size: 12px;
            font-weight: 600;
            margin-top: 4px;
        }

        .module-tab:hover {
            border-color: rgba(7, 58, 64, 0.32);
            color: var(--primary);
            transform: translateY(-1px);
        }

        .module-tab.active {
            background: var(--primary);
            border-color: var(--primary);
            box-shadow: 0 14px 30px rgba(7, 58, 64, 0.20);
            color: #ffffff;
        }

        .module-tab.active i {
            background: rgba(255, 255, 255, 0.14);
            color: #ffffff;
        }

        .module-tab.active .module-subtitle {
            color: rgba(255, 255, 255, 0.76);
        }

        .tab-pane {
            display: none;
        }

        .tab-pane.active {
            display: block;
        }

        .panel {
            background: var(--card);
            border: 1px solid var(--line);
            border-radius: 8px;
            box-shadow: 0 18px 40px rgba(32, 37, 38, 0.10);
            overflow: hidden;
        }

        .panel-header {
            align-items: center;
            border-bottom: 1px solid var(--line);
            display: flex;
            gap: 18px;
            justify-content: space-between;
            padding: 20px 22px;
        }

        .panel-title {
            color: var(--primary);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 20px;
            font-weight: 850;
            margin: 0;
        }

        .panel-copy {
            color: #7d7a75;
            font-size: 14px;
            margin: 4px 0 0;
        }

        .search-box {
            max-width: 360px;
            width: 100%;
        }

        .input-group {
            border: 1px solid var(--line);
            border-radius: 8px;
            overflow: hidden;
        }

        .input-group-text {
            background: #ffffff;
            border: 0;
            color: var(--primary);
            justify-content: center;
            min-width: 48px;
        }

        .form-control {
            background: #ffffff;
            border: 1px solid var(--line);
            border-radius: 8px;
            color: var(--ink);
            height: 48px;
        }

        .input-group .form-control {
            border: 0;
        }

        .form-control:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(7, 58, 64, 0.10);
        }

        .table {
            margin: 0;
        }

        .table thead th {
            background: #f2f0eb;
            border-bottom: 1px solid var(--line);
            color: var(--primary);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 12px;
            letter-spacing: 0.08em;
            text-transform: uppercase;
        }

        .table td {
            border-top: 1px solid #ebe8e2;
            color: #4e514f;
            vertical-align: middle;
        }

        .code-pill,
        .badge-soft {
            align-items: center;
            border-radius: 999px;
            display: inline-flex;
            font-weight: 800;
            justify-content: center;
        }

        .code-pill {
            background: #e7f0ee;
            border: 1px solid #c9dbd7;
            color: var(--primary);
            min-width: 46px;
            padding: 6px 10px;
        }

        .badge-soft {
            background: #ece9e3;
            border: 1px solid #d9d4ca;
            color: var(--primary);
            padding: 7px 12px;
        }

        .responsable-cell {
            align-items: center;
            display: grid;
            gap: 10px;
            grid-template-columns: 36px minmax(0, 1fr);
            min-width: 230px;
        }

        .responsable-avatar {
            align-items: center;
            background: var(--primary);
            border: 1px solid rgba(7, 58, 64, 0.18);
            border-radius: 8px;
            color: #ffffff;
            display: inline-flex;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 13px;
            font-weight: 850;
            height: 36px;
            justify-content: center;
            width: 36px;
        }

        .responsable-detail {
            min-width: 0;
        }

        .responsable-name {
            color: var(--ink);
            display: block;
            font-weight: 650;
            line-height: 1.2;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        .responsable-code {
            color: #7d7a75;
            display: block;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 0.04em;
            margin-top: 3px;
        }

        .icon-btn {
            align-items: center;
            display: inline-flex;
            height: 36px;
            justify-content: center;
            margin-left: 4px;
            width: 36px;
        }

        .btn-danger-soft {
            background: var(--danger);
            border: 1px solid var(--danger);
            color: #ffffff;
        }

        .btn-danger-soft:hover {
            background: #a53d49;
            border-color: #a53d49;
            color: #ffffff;
        }

        .form-panel {
            padding: 24px;
        }

        .form-panel h2 {
            color: var(--primary);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 23px;
            font-weight: 850;
            margin-bottom: 22px;
        }

        .form-label {
            color: var(--primary);
            font-size: 13px;
            font-weight: 850;
        }

        .employee-card {
            background: #f7f6f3;
            border: 1px solid var(--line);
            border-radius: 8px;
            color: #5f5d58;
            font-size: 13px;
            margin-top: 10px;
            padding: 12px;
        }

        .employee-card strong {
            color: var(--primary);
            display: block;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 15px;
            margin-bottom: 4px;
        }

        .employee-card span {
            display: block;
            line-height: 1.55;
        }

        .department-results {
            display: grid;
            gap: 12px;
            padding: 16px;
        }

        .department-card {
            align-items: center;
            background: #ffffff;
            border: 1px solid var(--line);
            border-radius: 8px;
            display: grid;
            gap: 16px;
            grid-template-columns: auto minmax(0, 1.1fr) minmax(0, 1fr) auto;
            padding: 14px;
        }

        .department-card:hover {
            border-color: rgba(7, 58, 64, 0.32);
            box-shadow: 0 10px 22px rgba(32, 37, 38, 0.08);
        }

        .department-title {
            color: var(--primary);
            display: block;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-weight: 850;
            line-height: 1.2;
        }

        .department-meta {
            color: #77746e;
            display: block;
            font-size: 13px;
            margin-top: 4px;
        }

        .result-actions {
            display: flex;
            justify-content: flex-end;
            white-space: nowrap;
        }

        .cargo-workspace {
            padding: 26px;
        }

        .cargo-workspace h3 {
            color: var(--primary);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 20px;
            font-weight: 850;
            margin: 0 0 20px;
        }

        .cargo-toolbar {
            align-items: center;
            border-bottom: 1px solid var(--line);
            display: flex;
            gap: 10px;
            justify-content: space-between;
            margin: -6px -6px 22px;
            padding: 0 6px 18px;
        }

        .cargo-toolbar-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }

        .cargo-controls {
            display: grid;
            gap: 14px;
            grid-template-columns: minmax(180px, 0.75fr) minmax(220px, 1fr);
            margin-bottom: 22px;
        }

        .cargo-listbox {
            background: #ffffff;
            border-color: #d7d3cb;
            height: 300px;
            line-height: 1.5;
            padding: 10px;
        }

        .cargo-list {
            background: #f7f6f3;
            border: 1px solid var(--line);
            border-radius: 8px;
            display: grid;
            gap: 10px;
            min-height: 280px;
            padding: 12px;
        }

        .cargo-list .cargo-modal-row {
            box-shadow: none;
        }

        .cargo-detail-grid {
            display: grid;
            gap: 12px;
            grid-template-columns: 1fr 1fr;
            margin: 0 0 18px;
        }

        .cargo-detail {
            background: #f7f6f3;
            border: 1px solid var(--line);
            border-radius: 8px;
            padding: 12px;
        }

        .cargo-detail span {
            color: #77746e;
            display: block;
            font-size: 12px;
            font-weight: 750;
            margin-bottom: 4px;
        }

        .cargo-detail strong {
            color: var(--primary);
            display: block;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 16px;
            font-weight: 850;
        }

        .cargo-editor-head {
            margin-bottom: 22px;
        }

        .cargo-editor-head h3 {
            margin-bottom: 6px;
        }

        .cargo-editor-head p {
            color: #77746e;
            font-size: 14px;
            margin: 0;
        }

        .cargo-note {
            background: #f7f6f3;
            border-left: 3px solid var(--gold);
            color: #68645f;
            font-size: 13px;
            line-height: 1.55;
            margin-top: 18px;
            padding: 12px 14px;
        }

        .cargo-actions {
            display: grid;
            gap: 10px;
            grid-template-columns: minmax(0, 1fr) 48px 48px;
            margin-top: 20px;
        }

        .inline-crud-panel {
            display: none;
        }

        .cargo-modal-grid {
            display: grid;
            gap: 14px;
            grid-template-columns: minmax(0, 0.9fr) minmax(0, 1fr);
            text-align: left;
        }

        .cargo-swal {
            border-radius: 8px;
            padding: 0;
        }

        .cargo-swal .swal2-html-container {
            margin: 0;
            padding: 0;
        }

        .cargo-swal .swal2-actions {
            border-top: 1px solid var(--line);
            justify-content: flex-end;
            margin: 0;
            padding: 16px 22px;
        }

        .cargo-modal {
            text-align: left;
        }

        .cargo-modal-head {
            align-items: center;
            border-bottom: 1px solid var(--line);
            display: flex;
            gap: 14px;
            padding: 20px 22px;
        }

        .cargo-modal-logo {
            align-items: center;
            background: var(--primary);
            border-radius: 8px;
            display: inline-flex;
            height: 46px;
            justify-content: center;
            padding: 8px;
            width: 46px;
        }

        .cargo-modal-logo img {
            height: 100%;
            object-fit: contain;
            width: 100%;
        }

        .cargo-modal-title {
            color: var(--primary);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 24px;
            font-weight: 850;
            line-height: 1.1;
            margin: 0;
        }

        .cargo-modal-subtitle {
            color: #77746e;
            display: block;
            font-size: 13px;
            margin-top: 5px;
        }

        .cargo-modal-body {
            padding: 20px 22px 22px;
        }

        .cargo-modal-list {
            background: #f7f6f3;
            border: 1px solid var(--line);
            border-radius: 8px;
            display: grid;
            gap: 8px;
            max-height: 230px;
            overflow-y: auto;
            padding: 10px;
        }

        .cargo-modal-row {
            align-items: center;
            background: #ffffff;
            border: 1px solid transparent;
            border-radius: 8px;
            color: #3f4342;
            display: grid;
            gap: 12px;
            grid-template-columns: 36px minmax(0, 1fr) auto;
            padding: 10px 12px;
            text-align: left;
            width: 100%;
        }

        .cargo-modal-row:hover,
        .cargo-modal-row.active {
            border-color: rgba(7, 58, 64, 0.32);
            box-shadow: 0 8px 18px rgba(32, 37, 38, 0.08);
        }

        .cargo-modal-row.active {
            background: #edf5f3;
        }

        .cargo-modal-row i {
            align-items: center;
            background: #e7f0ee;
            border-radius: 8px;
            color: var(--primary);
            display: inline-flex;
            font-size: 18px;
            height: 36px;
            justify-content: center;
            width: 36px;
        }

        .cargo-modal-row strong {
            color: var(--primary);
            display: block;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 15px;
            font-weight: 850;
        }

        .cargo-modal-row span {
            color: #77746e;
            display: block;
            font-size: 12px;
            margin-top: 2px;
        }

        .cargo-modal-chip {
            background: #ece9e3;
            border: 1px solid #d9d4ca;
            border-radius: 999px;
            color: var(--primary);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 12px;
            font-weight: 850;
            padding: 5px 9px;
        }

        .form-help-row {
            align-items: center;
            display: flex;
            justify-content: space-between;
            margin-top: 8px;
        }

        .mini-link {
            background: transparent;
            border: 0;
            color: var(--primary);
            font-size: 13px;
            font-weight: 800;
            padding: 0;
        }

        .mini-link:hover {
            color: var(--gold);
            text-decoration: underline;
        }

        .select-employee-btn {
            background: var(--primary);
            border: 1px solid var(--primary);
            border-radius: 8px;
            color: #ffffff;
            font-size: 12px;
            font-weight: 800;
            padding: 5px 9px;
        }

        .select-employee-btn:hover {
            background: var(--secondary);
            border-color: var(--secondary);
            color: #ffffff;
        }

        .employee-modal-head {
            align-items: center;
            border-bottom: 1px solid var(--line);
            display: flex;
            gap: 12px;
            margin-bottom: 14px;
            padding-bottom: 14px;
            text-align: left;
        }

        .employee-modal-logo {
            align-items: center;
            background: var(--primary);
            border-radius: 8px;
            display: inline-flex;
            height: 42px;
            justify-content: center;
            overflow: hidden;
            padding: 7px;
            width: 42px;
        }

        .employee-modal-logo img {
            display: block;
            height: 100%;
            object-fit: contain;
            width: 100%;
        }

        .employee-modal-head h3 {
            color: var(--primary);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 20px;
            font-weight: 850;
            margin: 0;
        }

        .employee-modal-head span {
            color: #77746e;
            display: block;
            font-size: 12px;
            margin-top: 2px;
        }

        .employee-modal-table {
            font-size: 13px;
        }

        .employee-modal-table thead th {
            font-size: 11px;
            padding: 8px 10px;
        }

        .employee-modal-table td {
            padding: 8px 10px;
            vertical-align: middle;
        }

        .empty-row {
            color: #817e78;
            padding: 26px;
            text-align: center;
        }

        .employee-photo {
            align-items: center;
            background: #e7f0ee;
            border: 1px solid #c9dbd7;
            border-radius: 50%;
            color: var(--primary);
            display: inline-flex;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 13px;
            font-weight: 850;
            height: 42px;
            justify-content: center;
            overflow: hidden;
            width: 42px;
        }

        .employee-photo img {
            height: 100%;
            object-fit: cover;
            width: 100%;
        }

        .employee-crud-panel {
            padding: 24px;
        }

        .employee-crud-panel.inline-crud-panel {
            display: block;
        }

        .employee-crud-title {
            border-bottom: 1px solid var(--line);
            color: var(--primary);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 24px;
            font-weight: 850;
            margin: 0 0 22px;
            padding-bottom: 14px;
            text-align: center;
        }

        .employee-crud-grid {
            align-items: start;
            display: grid;
            gap: 22px;
            grid-template-columns: minmax(0, 1fr) 170px;
        }

        .employee-form-main {
            display: grid;
            gap: 14px;
        }

        .employee-form-row {
            align-items: center;
            display: grid;
            gap: 14px;
            grid-template-columns: 130px minmax(0, 1fr);
            margin-bottom: 14px;
        }

        .employee-form-main .employee-form-row:last-child,
        .employee-mini-table .employee-form-row:last-child {
            margin-bottom: 0;
        }

        .employee-section-grid {
            margin-top: 18px;
        }

        .employee-form-tabs {
            background: #f3f1ec;
            border: 1px solid rgba(222, 219, 213, 0.90);
            border-radius: 8px;
            display: grid;
            gap: 6px;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            margin-bottom: 14px;
            padding: 6px;
        }

        .employee-form-tab {
            align-items: center;
            background: #ffffff;
            border: 1px solid transparent;
            border-radius: 8px;
            color: var(--primary);
            display: inline-flex;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 13px;
            font-weight: 850;
            gap: 10px;
            justify-content: center;
            min-height: 46px;
            padding: 10px 12px;
            transition: background 0.15s ease, box-shadow 0.15s ease, color 0.15s ease, transform 0.15s ease;
        }

        .employee-form-tab.active {
            background: var(--primary);
            border-color: var(--primary);
            box-shadow: 0 8px 20px rgba(7, 58, 64, 0.22);
            color: #ffffff;
        }

        .employee-form-pane {
            display: none;
        }

        .employee-form-pane.active {
            display: block;
        }

        .employee-fieldset {
            background: #fbfaf7;
            border: 1px solid rgba(222, 219, 213, 0.96);
            border-radius: 8px;
            overflow: hidden;
        }

        .employee-fieldset-title {
            align-items: center;
            background: #ffffff;
            border-bottom: 1px solid rgba(222, 219, 213, 0.86);
            color: var(--primary);
            display: inline-flex;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 14px;
            font-weight: 850;
            gap: 8px;
            margin: 0;
            padding: 12px 16px;
            width: 100%;
        }

        .employee-mini-table {
            display: grid;
            padding: 16px;
        }

        .employee-fieldset > .family-card-grid {
            padding: 16px;
        }

        .family-crud-toolbar {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            justify-content: flex-end;
            padding: 0 16px 16px;
        }

        .family-info-card {
            cursor: pointer;
            padding-right: 84px;
        }

        .family-info-card.active {
            border-color: rgba(7, 58, 64, 0.42);
            box-shadow: 0 14px 26px rgba(7, 58, 64, 0.14);
        }

        .family-card-actions {
            display: flex;
            gap: 6px;
            position: absolute;
            right: 12px;
            top: 12px;
        }

        .family-card-actions .btn {
            align-items: center;
            border-radius: 8px;
            display: inline-flex !important;
            height: 34px;
            justify-content: center;
            margin: 0;
            padding: 0;
            width: 34px;
        }

        .family-card-actions .btn-edit {
            background: #1a8a96 !important;
            border: 1px solid #1a8a96 !important;
            color: #ffffff !important;
        }

        .family-card-actions .btn-edit:hover {
            background: var(--primary) !important;
            border-color: var(--primary) !important;
        }

        .family-card-actions .btn-danger-soft {
            background: var(--danger) !important;
            border: 1px solid var(--danger) !important;
            color: #ffffff !important;
        }

        .family-card-actions .btn-danger-soft:hover {
            background: #a53d49 !important;
            border-color: #a53d49 !important;
        }

        .family-card-actions .btn i {
            background: transparent !important;
            border-radius: 0 !important;
            box-shadow: none !important;
            color: #ffffff !important;
            display: inline !important;
            font-size: 14px !important;
            height: auto !important;
            width: auto !important;
        }

        .family-chips {
            display: flex;
            flex-wrap: wrap;
            gap: 5px;
            margin: 2px 0 4px;
        }

        .family-chip {
            align-items: center;
            background: #eef5f3;
            border: 1px solid #c4d9d5;
            border-radius: 999px;
            color: var(--primary);
            display: inline-flex;
            font-size: 11px;
            font-weight: 700;
            gap: 4px;
            padding: 3px 9px;
            white-space: nowrap;
        }

        .family-chip i {
            background: transparent !important;
            border-radius: 0 !important;
            box-shadow: none !important;
            color: var(--gold) !important;
            font-size: 11px !important;
            height: auto !important;
            width: auto !important;
        }

        .employee-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            justify-content: flex-end;
            margin-top: 16px;
        }

        .employee-select-row {
            cursor: pointer;
        }

        .photo-box {
            align-items: center;
            background: #f7f6f3;
            border: 1px solid var(--line);
            border-radius: 12px;
            display: flex;
            flex-direction: column;
            gap: 12px;
            padding: 18px 14px;
        }

        .photo-preview {
            align-items: center;
            background: linear-gradient(135deg, #e7f0ee, #edf5f3);
            border: 3px solid rgba(7, 58, 64, 0.18);
            border-radius: 50%;
            box-shadow: 0 6px 20px rgba(7, 58, 64, 0.13);
            color: var(--primary);
            display: flex;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 26px;
            font-weight: 850;
            height: 130px;
            justify-content: center;
            overflow: hidden;
            width: 130px;
        }

        .photo-preview i {
            color: rgba(7, 58, 64, 0.38);
            font-size: 42px;
        }

        .photo-preview img {
            height: 100%;
            object-fit: cover;
            width: 100%;
        }

        .employee-tabs-panel {
            background:
                linear-gradient(180deg, rgba(255, 255, 255, 0.96), rgba(250, 249, 246, 0.98));
            border-color: rgba(7, 58, 64, 0.14);
            box-shadow: 0 22px 54px rgba(32, 37, 38, 0.14);
            min-height: 340px;
        }

        .employee-detail-head {
            padding: 24px;
        }

        .employee-tabs-panel.is-reviewing .employee-detail-head {
            border-bottom: 1px solid rgba(222, 219, 213, 0.78);
            padding-bottom: 20px;
        }

        .employee-review-hero {
            align-items: center;
            background:
                linear-gradient(135deg, rgba(7, 58, 64, 0.96), rgba(11, 85, 91, 0.94)),
                linear-gradient(90deg, rgba(166, 144, 118, 0.20), transparent);
            border: 1px solid rgba(7, 58, 64, 0.26);
            border-radius: 8px;
            box-shadow: 0 16px 32px rgba(7, 58, 64, 0.18);
            color: #ffffff;
            display: none;
            gap: 16px;
            grid-template-columns: auto minmax(0, 1fr) auto;
            margin: 18px 0 16px;
            padding: 18px;
        }

        .employee-tabs-panel.is-reviewing .employee-review-hero {
            display: grid;
        }

        .employee-hero-avatar {
            align-items: center;
            background: rgba(255, 255, 255, 0.13);
            border: 1px solid rgba(255, 255, 255, 0.24);
            border-radius: 8px;
            color: #ffffff;
            display: inline-flex;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 24px;
            font-weight: 850;
            height: 68px;
            justify-content: center;
            overflow: hidden;
            width: 68px;
        }

        .employee-hero-avatar img {
            height: 100%;
            object-fit: cover;
            width: 100%;
        }

        .employee-hero-title {
            display: block;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 24px;
            font-weight: 850;
            line-height: 1.1;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        .employee-hero-meta {
            color: rgba(255, 255, 255, 0.78);
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-top: 10px;
        }

        .employee-hero-chip {
            align-items: center;
            background: rgba(255, 255, 255, 0.10);
            border: 1px solid rgba(255, 255, 255, 0.18);
            border-radius: 999px;
            display: inline-flex;
            font-size: 12px;
            font-weight: 750;
            gap: 6px;
            padding: 6px 10px;
        }

        .employee-hero-action {
            align-self: start;
        }

        .employee-tabs-panel.is-reviewing .employee-search-panel,
        .employee-tabs-panel.is-reviewing .employee-results-wrap {
            display: none;
        }

        .employee-tabs-panel.is-reviewing .employee-detail-tabs {
            margin-top: 0;
        }

        .employee-search-panel {
            background:
                linear-gradient(180deg, #ffffff, #f7f6f3);
            border: 1px solid rgba(222, 219, 213, 0.92);
            border-radius: 8px;
            margin-bottom: 18px;
            padding: 18px;
            box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.85);
        }

        .filter-tabs {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-bottom: 14px;
        }

        .filter-tab {
            background: #ffffff;
            border: 1px solid var(--line);
            border-radius: 8px;
            color: var(--primary);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 12px;
            font-weight: 850;
            min-height: 38px;
            padding: 8px 12px;
            transition: background 0.15s ease, border-color 0.15s ease, color 0.15s ease, transform 0.15s ease;
        }

        .filter-tab.active {
            background: var(--primary);
            border-color: var(--primary);
            color: #ffffff;
        }

        .filter-tab:hover {
            border-color: rgba(7, 58, 64, 0.32);
            transform: translateY(-1px);
        }

        .search-actions {
            display: grid;
            gap: 10px;
            grid-template-columns: minmax(0, 1fr) auto auto;
        }

        .employee-detail-tabs {
            background: #f3f1ec;
            border: 1px solid rgba(222, 219, 213, 0.90);
            border-radius: 8px;
            display: grid;
            gap: 6px;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            margin-top: 14px;
            padding: 6px;
        }

        .employee-tabs-panel .employee-detail-tabs,
        .employee-tabs-panel .detail-pane,
        .employee-tabs-panel .employee-review-hero {
            display: none !important;
        }

        .detail-tab {
            align-items: center;
            background: #ffffff;
            border: 1px solid transparent;
            border-radius: 8px;
            color: var(--primary);
            display: inline-flex;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 13px;
            font-weight: 850;
            gap: 10px;
            justify-content: center;
            min-height: 48px;
            padding: 10px 12px;
            transition: background 0.15s ease, box-shadow 0.15s ease, color 0.15s ease, transform 0.15s ease;
        }

        .detail-tab.active {
            background: var(--primary);
            border-color: var(--primary);
            box-shadow: 0 8px 20px rgba(7, 58, 64, 0.22);
            color: #ffffff;
        }

        .detail-tab:disabled {
            color: #aaa39a;
            cursor: not-allowed;
            opacity: 0.58;
        }

        .detail-pane {
            display: none;
            padding: 22px 24px 24px;
        }

        .detail-pane.active {
            display: block;
        }

        .detail-card-grid,
        .family-card-grid {
            display: grid;
            gap: 14px;
        }

        .detail-card-grid {
            grid-template-columns: repeat(2, minmax(0, 1fr));
        }

        .family-card-grid {
            grid-template-columns: repeat(3, minmax(0, 1fr));
        }

        #empleadoFamiliaresFormPane .family-card-grid {
            grid-template-columns: repeat(2, minmax(0, 1fr));
        }

        .detail-info-card,
        .family-info-card {
            background:
                linear-gradient(180deg, #ffffff, #fbfaf8);
            border: 1px solid rgba(222, 219, 213, 0.96);
            border-radius: 8px;
            box-shadow: 0 10px 22px rgba(32, 37, 38, 0.07);
            min-height: 106px;
            overflow: hidden;
            padding: 16px;
            position: relative;
            transition: border-color 0.15s ease, box-shadow 0.15s ease, transform 0.15s ease;
        }

        .detail-info-card::before,
        .family-info-card::before {
            background: linear-gradient(180deg, var(--primary), var(--gold));
            content: "";
            height: 100%;
            left: 0;
            position: absolute;
            top: 0;
            width: 4px;
        }

        .detail-info-card:hover,
        .family-info-card:hover {
            border-color: rgba(7, 58, 64, 0.22);
            box-shadow: 0 14px 26px rgba(32, 37, 38, 0.10);
            transform: translateY(-1px);
        }

        .detail-info-card {
            align-items: center;
            display: grid;
            gap: 14px;
            grid-template-columns: 48px minmax(0, 1fr);
        }

        .detail-info-card i,
        .family-info-card i {
            align-items: center;
            background: linear-gradient(135deg, #e7f0ee, #f3efe7);
            border-radius: 8px;
            box-shadow: inset 0 0 0 1px rgba(7, 58, 64, 0.07);
            color: var(--primary);
            display: inline-flex;
            font-size: 20px;
            height: 48px;
            justify-content: center;
            width: 48px;
        }

        .detail-info-card span,
        .family-info-card span {
            color: #77746e;
            display: block;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 12px;
            font-weight: 750;
            letter-spacing: 0.04em;
            margin-bottom: 3px;
            text-transform: uppercase;
        }

        .detail-info-card strong,
        .family-info-card strong {
            color: var(--ink);
            display: block;
            font-size: 18px;
            font-weight: 760;
            line-height: 1.25;
            overflow-wrap: anywhere;
        }

        .family-info-card {
            display: grid;
            gap: 10px;
        }

        .family-info-head {
            align-items: center;
            display: grid;
            gap: 10px;
            grid-template-columns: 48px minmax(0, 1fr);
        }

        @media (max-width: 900px) {
            .topbar-inner {
                grid-template-columns: 1fr;
            }

            .topbar-actions {
                justify-content: flex-start;
            }

            .module-tabs {
                grid-template-columns: 1fr;
            }

            .detail-card-grid,
            .family-card-grid,
            .employee-detail-tabs {
                grid-template-columns: 1fr;
            }

            .employee-review-hero {
                grid-template-columns: auto minmax(0, 1fr);
            }

            .employee-hero-action {
                grid-column: 1 / -1;
            }
        }

        .employee-tabs-panel .table {
            border-collapse: separate;
            border-spacing: 0 8px;
        }

        .employee-tabs-panel .table thead th {
            background: transparent;
            border: 0;
            padding-bottom: 6px;
        }

        .employee-tabs-panel .table tbody tr {
            background: #ffffff;
            box-shadow: 0 0 0 1px var(--line);
            transition: box-shadow 0.15s ease, transform 0.15s ease;
        }

        .employee-tabs-panel .table tbody tr:hover {
            box-shadow: 0 10px 22px rgba(32, 37, 38, 0.10), 0 0 0 1px rgba(7, 58, 64, 0.20);
            transform: translateY(-1px);
        }

        .employee-tabs-panel .table tbody td {
            border-top: 0;
            padding: 12px 14px;
        }

        .employee-tabs-panel .table tbody tr td:first-child {
            border-bottom-left-radius: 8px;
            border-top-left-radius: 8px;
        }

        .employee-tabs-panel .table tbody tr td:last-child {
            border-bottom-right-radius: 8px;
            border-top-right-radius: 8px;
        }

        .detail-photo-card {
            align-items: center;
            grid-column: 1 / -1;
            grid-template-columns: 140px minmax(0, 1fr);
            min-height: 180px;
            padding: 18px;
        }

        .detail-photo-card > i {
            display: none;
        }

        .employee-photo-large {
            align-items: center;
            background:
                linear-gradient(135deg, #e7f0ee, #f7f2e8);
            border: 1px solid rgba(7, 58, 64, 0.14);
            border-radius: 8px;
            color: var(--primary);
            display: inline-flex;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 28px;
            font-weight: 850;
            height: 140px;
            justify-content: center;
            overflow: hidden;
            position: relative;
            width: 140px;
        }

        .employee-photo-large img {
            height: 100%;
            object-fit: cover;
            position: absolute;
            inset: 0;
            width: 100%;
        }

        .employee-photo-large span {
            align-items: center;
            display: inline-flex;
            height: 100%;
            justify-content: center;
            width: 100%;
        }

        .photo-detail-copy span {
            color: #77746e;
            display: block;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 12px;
            font-weight: 750;
            letter-spacing: 0.04em;
            text-transform: uppercase;
        }

        .photo-detail-copy strong {
            color: var(--ink);
            display: block;
            font-size: 22px;
            font-weight: 800;
            line-height: 1.2;
            margin-top: 6px;
        }

        .photo-detail-copy small {
            color: #77746e;
            display: block;
            margin-top: 8px;
        }

        .employee-results-wrap {
            margin-top: 16px;
        }

        .home-grid {
            display: grid;
            gap: 18px;
            grid-template-columns: 1.25fr 0.75fr;
        }

        .welcome-panel {
            background:
                linear-gradient(135deg, rgba(7, 58, 64, 0.96), rgba(11, 85, 91, 0.92)),
                linear-gradient(90deg, rgba(166, 144, 118, 0.22), transparent);
            color: #ffffff;
            padding: 34px;
        }

        .welcome-panel h2 {
            color: #ffffff;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            font-size: 34px;
            font-weight: 850;
            margin-bottom: 12px;
        }

        .welcome-panel p {
            color: rgba(255, 255, 255, 0.78);
            margin-bottom: 24px;
            max-width: 680px;
        }

        .home-actions {
            display: grid;
            gap: 12px;
            grid-template-columns: repeat(2, minmax(0, 1fr));
        }

        .action-tile {
            background: rgba(255, 255, 255, 0.11);
            border: 1px solid rgba(255, 255, 255, 0.18);
            border-radius: 8px;
            box-shadow: inset 0 0 0 1px rgba(255, 255, 255, 0.04);
            padding: 18px;
        }

        .action-tile i {
            color: #d8c6ae;
            font-size: 24px;
        }

        .action-tile strong {
            color: #ffffff;
            display: block;
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
            margin-top: 10px;
        }

        .action-tile span {
            color: rgba(255, 255, 255, 0.72);
            display: block;
            font-size: 13px;
            margin-top: 5px;
        }

        .status-panel {
            background: linear-gradient(180deg, #ffffff, #fbfaf7);
            padding: 24px;
        }

        .status-item {
            background: #f7f6f3;
            border: 1px solid var(--line);
            border-radius: 8px;
            margin-bottom: 10px;
            padding: 14px;
        }

        .status-item:last-child {
            margin-bottom: 0;
        }

        .status-item span {
            color: #79766f;
            display: block;
            font-size: 13px;
        }

        .status-item strong {
            color: var(--primary);
            font-family: "Bahnschrift", "Segoe UI", Arial, sans-serif;
        }

        @media (max-width: 900px) {
            .page-head,
            .panel-header {
                align-items: stretch;
                flex-direction: column;
            }

            .home-grid {
                grid-template-columns: 1fr;
            }

            .home-actions {
                grid-template-columns: 1fr;
            }

            .employee-crud-grid,
            .employee-section-grid,
            .employee-form-tabs,
            .employee-form-row,
            .department-card,
            .cargo-workspace,
            .cargo-controls,
            .cargo-detail-grid,
            .cargo-actions,
            .search-actions {
                grid-template-columns: 1fr;
            }

            .result-actions {
                justify-content: flex-start;
            }

            .search-box {
                max-width: none;
            }
        }
    </style>
</head>
<body>
<header class="topbar">
    <div class="container topbar-inner">
        <div class="brand-lockup">
            <span class="brand-symbol">
                <img class="brand-logo" src="${pageContext.request.contextPath}/img/monster-logo.png" alt="Monster">
            </span>
            <div>
                <div class="brand-name">Monster Enterprise</div>
                <div class="brand-subtitle">Talento humano, cargos y estructura organizacional</div>
                <div class="brand-product-line">
                    <span>Gestión integral</span>
                    <span class="brand-dot"></span>
                    <span>Panel empresarial</span>
                </div>
            </div>
        </div>
        <div class="topbar-actions">
            <span class="role-pill"><i class="bi bi-shield-check"></i><%= puedeGestionarDepartamentos ? "RRHH" : "Acceso base" %></span>
            <span class="session-pill"><i class="bi bi-person-circle"></i><%= codigoUsuario.isBlank() ? "Usuario" : codigoUsuario %></span>
            <a class="btn btn-sm" style="background:rgba(166,144,118,.18);border:1px solid rgba(166,144,118,.4);color:#fff;border-radius:8px;padding:6px 14px;display:inline-flex;align-items:center;gap:6px;font-family:'Bahnschrift','Segoe UI',Arial,sans-serif;font-weight:800;text-decoration:none" href="${pageContext.request.contextPath}/reportes">
                <i class="bi bi-bar-chart-fill"></i>
                Reportes
            </a>
            <a class="btn btn-exit btn-sm" href="${pageContext.request.contextPath}/logout">
                <i class="bi bi-box-arrow-right mr-1"></i>
                Salir
            </a>
        </div>
    </div>
</header>

<main class="container page-shell">
    <% if (puedeGestionarDepartamentos) { %>
    <nav class="module-tabs" aria-label="Módulos RR. HH.">
        <button class="module-tab active" type="button" data-tab-target="empleadosTab">
            <i class="bi bi-people"></i>
            <span><strong class="module-title">Empleados</strong><span class="module-subtitle">Consulta, ficha y asignación</span></span>
        </button>
        <button class="module-tab" type="button" data-tab-target="departamentosTab">
            <i class="bi bi-diagram-3"></i>
            <span><strong class="module-title">Departamentos</strong><span class="module-subtitle">Áreas, responsables y control</span></span>
        </button>
        <button class="module-tab" type="button" data-tab-target="cargosTab">
            <i class="bi bi-person-badge"></i>
            <span><strong class="module-title">Cargos</strong><span class="module-subtitle">Roles por departamento</span></span>
        </button>
    </nav>

    <section class="tab-pane" id="departamentosTab">
    <section class="page-head">
        <div>
            <div class="page-kicker">Recursos humanos</div>
            <h1 class="page-title">Mantenimiento de Departamentos</h1>
            <p class="page-copy">Operaciones de consulta, registro, edición y eliminación.</p>
        </div>
        <button class="btn btn-main mt-3 mt-md-0" type="button" id="nuevoDepartamentoBtn">
            <i class="bi bi-plus-lg mr-1"></i>
            Nuevo departamento
        </button>
    </section>

    <div class="row">
        <div class="col-lg-8 mb-4">
            <section class="panel">
                <div class="panel-header">
                    <div>
                        <h2 class="panel-title">Listado</h2>
                        <p class="panel-copy">Departamentos registrados en la base de datos.</p>
                    </div>
                    <div class="search-box">
                        <div class="input-group">
                            <div class="input-group-prepend">
                                <span class="input-group-text"><i class="bi bi-search"></i></span>
                            </div>
                            <input class="form-control" id="buscarDepartamento" type="text" placeholder="Buscar departamento">
                        </div>
                    </div>
                </div>

                <div class="department-results" id="departamentosBody">
                    <div class="empty-row">Cargando departamentos...</div>
                </div>
            </section>
        </div>

        <div class="col-lg-4 mb-4 inline-crud-panel">
            <aside class="panel form-panel">
                <h2 id="formTitulo">Formulario</h2>
                <form id="departamentoForm" autocomplete="off">
                    <div class="form-group">
                        <label class="form-label" for="codigoDepartamento">Código</label>
                        <input class="form-control" id="codigoDepartamento" maxlength="3" value="xxx" readonly required>
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="nombreDepartamento">Nombre</label>
                        <input class="form-control" id="nombreDepartamento" maxlength="100" placeholder="Recursos Humanos" required>
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="numeroDepartamento">Número</label>
                        <input class="form-control" id="numeroDepartamento" placeholder="Automático" readonly>
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="codigoEmpleadoJefe">Responsable</label>
                        <input class="form-control" id="codigoEmpleadoJefe" list="empleadosList" maxlength="3" placeholder="xxx" required>
                        <datalist id="empleadosList"></datalist>
                        <div class="form-help-row">
                            <small class="text-muted">Use Elegir empleado para seleccionar un responsable válido.</small>
                            <button class="mini-link" id="verEmpleadosBtn" type="button">Elegir empleado</button>
                        </div>
                        <div class="employee-card" id="empleadoJefeInfo">
                            <strong>Responsable</strong>
                            <span>Seleccione un código de empleado.</span>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="fechaInicioJefatura">Fecha asignación</label>
                        <input class="form-control" id="fechaInicioJefatura" type="date" readonly required>
                        <small class="text-muted">Se captura automáticamente con la fecha actual.</small>
                    </div>
                    <div class="d-flex">
                        <button class="btn btn-main flex-fill mr-2" type="submit">
                            <i class="bi bi-save mr-1"></i>
                            Guardar
                        </button>
                        <button class="btn btn-soft" type="button" id="limpiarFormBtn" title="Limpiar formulario">
                            <i class="bi bi-x-lg"></i>
                        </button>
                    </div>
                </form>
            </aside>
        </div>
    </div>
    </section>

    <section class="tab-pane" id="cargosTab">
        <section class="page-head">
            <div>
                <div class="page-kicker">Modelo de negocio</div>
                <h1 class="page-title">Gestión de Cargos</h1>
                <p class="page-copy">Cargos por departamento para asignarlos directamente al registrar empleados.</p>
            </div>
        </section>

        <section class="panel">
            <div class="panel-header">
                <div>
                    <h2 class="panel-title">Mantenimiento de cargos</h2>
                    <p class="panel-copy">Seleccione un departamento, mantenga sus cargos y asigne esos cargos a empleados.</p>
                </div>
            </div>

            <div class="cargo-workspace">
                <div class="cargo-toolbar">
                    <h3>Catálogo por departamento</h3>
                    <div class="cargo-toolbar-actions">
                        <button class="btn btn-main" type="button" id="nuevoCargoBtn">
                            <i class="bi bi-plus-lg mr-1"></i>
                            Nuevo cargo
                        </button>
                        <button class="btn btn-soft" type="button" id="editarCargoBtn">
                            <i class="bi bi-pencil-square mr-1"></i>
                            Editar
                        </button>
                        <button class="btn btn-danger-soft" type="button" id="eliminarCargoBtn">
                            <i class="bi bi-trash3 mr-1"></i>
                            Eliminar
                        </button>
                    </div>
                </div>
                <div class="cargo-controls">
                    <div>
                        <label class="form-label" for="cargoDepartamentoFiltro">Departamento</label>
                        <select class="form-control" id="cargoDepartamentoFiltro">
                            <option value="">Todos</option>
                        </select>
                    </div>
                    <div>
                        <label class="form-label" for="buscarCargo">Buscar por cargo</label>
                        <div class="input-group">
                            <div class="input-group-prepend">
                                <span class="input-group-text"><i class="bi bi-search"></i></span>
                            </div>
                            <input class="form-control" id="buscarCargo" type="text" placeholder="Código o descripción">
                        </div>
                    </div>
                </div>
                <div class="form-group mb-0">
                    <label class="form-label" for="cargosListBox">Cargos del departamento</label>
                    <div class="cargo-list" id="cargosListBox"></div>
                </div>
                <div class="cargo-note">
                    El cargo Jefe de Departamento se mantiene como base del departamento. Los cargos adicionales se crean, editan o eliminan desde los botones superiores.
                </div>
            </div>
        </section>
    </section>

    <section class="tab-pane active" id="empleadosTab">
        <section class="page-head">
            <div>
                <div class="page-kicker">Talento humano</div>
                <h1 class="page-title">Mantenimiento de Empleados</h1>
                <p class="page-copy">Registro, consulta, edición y eliminación de empleados.</p>
            </div>
        </section>

        <section class="panel employee-crud-panel inline-crud-panel">
            <h2 class="employee-crud-title" id="empleadoFormTitulo">CRUD Empleado</h2>
            <form id="empleadoForm" autocomplete="off" novalidate>
                <div class="employee-crud-grid">
                    <div class="employee-form-main">
                        <div class="employee-form-row">
                            <label class="form-label" for="empleadoCodigo">Código:</label>
                            <input class="form-control" id="empleadoCodigo" maxlength="3" value="xxx" readonly required>
                        </div>
                        <div class="employee-form-row">
                            <label class="form-label" for="empleadoApellidos">Apellidos:</label>
                            <input class="form-control" id="empleadoApellidos" maxlength="80" placeholder="Gomez Ortiz" required>
                        </div>
                        <div class="employee-form-row">
                            <label class="form-label" for="empleadoPrimerNombre">Nombres:</label>
                            <div class="row">
                                <div class="col-md-6 mb-2 mb-md-0">
                                    <input class="form-control" id="empleadoPrimerNombre" maxlength="40" placeholder="Primer nombre" required>
                                </div>
                                <div class="col-md-6">
                                    <input class="form-control" id="empleadoSegundoNombre" maxlength="40" placeholder="Segundo nombre" required>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="photo-box">
                        <div class="photo-preview" id="empleadoFotoPreview">
                            <i class="bi bi-person"></i>
                        </div>
                        <label class="btn btn-soft w-100" for="empleadoFoto" style="cursor:pointer;font-size:12px;text-align:center;padding:7px 10px;">
                            <i class="bi bi-upload mr-1"></i>Subir foto
                        </label>
                        <input class="d-none" id="empleadoFoto" type="file" accept=".jpg,.jpeg,.png,.gif,.webp,image/jpeg,image/png,image/gif,image/webp">
                        <small class="text-muted text-center" style="font-size:11px;line-height:1.3">JPG, PNG<br>GIF o WEBP</small>
                    </div>
                </div>
                <div class="employee-section-grid">
                    <div class="employee-form-tabs" aria-label="Secciones del empleado">
                        <button class="employee-form-tab" type="button" data-employee-form-target="empleadoDatosGeneralesFormPane">
                            <i class="bi bi-person-lines-fill"></i>
                            Datos generales
                        </button>
                        <button class="employee-form-tab" type="button" data-employee-form-target="empleadoFuncionFormPane">
                            <i class="bi bi-diagram-3"></i>
                            Función
                        </button>
                        <button class="employee-form-tab" type="button" data-employee-form-target="empleadoFamiliaresFormPane">
                            <i class="bi bi-people"></i>
                            Datos familiares
                        </button>
                    </div>
                    <section class="employee-fieldset employee-form-pane" id="empleadoDatosGeneralesFormPane">
                        <h3 class="employee-fieldset-title"><i class="bi bi-person-lines-fill"></i>Datos generales</h3>
                        <div class="employee-mini-table">
                            <div class="employee-form-row">
                                <label class="form-label" for="empleadoCedula">Cédula:</label>
                                <input class="form-control" id="empleadoCedula" maxlength="10" placeholder="0102030405" required>
                            </div>
                            <div class="employee-form-row">
                                <label class="form-label" for="empleadoTelefono">Teléfono:</label>
                                <input class="form-control" id="empleadoTelefono" maxlength="15" placeholder="0999999999" required>
                            </div>
                            <div class="employee-form-row">
                                <label class="form-label" for="empleadoEmail">Email:</label>
                                <input class="form-control" id="empleadoEmail" type="email" maxlength="100" placeholder="correo@monster.edu.ec" required>
                            </div>
                            <div class="employee-form-row">
                                <label class="form-label" for="empleadoNacimiento">Fecha nacimiento:</label>
                                <input class="form-control" id="empleadoNacimiento" type="date" required>
                            </div>
                            <div class="employee-form-row">
                                <label class="form-label" for="empleadoDireccion">Dirección:</label>
                                <input class="form-control" id="empleadoDireccion" maxlength="200" placeholder="Dirección domiciliaria" required>
                            </div>
                        </div>
                    </section>
                    <section class="employee-fieldset employee-form-pane" id="empleadoFuncionFormPane">
                        <h3 class="employee-fieldset-title"><i class="bi bi-diagram-3"></i>Función</h3>
                        <div class="employee-mini-table">
                            <div class="employee-form-row">
                                <label class="form-label" for="empleadoDepartamento">Departamento:</label>
                                <select class="form-control" id="empleadoDepartamento" required></select>
                            </div>
                            <div class="employee-form-row">
                                <label class="form-label" for="empleadoCargo">Cargo:</label>
                                <select class="form-control" id="empleadoCargo" required></select>
                            </div>
                        </div>
                    </section>
                    <section class="employee-fieldset employee-form-pane" id="empleadoFamiliaresFormPane">
                        <h3 class="employee-fieldset-title"><i class="bi bi-people"></i>Datos familiares</h3>
                        <div class="family-card-grid" id="empleadoFamiliaresBody">
                            <div class="empty-row">Seleccione un empleado.</div>
                        </div>
                        <div class="family-crud-toolbar">
                            <button class="btn btn-main btn-sm" type="button" id="nuevoFamiliarBtn">
                                <i class="bi bi-person-plus mr-1"></i>
                                Crear
                            </button>
                        </div>
                    </section>
                </div>
                <div class="employee-actions">
                    <button class="btn btn-main mr-2" type="submit">
                        <i class="bi bi-save mr-1"></i>
                        Guardar
                    </button>
                    <button class="btn btn-soft mr-2" type="button" id="nuevoEmpleadoBtn">
                        <i class="bi bi-person-plus mr-1"></i>
                        Nuevo
                    </button>
                    <button class="btn btn-soft" type="button" id="limpiarEmpleadoBtn" title="Limpiar formulario">
                        <i class="bi bi-x-lg"></i>
                    </button>
                </div>
            </form>
        </section>

        <section class="panel employee-tabs-panel mt-4">
            <div class="employee-detail-head">
                <div class="panel-header px-0 pt-0">
                    <div>
                        <h2 class="panel-title" id="empleadoDetalleTitulo">Empleados registrados</h2>
                        <p class="panel-copy" id="empleadoDetalleSubtitulo">Seleccione un empleado de la tabla para cargarlo en el formulario superior.</p>
                    </div>
                    <button class="btn btn-soft d-none" type="button" id="volverBusquedaEmpleadoBtn">
                        <i class="bi bi-arrow-left mr-1"></i>
                        Buscar otro
                    </button>
                </div>
                <div class="employee-search-panel">
                    <div class="filter-tabs" aria-label="Criterios de búsqueda de empleado">
                        <button class="filter-tab active" type="button" data-employee-filter="codigo">Código</button>
                        <button class="filter-tab" type="button" data-employee-filter="apellidos">Apellidos</button>
                        <button class="filter-tab" type="button" data-employee-filter="nombres">Nombres</button>
                        <button class="filter-tab" type="button" data-employee-filter="cedula">Cédula</button>
                        <button class="filter-tab" type="button" data-employee-filter="email">Email</button>
                    </div>
                    <div class="search-actions">
                        <div class="input-group">
                            <div class="input-group-prepend">
                                <span class="input-group-text"><i class="bi bi-search"></i></span>
                            </div>
                            <input class="form-control" id="buscarEmpleadoCrud" type="text" placeholder="Buscar por codigo">
                        </div>
                        <button class="btn btn-main" type="button" id="buscarEmpleadoBtn">
                            <i class="bi bi-search mr-1"></i>
                            Buscar
                        </button>
                        <button class="btn btn-soft" type="button" id="limpiarBusquedaEmpleadoBtn">
                            <i class="bi bi-eraser mr-1"></i>
                            Limpiar
                        </button>
                    </div>
                </div>
                <div class="employee-review-hero" id="empleadoReviewHero">
                    <span class="employee-hero-avatar" id="empleadoHeroAvatar">
                        <i class="bi bi-person"></i>
                    </span>
                    <div>
                        <strong class="employee-hero-title" id="empleadoHeroNombre">Empleado</strong>
                        <div class="employee-hero-meta" id="empleadoHeroMeta"></div>
                    </div>
                    <div class="employee-hero-action">
                        <span class="badge-soft"><i class="bi bi-check2-circle mr-1"></i>En revisión</span>
                    </div>
                </div>
                <div class="employee-detail-tabs">
                        <button class="detail-tab active" type="button" data-detail-target="datosGeneralesPane" disabled>
                            <i class="bi bi-person-vcard"></i>
                            Datos del empleado
                        </button>
                        <button class="detail-tab" type="button" data-detail-target="funcionCargoPane" disabled>
                            <i class="bi bi-diagram-3"></i>
                            Función / cargo
                        </button>
                        <button class="detail-tab" type="button" data-detail-target="familiaresPane" disabled>
                            <i class="bi bi-people"></i>
                            Datos familiares
                        </button>
                </div>
                <div class="table-responsive employee-results-wrap">
                    <table class="table">
                        <thead>
                        <tr>
                            <th>Código</th>
                            <th>Foto</th>
                            <th>Apellidos</th>
                            <th>Nombres</th>
                            <th class="text-right">Acciones</th>
                        </tr>
                        </thead>
                        <tbody id="empleadosCrudBody">
                        <tr>
                            <td colspan="5" class="empty-row">Cargando empleados...</td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </div>
            <div class="detail-pane active" id="datosGeneralesPane">
                <div class="detail-card-grid" id="empleadoDatosGeneralesBody">
                    <div class="empty-row">Seleccione un empleado.</div>
                </div>
            </div>
            <div class="detail-pane" id="funcionCargoPane">
                <div class="detail-card-grid" id="empleadoFuncionBody">
                    <div class="empty-row">Seleccione un empleado.</div>
                </div>
            </div>
            <div class="detail-pane" id="familiaresPane">
                <div class="family-card-grid">
                    <div class="empty-row">Sin registros familiares.</div>
                </div>
            </div>
        </section>
    </section>
    <% } else { %>
    <section class="page-head">
        <div>
            <div class="page-kicker">Monster Enterprise</div>
            <h1 class="page-title">Centro de trabajo</h1>
            <p class="page-copy">Tu sesión fue validada correctamente.</p>
        </div>
    </section>

    <section class="home-grid">
        <div class="panel welcome-panel">
            <h2>Hola, <%= codigoUsuario.isBlank() ? "usuario" : codigoUsuario %></h2>
            <p>Monster Enterprise organiza empleados, departamentos y cargos desde una experiencia centralizada. Los módulos administrativos aparecen según el perfil asignado.</p>
            <div class="home-actions">
                <div class="action-tile">
                    <i class="bi bi-person-check"></i>
                    <strong>Sesión activa</strong>
                    <span>Acceso validado en el sistema.</span>
                </div>
                <div class="action-tile">
                    <i class="bi bi-shield-lock"></i>
                    <strong>Permisos controlados</strong>
                    <span>El CRUD de empleados requiere perfil RRHH.</span>
                </div>
            </div>
        </div>
        <aside class="panel status-panel">
            <div class="status-item">
                <span>Usuario</span>
                <strong><%= codigoUsuario.isBlank() ? "Usuario" : codigoUsuario %></strong>
            </div>
            <div class="status-item">
                <span>Módulo actual</span>
                <strong>Inicio</strong>
            </div>
            <div class="status-item">
                <span>Gestión de empleados</span>
                <strong>No disponible para este perfil</strong>
            </div>
        </aside>
    </section>
    <% } %>
</main>

<script src="${pageContext.request.contextPath}/lib/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/lib/sweetalert2/sweetalert2.all.min.js"></script>
<% if (puedeGestionarDepartamentos) { %>
<script>
    const apiDepartamentos = "${pageContext.request.contextPath}/api/departamentos";
    const apiEmpleados = "${pageContext.request.contextPath}/api/empleados/jefatura-disponibles";
    const apiEmpleadosCrud = "${pageContext.request.contextPath}/api/empleados";
    const apiCargos = "${pageContext.request.contextPath}/api/cargos";
    const apiFamiliaresCatalogos = "${pageContext.request.contextPath}/api/empleados/familiares/catalogos";
    let departamentos = [];
    let empleados = [];
    let empleadosCrud = [];
    let cargos = [];
    let familiaresCatalogos = {generos: [], parentescos: []};
    let editando = false;
    let empleadoEditando = false;
    let empleadoSeleccionado = null;
    let familiarSeleccionadoCodigo = "";
    let departamentosInicializados = false;
    let cargosInicializados = false;
    let empleadoFiltroCampo = "codigo";

    const form = document.getElementById("departamentoForm");
    const codigo = document.getElementById("codigoDepartamento");
    const nombre = document.getElementById("nombreDepartamento");
    const numero = document.getElementById("numeroDepartamento");
    const fecha = document.getElementById("fechaInicioJefatura");
    const jefe = document.getElementById("codigoEmpleadoJefe");
    const body = document.getElementById("departamentosBody");
    const buscar = document.getElementById("buscarDepartamento");
    const empleadosList = document.getElementById("empleadosList");
    const empleadoJefeInfo = document.getElementById("empleadoJefeInfo");
    const empleadoForm = document.getElementById("empleadoForm");
    const empleadoCodigo = document.getElementById("empleadoCodigo");
    const empleadoApellidos = document.getElementById("empleadoApellidos");
    const empleadoPrimerNombre = document.getElementById("empleadoPrimerNombre");
    const empleadoSegundoNombre = document.getElementById("empleadoSegundoNombre");
    const empleadoDepartamento = document.getElementById("empleadoDepartamento");
    const empleadoCargo = document.getElementById("empleadoCargo");
    const empleadoFoto = document.getElementById("empleadoFoto");
    const empleadoCedula = document.getElementById("empleadoCedula");
    const empleadoEmail = document.getElementById("empleadoEmail");
    const empleadoTelefono = document.getElementById("empleadoTelefono");
    const empleadoNacimiento = document.getElementById("empleadoNacimiento");
    const empleadoDireccion = document.getElementById("empleadoDireccion");
    const empleadoFotoPreview = document.getElementById("empleadoFotoPreview");
    const empleadosCrudBody = document.getElementById("empleadosCrudBody");
    const buscarEmpleadoCrud = document.getElementById("buscarEmpleadoCrud");
    const buscarEmpleadoBtn = document.getElementById("buscarEmpleadoBtn");
    const limpiarBusquedaEmpleadoBtn = document.getElementById("limpiarBusquedaEmpleadoBtn");
    const empleadosPanel = document.querySelector(".employee-tabs-panel");
    const volverBusquedaEmpleadoBtn = document.getElementById("volverBusquedaEmpleadoBtn");
    const buscarCargo = document.getElementById("buscarCargo");
    const cargoDepartamentoFiltro = document.getElementById("cargoDepartamentoFiltro");
    const cargosListBox = document.getElementById("cargosListBox");
    let cargoSeleccionadoCodigo = "";

    document.addEventListener("DOMContentLoaded", iniciarModuloEmpleados);
    document.querySelectorAll(".module-tab").forEach(function (boton) {
        boton.addEventListener("click", function () {
            activarModulo(boton.dataset.tabTarget);
        });
    });
    document.querySelectorAll(".detail-tab").forEach(function (boton) {
        boton.addEventListener("click", function () {
            if (boton.disabled) {
                return;
            }
            activarDetalleEmpleado(boton.dataset.detailTarget);
        });
    });
    document.querySelectorAll(".filter-tab").forEach(function (boton) {
        boton.addEventListener("click", function () {
            activarFiltroEmpleado(boton.dataset.employeeFilter);
        });
    });
    document.querySelectorAll(".employee-form-tab").forEach(function (boton) {
        boton.addEventListener("click", function () {
            activarFormularioEmpleadoPane(boton.dataset.employeeFormTarget);
        });
    });
    document.getElementById("nuevoDepartamentoBtn").addEventListener("click", function () {
        abrirModalDepartamento(null);
    });
    const nuevoEmpleadoModalBtn = document.getElementById("nuevoEmpleadoModalBtn");
    if (nuevoEmpleadoModalBtn) {
        nuevoEmpleadoModalBtn.addEventListener("click", function () {
            limpiarEmpleadoFormulario();
            document.querySelector(".employee-crud-panel").scrollIntoView({behavior: "smooth", block: "start"});
        });
    }
    document.getElementById("limpiarFormBtn").addEventListener("click", limpiarFormulario);
    document.getElementById("verEmpleadosBtn").addEventListener("click", mostrarEmpleados);
    document.getElementById("nuevoEmpleadoBtn").addEventListener("click", limpiarEmpleadoFormulario);
    document.getElementById("limpiarEmpleadoBtn").addEventListener("click", limpiarEmpleadoFormulario);
    document.getElementById("nuevoFamiliarBtn").addEventListener("click", abrirNuevoFamiliar);
    document.getElementById("nuevoCargoBtn").addEventListener("click", abrirModalNuevoCargo);
    document.getElementById("editarCargoBtn").addEventListener("click", abrirModalEditarCargo);
    document.getElementById("eliminarCargoBtn").addEventListener("click", abrirModalEliminarCargo);
    buscar.addEventListener("input", function () {
        pintarDepartamentos(filtrarDepartamentos(buscar.value));
    });
    buscarCargo.addEventListener("input", function () {
        pintarCargos(filtrarCargos());
    });
    cargoDepartamentoFiltro.addEventListener("change", function () {
        pintarCargos(filtrarCargos());
    });
    cargosListBox.addEventListener("click", function (event) {
        const fila = event.target.closest("[data-cargo-codigo]");
        if (!fila) {
            return;
        }
        cargoSeleccionadoCodigo = fila.dataset.cargoCodigo;
        pintarCargos(filtrarCargos());
    });
    empleadoDepartamento.addEventListener("change", function () {
        pintarCargosEmpleado();
    });
    buscarEmpleadoBtn.addEventListener("click", buscarEmpleadosCrud);
    limpiarBusquedaEmpleadoBtn.addEventListener("click", limpiarBusquedaEmpleado);
    volverBusquedaEmpleadoBtn.addEventListener("click", limpiarBusquedaEmpleado);
    buscarEmpleadoCrud.addEventListener("keydown", function (event) {
        if (event.key === "Enter") {
            event.preventDefault();
            buscarEmpleadosCrud();
        }
    });
    codigo.addEventListener("input", function () {
        codigo.value = codigo.value.toUpperCase().replace(/[^A-Z0-9]/g, "").slice(0, 3);
    });
    nombre.addEventListener("input", function () {
        nombre.value = nombre.value.replace(/[0-9]/g, "");
    });
    jefe.addEventListener("input", function () {
        jefe.value = jefe.value.toUpperCase().replace(/[^A-Z0-9]/g, "").slice(0, 3);
        pintarEmpleadoJefe();
    });
    empleadoCodigo.addEventListener("input", function () {
        empleadoCodigo.value = empleadoCodigo.value.toUpperCase().replace(/[^A-Z0-9]/g, "").slice(0, 3);
    });
    empleadoFoto.addEventListener("change", function () {
        const archivo = archivoFotoSeleccionado(empleadoFoto);
        if (!archivo) {
            actualizarFotoPreview({foto: empleadoFoto.dataset.fotoActual || ""});
            return;
        }
        const mensaje = validarArchivoFoto(archivo);
        if (mensaje) {
            mostrarError(mensaje);
            empleadoFoto.value = "";
            actualizarFotoPreview({foto: empleadoFoto.dataset.fotoActual || ""});
            return;
        }
        actualizarFotoPreviewLocal(archivo);
    });
    [empleadoApellidos, empleadoPrimerNombre, empleadoSegundoNombre].forEach(function (input) {
        input.addEventListener("input", function () {
            input.value = input.value.replace(/[0-9]/g, "");
        });
    });
    fecha.value = fechaHoy();

    form.addEventListener("submit", async function (event) {
        event.preventDefault();

        const estabaEditando = editando;
        const departamento = {
            codigoDepartamento: editando ? codigo.value.trim().toUpperCase() : null,
            nombreDepartamento: nombre.value.trim(),
            numeroDepartamento: editando ? Number(numero.value) : null,
            fechaInicioJefatura: fechaHoy(),
            codigoEmpleadoJefe: jefe.value.trim().toUpperCase() || null
        };

        const mensajeValidacion = validarDepartamentoFormulario(departamento);
        if (mensajeValidacion) {
            abrirSeccionErrorEmpleado(mensajeValidacion);
            mostrarError(mensajeValidacion);
            return;
        }

        const url = estabaEditando ? apiDepartamentos + "/" + departamento.codigoDepartamento : apiDepartamentos;
        const metodo = estabaEditando ? "PUT" : "POST";
        const respuesta = await fetch(url, {
            method: metodo,
            headers: {"Content-Type": "application/json"},
            body: JSON.stringify(departamento)
        });

        if (!respuesta.ok) {
            mostrarError(await obtenerMensajeError(respuesta, "No se pudo guardar el departamento."));
            return;
        }

        const departamentoGuardado = await respuesta.json();
        await cargarDepartamentos();
        limpiarFormulario();
        Swal.fire({
            icon: "success",
            title: estabaEditando ? "Departamento actualizado" : "Departamento registrado",
            text: "Código: " + (departamentoGuardado.codigoDepartamento || "xxx"),
            confirmButtonColor: "#073a40"
        });
    });

    empleadoForm.addEventListener("submit", async function (event) {
        event.preventDefault();

        const estabaEditando = empleadoEditando;
        const empleado = leerEmpleadoFormulario();
        if (estabaEditando && empleadoProtegido(empleadoSeleccionado)) {
            // Forzar departamento y cargo originales — no se pueden cambiar
            empleado.codigoDepartamento = empleadoSeleccionado.codigoDepartamento;
            empleado.codigoCargo = empleadoSeleccionado.codigoCargo;
        }
        const mensajeValidacion = validarEmpleadoFormulario(empleado);
        if (mensajeValidacion) {
            mostrarError(mensajeValidacion);
            return;
        }

        const fotoSubida = await subirFotoSeleccionada(empleadoFoto);
        if (fotoSubida === false) {
            return;
        }
        empleado.foto = fotoSubida || empleado.foto;

        const url = estabaEditando ? apiEmpleadosCrud + "/" + empleado.codigoEmpleado : apiEmpleadosCrud;
        const metodo = estabaEditando ? "PUT" : "POST";
        const respuesta = await fetch(url, {
            method: metodo,
            headers: {"Content-Type": "application/json"},
            body: JSON.stringify(empleado)
        });

        if (!respuesta.ok) {
            mostrarError(await obtenerMensajeError(respuesta, "No se pudo guardar el empleado."));
            return;
        }

        const empleadoGuardado = await respuesta.json();
        await cargarEmpleadosCrud();
        await cargarEmpleados();
        limpiarEmpleadoFormulario();
        Swal.fire({
            icon: "success",
            title: estabaEditando ? "Empleado actualizado" : "Empleado registrado",
            text: "Código: " + (empleadoGuardado.codigoEmpleado || "xxx"),
            confirmButtonColor: "#073a40"
        });
    });

    async function iniciarModuloDepartamentos() {
        if (departamentosInicializados) {
            return;
        }

        departamentosInicializados = true;
        await cargarEmpleados();
        await cargarDepartamentos();
        pintarEmpleadoJefe();
    }

    async function iniciarModuloEmpleados() {
        await cargarDepartamentos();
        await cargarCargos();
        await cargarCatalogosFamiliares();
        await cargarEmpleadosCrud();
        pintarDepartamentosEmpleado();
        pintarCargosEmpleado();
        pintarDetalleEmpleado(null);
    }

    async function iniciarModuloCargos() {
        if (cargosInicializados) {
            return;
        }

        cargosInicializados = true;
        if (!departamentos.length) {
            await cargarDepartamentos();
        }
        await cargarCargos();
        pintarDepartamentosCargo();
    }

    function activarModulo(tabId) {
        document.querySelectorAll(".module-tab").forEach(function (boton) {
            boton.classList.toggle("active", boton.dataset.tabTarget === tabId);
        });
        document.querySelectorAll(".tab-pane").forEach(function (panel) {
            panel.classList.toggle("active", panel.id === tabId);
        });

        if (tabId === "departamentosTab") {
            iniciarModuloDepartamentos();
        }
        if (tabId === "cargosTab") {
            iniciarModuloCargos();
        }
    }

    function activarDetalleEmpleado(paneId) {
        document.querySelectorAll(".detail-tab").forEach(function (boton) {
            boton.classList.toggle("active", boton.dataset.detailTarget === paneId);
        });
        document.querySelectorAll(".detail-pane").forEach(function (panel) {
            panel.classList.toggle("active", panel.id === paneId);
        });
    }

    function activarFormularioEmpleadoPane(paneId) {
        document.querySelectorAll(".employee-form-tab").forEach(function (boton) {
            boton.classList.toggle("active", boton.dataset.employeeFormTarget === paneId);
        });
        document.querySelectorAll(".employee-form-pane").forEach(function (panel) {
            panel.classList.toggle("active", panel.id === paneId);
        });
    }

    function habilitarBotonesDetalleEmpleado(habilitado) {
        document.querySelectorAll(".detail-tab").forEach(function (boton) {
            boton.disabled = !habilitado;
        });

        if (!habilitado) {
            activarDetalleEmpleado("datosGeneralesPane");
        }
    }

    function entrarModoRevisionEmpleado() {
        empleadosPanel.classList.add("is-reviewing");
        volverBusquedaEmpleadoBtn.classList.remove("d-none");
    }

    function salirModoRevisionEmpleado() {
        empleadosPanel.classList.remove("is-reviewing");
        volverBusquedaEmpleadoBtn.classList.add("d-none");
    }

    function activarFiltroEmpleado(campo) {
        empleadoFiltroCampo = campo;
        document.querySelectorAll(".filter-tab").forEach(function (boton) {
            boton.classList.toggle("active", boton.dataset.employeeFilter === campo);
        });
        buscarEmpleadoCrud.placeholder = "Buscar por " + etiquetaFiltroEmpleado(campo).toLowerCase();
        buscarEmpleadoCrud.focus();
    }

    function etiquetaFiltroEmpleado(campo) {
        const etiquetas = {
            codigo: "Código",
            apellidos: "Apellidos",
            nombres: "Nombres",
            cedula: "Cédula",
            email: "Email"
        };
        return etiquetas[campo] || "Código";
    }

    async function cargarEmpleados() {
        const respuesta = await fetch(apiEmpleados);
        if (!respuesta.ok) {
            mostrarError("No se pudo cargar la lista de empleados.");
            return;
        }

        empleados = await respuesta.json();
        pintarListaEmpleadosDisponibles();
    }

    async function cargarEmpleadosCrud() {
        const respuesta = await fetch(apiEmpleadosCrud);
        if (!respuesta.ok) {
            mostrarError("No se pudo cargar la lista de empleados.");
            return;
        }

        empleadosCrud = await respuesta.json();
        if (buscarEmpleadoCrud.value.trim()) {
            buscarEmpleadosCrud();
        } else {
            pintarEmpleadosCrud(empleadosCrud);
        }
        if (empleadoSeleccionado) {
            const actualizado = buscarEmpleadoCrudPorCodigo(empleadoSeleccionado.codigoEmpleado);
            pintarDetalleEmpleado(actualizado || null);
        }
    }

    async function cargarCatalogosFamiliares() {
        const respuesta = await fetch(apiFamiliaresCatalogos);
        if (!respuesta.ok) {
            mostrarError("No se pudieron cargar los catálogos de familiares.");
            return;
        }

        familiaresCatalogos = await respuesta.json();
        pintarCatalogosFamiliares();
    }

    function pintarCatalogosFamiliares() {
    }

    async function cargarDepartamentos() {
        const respuesta = await fetch(apiDepartamentos);
        if (!respuesta.ok) {
            mostrarError(await obtenerMensajeError(respuesta, "No se pudo cargar la lista de departamentos."));
            return;
        }

        departamentos = await respuesta.json();
        pintarDepartamentos(filtrarDepartamentos(buscar.value));
        actualizarNumeroAutomatico();
        pintarListaEmpleadosDisponibles();
        pintarDepartamentosCargo();
        pintarDepartamentosEmpleado();
    }

    async function cargarCargos() {
        const respuesta = await fetch(apiCargos);
        if (!respuesta.ok) {
            mostrarError(await obtenerMensajeError(respuesta, "No se pudo cargar la lista de cargos."));
            return;
        }

        cargos = await respuesta.json();
        pintarCargos(filtrarCargos());
        pintarCargosEmpleado();
    }

    function pintarDepartamentos(lista) {
        if (!lista.length) {
            body.innerHTML = '<div class="empty-row">No hay departamentos para mostrar.</div>';
            return;
        }

        body.innerHTML = lista.map(function (departamento) {
            const nombreJefe = departamento.nombreEmpleadoJefe || "Empleado no encontrado";
            const acciones = departamento.protegido
                ? '<span class="badge-soft"><i class="bi bi-lock mr-1"></i>Sistema</span>'
                : "<button class=\"btn btn-edit icon-btn\" type=\"button\" title=\"Editar\" onclick=\"editarDepartamento('" + departamento.codigoDepartamento + "')\">"
                    + "<i class=\"bi bi-pencil-square\"></i>"
                    + "</button>"
                    + "<button class=\"btn btn-danger-soft icon-btn\" type=\"button\" title=\"Eliminar\" onclick=\"confirmarEliminar('" + departamento.codigoDepartamento + "')\">"
                    + "<i class=\"bi bi-trash3\"></i>"
                    + "</button>";
            return '<div class="department-card">'
                + '<span class="code-pill">' + codigoEnmascarado(departamento.codigoDepartamento) + '</span>'
                + '<span><span class="department-title">' + escapeHtml(departamento.nombreDepartamento) + '</span>'
                + '<span class="department-meta">Número ' + escapeHtml(departamento.numeroDepartamento) + ' | Asignado ' + escapeHtml(departamento.fechaInicioJefatura) + '</span></span>'
                + '<span class="responsable-cell">'
                + '<span class="responsable-avatar">' + inicialesResponsable(nombreJefe, departamento.codigoEmpleadoJefe) + '</span>'
                + '<span class="responsable-detail"><span class="responsable-name">' + escapeHtml(nombreJefe) + '</span>'
                + '<span class="responsable-code">' + codigoEnmascarado(departamento.codigoEmpleadoJefe) + '</span></span></span>'
                + '<span class="result-actions">'
                + acciones
                + '</span>'
                + '</div>';
        }).join("");
    }

    function pintarCargos(lista) {
        pintarListBoxCargos(cargosGestionables(lista));
    }

    function pintarListBoxCargos(lista) {
        if (!lista.length) {
            cargosListBox.innerHTML = '<div class="empty-row">Sin cargos disponibles</div>';
            return;
        }

        const opcionesFiltradas = lista.map(function (cargo) {
            const departamento = buscarDepartamentoPorCodigo(cargo.codigoDepartamento);
            const protegido = cargoProtegido(cargo);
            const activo = cargo.codigoCargo === cargoSeleccionadoCodigo ? " active" : "";
            return '<button class="cargo-modal-row' + activo + '" type="button" data-cargo-codigo="' + escapeAttr(cargo.codigoCargo) + '">'
                + '<i class="bi bi-person-badge"></i>'
                + '<span><strong>' + escapeHtml(cargo.descripcionCargo) + '</strong>'
                + '<span>' + escapeHtml(departamento ? departamento.nombreDepartamento : "Departamento") + '</span></span>'
                + '<span class="cargo-modal-chip">' + escapeHtml(protegido ? "Protegido" : codigoEnmascarado(cargo.codigoCargo)) + '</span>'
                + '</button>';
        }).join("");
        cargosListBox.innerHTML = opcionesFiltradas;
    }

    function pintarDepartamentosCargo() {
        const opciones = departamentos.map(function (departamento) {
            return '<option value="' + escapeAttr(departamento.codigoDepartamento) + '">'
                + escapeHtml(departamento.nombreDepartamento)
                + '</option>';
        }).join("");
        cargoDepartamentoFiltro.innerHTML = '<option value="">Todos</option>' + opciones;
    }

    function pintarDepartamentosEmpleado() {
        const seleccionado = empleadoDepartamento.value;
        const opciones = departamentos.filter(function (departamento) {
            return !departamentoProtegido(departamento) || departamento.codigoDepartamento === seleccionado;
        }).map(function (departamento) {
            return '<option value="' + escapeAttr(departamento.codigoDepartamento) + '">'
                + escapeHtml(departamento.nombreDepartamento)
                + '</option>';
        }).join("");
        empleadoDepartamento.innerHTML = '<option value="">Seleccione un departamento</option>' + opciones;
    }

    function pintarCargosEmpleado() {
        const departamento = empleadoDepartamento.value;
        const cargosDepartamento = cargos.filter(function (cargo) {
            return cargo.codigoDepartamento === departamento;
        });
        empleadoCargo.innerHTML = '<option value="">Seleccione un cargo</option>' + cargosDepartamento.map(function (cargo) {
            return '<option value="' + escapeAttr(cargo.codigoCargo) + '">'
                + escapeHtml(cargo.descripcionCargo)
                + '</option>';
        }).join("");
    }

    function pintarEmpleadosCrud(lista) {
        if (!lista.length) {
            pintarMensajeEmpleados("No hay empleados para el criterio ingresado.");
            return;
        }

        empleadosCrudBody.innerHTML = lista.map(function (empleado) {
            const protegido = empleadoProtegido(empleado);
            const acciones = "<button class=\"btn btn-main btn-sm mr-1\" type=\"button\" title=\"Cargar en formulario\" onclick=\"event.stopPropagation(); seleccionarEmpleadoCrud('" + escapeAttr(empleado.codigoEmpleado) + "')\">"
                    + "<i class=\"bi bi-check2-circle mr-1\"></i>Cargar"
                    + "</button>"
                    + "<button class=\"btn btn-edit icon-btn\" type=\"button\" title=\"Editar\" onclick=\"event.stopPropagation(); seleccionarEmpleadoCrud('" + escapeAttr(empleado.codigoEmpleado) + "')\">"
                    + "<i class=\"bi bi-pencil-square\"></i>"
                    + "</button>"
                    + (protegido ? "" : "<button class=\"btn btn-danger-soft icon-btn\" type=\"button\" title=\"Eliminar\" onclick=\"event.stopPropagation(); confirmarEliminarEmpleado('" + escapeAttr(empleado.codigoEmpleado) + "')\">"
                    + "<i class=\"bi bi-trash3\"></i>"
                    + "</button>");
            return '<tr class="employee-select-row" title="Cargar empleado en el formulario" onclick="seleccionarEmpleadoCrud(\'' + escapeAttr(empleado.codigoEmpleado) + '\')">'
                + '<td><span class="code-pill">' + codigoEnmascarado(empleado.codigoEmpleado) + '</span></td>'
                + '<td>' + fotoEmpleadoHtml(empleado) + '</td>'
                + '<td>' + escapeHtml(empleado.apellidos || "Sin apellidos") + '</td>'
                + '<td>' + escapeHtml(nombresEmpleado(empleado) || "Sin nombres") + '</td>'
                + '<td class="text-right">'
                + acciones
                + '</td>'
                + '</tr>';
        }).join("");
    }

    function pintarMensajeEmpleados(mensaje) {
        empleadosCrudBody.innerHTML = '<tr><td colspan="5" class="empty-row">' + escapeHtml(mensaje) + '</td></tr>';
    }

    function filtrarCargos() {
        const texto = buscarCargo.value.trim().toLowerCase();
        const departamento = cargoDepartamentoFiltro.value;

        return cargos.filter(function (cargo) {
            const coincideDepartamento = !departamento || cargo.codigoDepartamento === departamento;
            const coincideTexto = !texto
                || (cargo.codigoCargo || "").toLowerCase().includes(texto)
                || (cargo.descripcionCargo || "").toLowerCase().includes(texto);
            return coincideDepartamento && coincideTexto;
        });
    }

    async function abrirModalNuevoCargo() {
        const html = htmlModalCargo(null, "nuevo");
        const resultado = await Swal.fire({
            title: "",
            html: html,
            width: 760,
            customClass: {popup: "cargo-swal"},
            showCancelButton: true,
            confirmButtonText: "Guardar",
            cancelButtonText: "Cancelar",
            confirmButtonColor: "#073a40",
            cancelButtonColor: "#a69076",
            didOpen: inicializarModalCargo,
            preConfirm: function () {
                const cargo = leerCargoModal();
                const mensaje = validarCargoFormulario(cargo);
                if (mensaje) {
                    Swal.showValidationMessage(mensaje);
                    return false;
                }
                return cargo;
            }
        });

        if (!resultado.isConfirmed) {
            return;
        }

        await guardarCargoModal(resultado.value, false);
    }

    async function abrirModalEditarCargo() {
        const cargoInicial = buscarCargoPorCodigo(cargoSeleccionadoCodigo);
        if (cargoProtegido(cargoInicial)) {
            mostrarError("Los cargos Jefe de Departamento y Jefe de Proyecto no se pueden modificar.");
            return;
        }
        const html = htmlModalCargo(cargoInicial, "editar");
        const resultado = await Swal.fire({
            title: "",
            html: html,
            width: 820,
            customClass: {popup: "cargo-swal"},
            showCancelButton: true,
            confirmButtonText: "Guardar cambios",
            cancelButtonText: "Cancelar",
            confirmButtonColor: "#073a40",
            cancelButtonColor: "#a69076",
            didOpen: function () {
                inicializarModalCargo();
                if (cargoInicial) {
                    seleccionarCargoModal(cargoInicial.codigoCargo);
                }
            },
            preConfirm: function () {
                const cargo = leerCargoModal();
                if (!cargo.codigoCargo) {
                    Swal.showValidationMessage("Seleccione un cargo para editar.");
                    return false;
                }
                if (cargoProtegido(buscarCargoPorCodigo(cargo.codigoCargo))) {
                    Swal.showValidationMessage("Los cargos Jefe de Departamento y Jefe de Proyecto no se pueden modificar.");
                    return false;
                }
                const mensaje = validarCargoFormulario(cargo);
                if (mensaje) {
                    Swal.showValidationMessage(mensaje);
                    return false;
                }
                return cargo;
            }
        });

        if (!resultado.isConfirmed) {
            return;
        }

        await guardarCargoModal(resultado.value, true);
    }

    async function abrirModalEliminarCargo() {
        const cargoInicial = buscarCargoPorCodigo(cargoSeleccionadoCodigo);
        const resultado = await Swal.fire({
            title: "",
            html: htmlModalEliminarCargo(cargoInicial),
            width: 760,
            customClass: {popup: "cargo-swal"},
            showCancelButton: true,
            confirmButtonText: "Eliminar",
            cancelButtonText: "Cancelar",
            confirmButtonColor: "#073a40",
            cancelButtonColor: "#a69076",
            didOpen: function () {
                inicializarModalCargo();
                if (cargoInicial) {
                    seleccionarCargoModal(cargoInicial.codigoCargo);
                }
            },
            preConfirm: function () {
                const seleccionado = document.getElementById("modalCargoSeleccionado");
                const codigo = seleccionado ? seleccionado.value : "";
                if (!codigo) {
                    Swal.showValidationMessage("Seleccione un cargo para eliminar.");
                    return false;
                }
                return codigo;
            }
        });

        if (!resultado.isConfirmed) {
            return;
        }

        const cargo = buscarCargoPorCodigo(resultado.value);
        if (cargoProtegido(cargo)) {
            mostrarError("Los cargos Jefe de Departamento y Jefe de Proyecto no se pueden eliminar.");
            return;
        }

        const impactoRespuesta = await fetch(apiCargos + "/" + encodeURIComponent(resultado.value) + "/impacto-eliminacion");
        let empleadosAsignados = 0;
        if (impactoRespuesta.ok) {
            const impacto = await impactoRespuesta.json();
            empleadosAsignados = Number(impacto.empleadosAsignados) || 0;
        }

        const confirmacion = await Swal.fire({
            icon: "warning",
            title: "Confirmar eliminación",
            text: empleadosAsignados > 0
                    ? "Este cargo está asignado a " + empleadosAsignados + " empleado(s). Si lo elimina, quedarán temporalmente sin cargo."
                    : "El cargo sera eliminado del departamento.",
            showCancelButton: true,
            confirmButtonText: "Eliminar",
            cancelButtonText: "Cancelar",
            confirmButtonColor: "#073a40",
            cancelButtonColor: "#a69076"
        });
        if (!confirmacion.isConfirmed) {
            return;
        }

        const respuesta = await fetch(apiCargos + "/" + encodeURIComponent(resultado.value), {
            method: "DELETE"
        });
        if (!respuesta.ok) {
            mostrarError(await obtenerMensajeError(respuesta, "No se pudo eliminar el cargo."));
            return;
        }

        cargoSeleccionadoCodigo = "";
        await cargarCargos();
        Swal.fire({
            icon: "success",
            title: "Cargo eliminado",
            text: "El registro fue eliminado correctamente.",
            confirmButtonColor: "#073a40"
        });
    }

    function validarCargoFormulario(cargo) {
        if (!cargo.codigoDepartamento) {
            return "Seleccione el departamento del cargo.";
        }

        if (!cargo.descripcionCargo) {
            return "La descripción del cargo es obligatoria.";
        }

        if (cargo.descripcionCargo.length > 100) {
            return "La descripción no debe superar 100 caracteres.";
        }

        return null;
    }

    function etiquetaCargo(cargo) {
        const departamento = buscarDepartamentoPorCodigo(cargo.codigoDepartamento);
        const descripcion = cargo.descripcionCargo || "Sin descripción";
        const prefijo = cargo.preestablecido ? "Base" : codigoEnmascarado(cargo.codigoCargo);
        return prefijo + " - " + descripcion + " (" + (departamento ? departamento.nombreDepartamento : cargo.codigoDepartamento) + ")";
    }

    function cargoProtegido(cargo) {
        if (!cargo || !cargo.descripcionCargo) {
            return false;
        }
        const descripcion = cargo.descripcionCargo.toLowerCase();
        return Boolean(cargo.preestablecido)
            || descripcion === "jefe de departamento"
            || descripcion === "jefe de proyecto";
    }

    function cargosGestionables(lista) {
        return (lista || []).filter(function (cargo) {
            return !cargoProtegido(cargo);
        });
    }

    function htmlModalCargo(cargo, modo) {
        const codigo = cargo ? cargo.codigoCargo : "";
        const descripcion = cargo ? cargo.descripcionCargo : "";
        const departamento = cargo ? cargo.codigoDepartamento : (cargoDepartamentoFiltro.value || "");
        const titulo = modo === "editar" ? "Editar cargo" : "Nuevo cargo";
        const subtitulo = modo === "editar"
            ? "Busque un cargo existente y actualice su descripción."
            : "Registre un nuevo cargo para el departamento seleccionado.";
        return '<div class="cargo-modal">'
            + '<div class="cargo-modal-head">'
            + '<span class="cargo-modal-logo"><img src="${pageContext.request.contextPath}/img/monster-logo.png" alt="Monster"></span>'
            + '<div><h3 class="cargo-modal-title">' + titulo + '</h3><span class="cargo-modal-subtitle">' + subtitulo + '</span></div>'
            + '</div>'
            + '<div class="cargo-modal-body"><div class="cargo-modal-grid">'
            + '<div><label class="form-label" for="modalCargoDepartamento">Departamento</label>'
            + '<select class="form-control" id="modalCargoDepartamento">' + opcionesDepartamentos(departamento, false) + '</select></div>'
            + '<div><label class="form-label" for="modalCargoBuscar">Buscar cargo existente</label>'
            + '<div class="input-group"><div class="input-group-prepend"><span class="input-group-text"><i class="bi bi-search"></i></span></div>'
            + '<input class="form-control" id="modalCargoBuscar" value="' + escapeAttr(buscarCargo.value || "") + '" placeholder="Ej: ana, director"></div></div>'
            + '<div style="grid-column: 1 / -1;"><label class="form-label" for="modalCargoLista">Lista filtrada</label>'
            + '<div class="cargo-modal-list" id="modalCargoLista"></div></div>'
            + '<input type="hidden" id="modalCargoSeleccionado" value="' + escapeAttr(codigo) + '">'
            + '<input type="hidden" id="modalCargoCodigo" value="' + escapeAttr(codigo) + '">'
            + '<div><label class="form-label" for="modalCargoCodigoVista">Código</label>'
            + '<input class="form-control" id="modalCargoCodigoVista" value="' + codigoEnmascarado(codigo) + '" readonly></div>'
            + '<div><label class="form-label" for="modalCargoDescripcion">Descripción</label>'
            + '<input class="form-control" id="modalCargoDescripcion" maxlength="100" value="' + escapeAttr(descripcion) + '" placeholder="Analista investigador"></div>'
            + '</div></div></div>';
    }

    function htmlModalEliminarCargo(cargo) {
        const aviso = cargo
            ? "Seleccionado: " + etiquetaCargo(cargo)
            : "Seleccione el cargo que desea eliminar.";
        return '<div class="cargo-modal">'
            + '<div class="cargo-modal-head">'
            + '<span class="cargo-modal-logo"><img src="${pageContext.request.contextPath}/img/monster-logo.png" alt="Monster"></span>'
            + '<div><h3 class="cargo-modal-title">Eliminar cargo</h3><span class="cargo-modal-subtitle">' + escapeHtml(aviso) + '</span></div>'
            + '</div>'
            + '<div class="cargo-modal-body">'
            + '<div class="cargo-modal-grid">'
            + '<div><label class="form-label" for="modalCargoDepartamento">Departamento</label>'
            + '<select class="form-control" id="modalCargoDepartamento">' + opcionesDepartamentos(cargo ? cargo.codigoDepartamento : cargoDepartamentoFiltro.value, false) + '</select></div>'
            + '<div><label class="form-label" for="modalCargoBuscar">Buscar cargo</label>'
            + '<div class="input-group"><div class="input-group-prepend"><span class="input-group-text"><i class="bi bi-search"></i></span></div>'
            + '<input class="form-control" id="modalCargoBuscar" value="' + escapeAttr(buscarCargo.value || "") + '" placeholder="Ej: ana, director"></div></div>'
            + '<div style="grid-column: 1 / -1;"><label class="form-label" for="modalCargoLista">Lista filtrada</label>'
            + '<div class="cargo-modal-list" id="modalCargoLista"></div></div>'
            + '<input type="hidden" id="modalCargoSeleccionado" value="' + escapeAttr(cargo ? cargo.codigoCargo : "") + '">'
            + '</div></div></div>';
    }

    function inicializarModalCargo() {
        const departamento = document.getElementById("modalCargoDepartamento");
        const buscar = document.getElementById("modalCargoBuscar");
        const lista = document.getElementById("modalCargoLista");
        if (!departamento || !buscar || !lista) {
            return;
        }
        const refrescar = function () {
            pintarListaModalCargo(departamento.value, buscar.value);
        };
        departamento.addEventListener("change", refrescar);
        buscar.addEventListener("input", refrescar);
        lista.addEventListener("click", function (event) {
            const fila = event.target.closest("[data-cargo-codigo]");
            if (fila) {
                seleccionarCargoModal(fila.dataset.cargoCodigo);
            }
        });
        refrescar();
    }

    function pintarListaModalCargo(codigoDepartamento, texto) {
        const lista = document.getElementById("modalCargoLista");
        if (!lista) {
            return;
        }
        const consulta = (texto || "").trim().toLowerCase();
        const filtrados = cargosGestionables(cargos).filter(function (cargo) {
            const coincideDepartamento = !codigoDepartamento || cargo.codigoDepartamento === codigoDepartamento;
            const coincideTexto = !consulta
                || (cargo.codigoCargo || "").toLowerCase().includes(consulta)
                || (cargo.descripcionCargo || "").toLowerCase().includes(consulta)
                || etiquetaCargo(cargo).toLowerCase().includes(consulta);
            return coincideDepartamento && coincideTexto;
        });
        const seleccionado = document.getElementById("modalCargoSeleccionado");
        const codigoSeleccionado = seleccionado ? seleccionado.value : "";
        lista.innerHTML = filtrados.length
            ? filtrados.map(function (cargo) {
                const departamento = buscarDepartamentoPorCodigo(cargo.codigoDepartamento);
                const activo = cargo.codigoCargo === codigoSeleccionado ? " active" : "";
                const protegido = cargoProtegido(cargo);
                return '<button class="cargo-modal-row' + activo + '" type="button" data-cargo-codigo="' + escapeAttr(cargo.codigoCargo) + '">'
                    + '<i class="bi bi-person-badge"></i>'
                    + '<span><strong>' + escapeHtml(cargo.descripcionCargo) + '</strong>'
                    + '<span>' + escapeHtml(departamento ? departamento.nombreDepartamento : "Departamento") + '</span></span>'
                    + '<span class="cargo-modal-chip">' + escapeHtml(protegido ? "Protegido" : codigoEnmascarado(cargo.codigoCargo)) + '</span>'
                    + '</button>';
            }).join("")
            : '<div class="empty-row">Sin coincidencias</div>';
    }

    function seleccionarCargoModal(codigoCargo) {
        const cargo = buscarCargoPorCodigo(codigoCargo);
        const codigo = document.getElementById("modalCargoCodigo");
        const codigoVista = document.getElementById("modalCargoCodigoVista");
        const descripcion = document.getElementById("modalCargoDescripcion");
        const departamento = document.getElementById("modalCargoDepartamento");
        const seleccionado = document.getElementById("modalCargoSeleccionado");
        if (!cargo) {
            return;
        }
        if (seleccionado) {
            seleccionado.value = cargo.codigoCargo || "";
        }
        if (codigo) {
            codigo.value = cargo.codigoCargo || "";
        }
        if (codigoVista) {
            codigoVista.value = codigoEnmascarado(cargo.codigoCargo);
        }
        if (descripcion) {
            descripcion.value = cargo.descripcionCargo || "";
        }
        if (departamento) {
            departamento.value = cargo.codigoDepartamento || "";
            departamento.disabled = Boolean(cargo.preestablecido);
        }
        pintarListaModalCargo(departamento ? departamento.value : "", (document.getElementById("modalCargoBuscar") || {}).value || "");
    }

    function leerCargoModal() {
        return {
            codigoCargo: (document.getElementById("modalCargoCodigo") || {}).value || "",
            codigoDepartamento: (document.getElementById("modalCargoDepartamento") || {}).value || "",
            descripcionCargo: ((document.getElementById("modalCargoDescripcion") || {}).value || "").trim()
        };
    }

    async function guardarCargoModal(cargo, editandoCargo) {
        const respuesta = await fetch(editandoCargo
                ? apiCargos + "/" + encodeURIComponent(cargo.codigoCargo)
                : apiCargos, {
            method: editandoCargo ? "PUT" : "POST",
            headers: {"Content-Type": "application/json"},
            body: JSON.stringify(cargo)
        });

        if (!respuesta.ok) {
            mostrarError(await obtenerMensajeError(respuesta, "No se pudo guardar el cargo."));
            return;
        }

        const guardado = await respuesta.json();
        cargoSeleccionadoCodigo = guardado.codigoCargo || cargo.codigoCargo || "";
        await cargarCargos();
        Swal.fire({
            icon: "success",
            title: editandoCargo ? "Cargo actualizado" : "Cargo registrado",
            text: "La información fue guardada correctamente.",
            confirmButtonColor: "#073a40"
        });
    }

    function opcionesDepartamentos(seleccionado, incluirTodos) {
        const opciones = departamentos.filter(function (departamento) {
            return !departamentoProtegido(departamento) || departamento.codigoDepartamento === seleccionado;
        }).map(function (departamento) {
            const selected = departamento.codigoDepartamento === seleccionado ? " selected" : "";
            return '<option value="' + escapeAttr(departamento.codigoDepartamento) + '"' + selected + '>'
                + escapeHtml(departamento.nombreDepartamento)
                + '</option>';
        }).join("");
        return (incluirTodos ? '<option value="">Todos</option>' : '<option value="">Seleccione un departamento</option>') + opciones;
    }

    function departamentoProtegido(departamento) {
        return Boolean(departamento && (departamento.protegido || departamento.codigoDepartamento === "D00"));
    }

    function inputModal(etiqueta, id, valor, placeholder, extraAttrs) {
        return '<div><label class="form-label" for="' + id + '">' + escapeHtml(etiqueta) + '</label>'
            + '<input class="form-control" id="' + id + '" value="' + escapeAttr(valor || "") + '" placeholder="' + escapeAttr(placeholder || "") + '"' + (extraAttrs || "") + '></div>';
    }

    function buscarEmpleadosCrud() {
        const texto = buscarEmpleadoCrud.value.trim();
        salirModoRevisionEmpleado();
        pintarDetalleEmpleado(null);
        if (!texto) {
            pintarEmpleadosCrud(empleadosCrud);
            return;
        }

        pintarEmpleadosCrud(filtrarEmpleadosCrud(texto));
    }

    function limpiarBusquedaEmpleado() {
        buscarEmpleadoCrud.value = "";
        salirModoRevisionEmpleado();
        pintarEmpleadosCrud(empleadosCrud);
        pintarDetalleEmpleado(null);
        buscarEmpleadoCrud.focus();
    }

    function filtrarEmpleadosCrud(valor) {
        const texto = valor.trim().toLowerCase();
        return empleadosCrud.filter(function (empleado) {
            const valores = {
                codigo: empleado.codigoEmpleado || "",
                apellidos: empleado.apellidos || "",
                nombres: nombresEmpleado(empleado),
                cedula: empleado.cedulaEmpleado || "",
                email: empleado.email || ""
            };
            const valorCampo = (valores[empleadoFiltroCampo] || "").toLowerCase();
            return valorCampo.includes(texto);
        });
    }

    function leerEmpleadoFormulario() {
        return {
            codigoEmpleado: empleadoEditando ? empleadoCodigo.value.trim().toUpperCase() : null,
            apellidos: empleadoApellidos.value.trim(),
            primerNombre: empleadoPrimerNombre.value.trim(),
            segundoNombre: empleadoSegundoNombre.value.trim(),
            codigoDepartamento: empleadoDepartamento.value || null,
            codigoCargo: empleadoCargo.value || null,
            foto: empleadoFoto.dataset.fotoActual || null,
            cedulaEmpleado: empleadoCedula.value.trim(),
            email: empleadoEmail.value.trim(),
            telefono: empleadoTelefono.value.trim(),
            fechaNacimiento: empleadoNacimiento.value || null,
            direccion: empleadoDireccion.value.trim() || null
        };
    }

    function validarEmpleadoFormulario(empleado) {
        if (empleado.codigoEmpleado && empleado.codigoEmpleado.length !== 3) {
            empleadoCodigo.focus();
            return "El codigo del empleado debe tener 3 caracteres.";
        }

        if (!empleado.apellidos) {
            empleadoApellidos.focus();
            return "Los apellidos son obligatorios.";
        }

        if (!empleado.primerNombre) {
            empleadoPrimerNombre.focus();
            return "El primer nombre es obligatorio.";
        }

        if (!empleado.segundoNombre) {
            empleadoSegundoNombre.focus();
            return "El segundo nombre es obligatorio.";
        }

        if (/[0-9]/.test(empleado.apellidos + empleado.primerNombre + (empleado.segundoNombre || ""))) {
            return "Apellidos y nombres no deben contener números.";
        }

        if (!empleado.cedulaEmpleado) {
            enfocarCampoEmpleado("empleadoDatosGeneralesFormPane", empleadoCedula);
            return "La cédula es obligatoria.";
        }

        if (!empleado.telefono) {
            enfocarCampoEmpleado("empleadoDatosGeneralesFormPane", empleadoTelefono);
            return "El teléfono es obligatorio.";
        }

        if (!empleado.email) {
            enfocarCampoEmpleado("empleadoDatosGeneralesFormPane", empleadoEmail);
            return "El email es obligatorio.";
        }

        if (!empleado.fechaNacimiento) {
            enfocarCampoEmpleado("empleadoDatosGeneralesFormPane", empleadoNacimiento);
            return "La fecha de nacimiento es obligatoria.";
        }

        if (!empleado.direccion) {
            enfocarCampoEmpleado("empleadoDatosGeneralesFormPane", empleadoDireccion);
            return "La dirección es obligatoria.";
        }

        if (!/^[0-9]{10}$/.test(empleado.cedulaEmpleado)) {
            enfocarCampoEmpleado("empleadoDatosGeneralesFormPane", empleadoCedula);
            return "La cédula debe tener 10 dígitos.";
        }

        if (!/^[0-9]{7,15}$/.test(empleado.telefono)) {
            enfocarCampoEmpleado("empleadoDatosGeneralesFormPane", empleadoTelefono);
            return "El teléfono debe tener entre 7 y 15 dígitos.";
        }

        if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(empleado.email)) {
            enfocarCampoEmpleado("empleadoDatosGeneralesFormPane", empleadoEmail);
            return "El email no tiene un formato válido.";
        }

        if (!empleado.codigoDepartamento) {
            enfocarCampoEmpleado("empleadoFuncionFormPane", empleadoDepartamento);
            return "Debe seleccionar el departamento del empleado.";
        }

        if (!empleado.codigoCargo) {
            enfocarCampoEmpleado("empleadoFuncionFormPane", empleadoCargo);
            return "Debe seleccionar el cargo del empleado.";
        }

        const codigoDuplicado = empleadosCrud.some(function (item) {
            return item.codigoEmpleado === empleado.codigoEmpleado && !empleadoEditando;
        });

        if (codigoDuplicado) {
            empleadoCodigo.focus();
            return "Ya existe un empleado con ese codigo.";
        }

        return null;
    }

    function enfocarCampoEmpleado(paneId, campo) {
        activarFormularioEmpleadoPane(paneId);
        setTimeout(function () {
            campo.focus();
        }, 0);
    }

    function abrirSeccionErrorEmpleado(mensaje) {
        if (mensaje.includes("cédula") || mensaje.includes("teléfono") || mensaje.includes("email")
                || mensaje.includes("fecha") || mensaje.includes("dirección")) {
            activarFormularioEmpleadoPane("empleadoDatosGeneralesFormPane");
        }
        if (mensaje.includes("departamento") || mensaje.includes("cargo")) {
            activarFormularioEmpleadoPane("empleadoFuncionFormPane");
        }
    }

    async function abrirModalEmpleado(empleado) {
        const editandoEmpleado = Boolean(empleado);
        const resultado = await Swal.fire({
            title: "",
            html: htmlModalEmpleado(empleado),
            width: 820,
            customClass: {popup: "cargo-swal"},
            showCancelButton: true,
            confirmButtonText: editandoEmpleado ? "Guardar cambios" : "Guardar",
            cancelButtonText: "Cancelar",
            confirmButtonColor: "#073a40",
            cancelButtonColor: "#a69076",
            didOpen: function () {
                const departamento = document.getElementById("modalEmpleadoDepartamento");
                departamento.addEventListener("change", pintarCargosModalEmpleado);
                pintarCargosModalEmpleado();
                if (empleado && empleado.codigoCargo) {
                    document.getElementById("modalEmpleadoCargo").value = empleado.codigoCargo;
                }
                const fotoInput = document.getElementById("modalEmpleadoFoto");
                if (fotoInput) {
                    fotoInput.addEventListener("change", function () {
                        const archivo = archivoFotoSeleccionado(fotoInput);
                        if (archivo) {
                            const mensaje = validarArchivoFoto(archivo);
                            if (mensaje) {
                                Swal.showValidationMessage(mensaje);
                                fotoInput.value = "";
                            }
                        }
                    });
                }
            },
            preConfirm: function () {
                const datos = leerEmpleadoModal();
                const estadoAnterior = empleadoEditando;
                empleadoEditando = editandoEmpleado;
                const mensaje = validarEmpleadoFormulario(datos);
                empleadoEditando = estadoAnterior;
                if (mensaje) {
                    Swal.showValidationMessage(mensaje);
                    return false;
                }
                return datos;
            }
        });

        if (!resultado.isConfirmed) {
            return;
        }

        const datos = resultado.value;
        const fotoSubida = await subirFotoSeleccionada(document.getElementById("modalEmpleadoFoto"));
        if (fotoSubida === false) {
            return;
        }
        datos.foto = fotoSubida || datos.foto;
        const respuesta = await fetch(editandoEmpleado
                ? apiEmpleadosCrud + "/" + datos.codigoEmpleado
                : apiEmpleadosCrud, {
            method: editandoEmpleado ? "PUT" : "POST",
            headers: {"Content-Type": "application/json"},
            body: JSON.stringify(datos)
        });
        if (!respuesta.ok) {
            mostrarError(await obtenerMensajeError(respuesta, "No se pudo guardar el empleado."));
            return;
        }
        const empleadoGuardado = await respuesta.json();
        await cargarEmpleadosCrud();
        await cargarEmpleados();
        Swal.fire({
            icon: "success",
            title: editandoEmpleado ? "Empleado actualizado" : "Empleado registrado",
            text: "Código: " + (empleadoGuardado.codigoEmpleado || "xxx"),
            confirmButtonColor: "#073a40"
        });
    }

    function htmlModalEmpleado(empleado) {
        const codigo = empleado ? empleado.codigoEmpleado || "" : "";
        const campoCodigo = empleado
            ? '<input type="hidden" id="modalEmpleadoCodigo" value="' + escapeAttr(codigo) + '">'
                + inputModal("Código", "modalEmpleadoCodigoVista", codigo, "xxx", " readonly")
            : '<input type="hidden" id="modalEmpleadoCodigo" value="">'
                + inputModal("Código", "modalEmpleadoCodigoVista", "xxx", "xxx", " readonly");
        return '<div class="cargo-modal">'
            + '<div class="cargo-modal-head"><span class="cargo-modal-logo"><img src="${pageContext.request.contextPath}/img/monster-logo.png" alt="Monster"></span>'
            + '<div><h3 class="cargo-modal-title">' + (empleado ? "Editar empleado" : "Nuevo empleado") + '</h3><span class="cargo-modal-subtitle">Asigne departamento y cargo al empleado.</span></div></div>'
            + '<div class="cargo-modal-body"><div class="cargo-modal-grid">'
            + campoCodigo
            + inputModal("Apellidos", "modalEmpleadoApellidos", empleado ? empleado.apellidos || "" : "", "Gomez Ortiz", "")
            + inputModal("Primer nombre", "modalEmpleadoPrimerNombre", empleado ? empleado.primerNombre || "" : "", "Ana", "")
            + inputModal("Segundo nombre", "modalEmpleadoSegundoNombre", empleado ? empleado.segundoNombre || "" : "", "Maria", " required")
            + inputModal("Fecha nacimiento", "modalEmpleadoNacimiento", empleado ? empleado.fechaNacimiento || "" : "", "", ' type="date"')
            + inputModal("Dirección", "modalEmpleadoDireccion", empleado ? empleado.direccion || "" : "", "Dirección domiciliaria", ' maxlength="200"')
            + inputModal("Cédula", "modalEmpleadoCedula", empleado ? empleado.cedulaEmpleado || "" : "", "0102030405", ' maxlength="10" required')
            + inputModal("Teléfono", "modalEmpleadoTelefono", empleado ? empleado.telefono || "" : "", "0999999999", ' maxlength="15" required')
            + inputModal("Email", "modalEmpleadoEmail", empleado ? empleado.email || "" : "", "correo@monster.edu.ec", ' type="email" maxlength="100" required')
            + '<div><label class="form-label" for="modalEmpleadoDepartamento">Departamento</label><select class="form-control" id="modalEmpleadoDepartamento">' + opcionesDepartamentos(empleado ? empleado.codigoDepartamento : "", false) + '</select></div>'
            + '<div><label class="form-label" for="modalEmpleadoCargo">Cargo</label><select class="form-control" id="modalEmpleadoCargo"></select></div>'
            + '<input type="hidden" id="modalEmpleadoFotoActual" value="' + escapeAttr(empleado ? empleado.foto || "" : "") + '">'
            + '<div><label class="form-label" for="modalEmpleadoFoto">Foto</label>'
            + '<input class="form-control" id="modalEmpleadoFoto" type="file" accept=".jpg,.jpeg,.png,.gif,.webp,image/jpeg,image/png,image/gif,image/webp">'
            + '<small class="text-muted">Opcional. JPG, JPEG, PNG, GIF o WEBP.</small></div>'
            + '</div></div></div>';
    }

    function leerEmpleadoModal() {
        const codigoModal = document.getElementById("modalEmpleadoCodigo").value.trim().toUpperCase();
        return {
            codigoEmpleado: codigoModal || null,
            apellidos: document.getElementById("modalEmpleadoApellidos").value.trim(),
            primerNombre: document.getElementById("modalEmpleadoPrimerNombre").value.trim(),
            segundoNombre: document.getElementById("modalEmpleadoSegundoNombre").value.trim(),
            codigoDepartamento: document.getElementById("modalEmpleadoDepartamento").value || null,
            codigoCargo: document.getElementById("modalEmpleadoCargo").value || null,
            foto: document.getElementById("modalEmpleadoFotoActual").value || null,
            cedulaEmpleado: document.getElementById("modalEmpleadoCedula").value.trim(),
            email: document.getElementById("modalEmpleadoEmail").value.trim(),
            telefono: document.getElementById("modalEmpleadoTelefono").value.trim(),
            fechaNacimiento: document.getElementById("modalEmpleadoNacimiento").value || null,
            direccion: document.getElementById("modalEmpleadoDireccion").value.trim() || null
        };
    }

    function pintarCargosModalEmpleado() {
        const departamento = document.getElementById("modalEmpleadoDepartamento").value;
        const cargoSelect = document.getElementById("modalEmpleadoCargo");
        const opciones = cargos.filter(function (cargo) {
            return cargo.codigoDepartamento === departamento;
        }).map(function (cargo) {
            return '<option value="' + escapeAttr(cargo.codigoCargo) + '">' + escapeHtml(cargo.descripcionCargo) + '</option>';
        }).join("");
        cargoSelect.innerHTML = '<option value="">Seleccione un cargo</option>' + opciones;
    }

    function editarEmpleado(codigoEmpleado) {
        const empleado = buscarEmpleadoCrudPorCodigo(codigoEmpleado);
        if (!empleado) {
            return;
        }

        const protegido = empleadoProtegido(empleado);
        empleadoEditando = true;
        document.getElementById("empleadoFormTitulo").textContent = protegido ? "CRUD Empleado - RRHH (edición parcial)" : "CRUD Empleado - Editar";
        empleadoCodigo.value = empleado.codigoEmpleado || "";
        empleadoCodigo.readOnly = true;
        empleadoApellidos.value = empleado.apellidos || "";
        empleadoPrimerNombre.value = empleado.primerNombre || "";
        empleadoSegundoNombre.value = empleado.segundoNombre || "";
        empleadoDepartamento.value = empleado.codigoDepartamento || "";
        pintarCargosEmpleado();
        empleadoCargo.value = empleado.codigoCargo || "";
        empleadoFoto.value = "";
        empleadoFoto.dataset.fotoActual = empleado.foto || "";
        empleadoCedula.value = empleado.cedulaEmpleado || "";
        empleadoEmail.value = empleado.email || "";
        empleadoTelefono.value = empleado.telefono || "";
        empleadoNacimiento.value = empleado.fechaNacimiento || "";
        empleadoDireccion.value = empleado.direccion || "";
        actualizarFotoPreview(empleado);
        bloquearFormularioEmpleado(protegido);
        pintarDetalleEmpleado(empleado);
        document.querySelector(".employee-crud-panel").scrollIntoView({behavior: "smooth", block: "start"});
    }

    async function seleccionarEmpleadoCrud(codigoEmpleado) {
        editarEmpleado(codigoEmpleado);
        const empleado = buscarEmpleadoCrudPorCodigo(codigoEmpleado);
        if (!empleado) {
            return;
        }

        const respuesta = await fetch(apiEmpleadosCrud + "/" + codigoEmpleado + "/detalle");
        if (!respuesta.ok) {
            return;
        }

        const detalle = await respuesta.json();
        const empleadoDetalle = detalle.empleado || empleado;
        empleadoDetalle.detalleEmpleado = detalle;
        pintarDetalleEmpleado(empleadoDetalle);
    }

    async function verDetalleEmpleado(codigoEmpleado) {
        const empleado = buscarEmpleadoCrudPorCodigo(codigoEmpleado);
        if (!empleado) {
            pintarDetalleEmpleado(null);
            return;
        }

        const respuesta = await fetch(apiEmpleadosCrud + "/" + codigoEmpleado + "/detalle");
        if (!respuesta.ok) {
            pintarDetalleEmpleado(empleado);
            entrarModoRevisionEmpleado();
            mostrarError(await obtenerMensajeError(respuesta, "No se pudo cargar el detalle del empleado."));
            return;
        }

        const detalle = await respuesta.json();
        const empleadoDetalle = detalle.empleado || empleado;
        empleadoDetalle.detalleEmpleado = detalle;
        buscarEmpleadoCrud.value = "";
        pintarMensajeEmpleados("Busque un empleado para ver resultados.");
        pintarDetalleEmpleado(empleadoDetalle);
        entrarModoRevisionEmpleado();
    }

    function confirmarEliminarEmpleado(codigoEmpleado) {
        const empleado = buscarEmpleadoCrudPorCodigo(codigoEmpleado);
        if (empleadoProtegido(empleado)) {
            mostrarError("Joffre Gomez/RRHH es predefinido. Ese empleado no se puede eliminar.");
            return;
        }

        Swal.fire({
            icon: "warning",
            title: "Eliminar empleado",
            text: "Esta acción quitará el registro seleccionado.",
            showCancelButton: true,
            confirmButtonText: "Eliminar",
            cancelButtonText: "Cancelar",
            confirmButtonColor: "#073a40",
            cancelButtonColor: "#a69076"
        }).then(async function (resultado) {
            if (!resultado.isConfirmed) {
                return;
            }

            const respuesta = await fetch(apiEmpleadosCrud + "/" + codigoEmpleado, {
                method: "DELETE"
            });

            if (!respuesta.ok) {
                mostrarError(await obtenerMensajeError(respuesta, "No se pudo eliminar el empleado."));
                return;
            }

            await cargarEmpleadosCrud();
            await cargarEmpleados();
            limpiarEmpleadoFormulario();
            Swal.fire({
                icon: "success",
                title: "Empleado eliminado",
                text: "El registro fue eliminado correctamente.",
                confirmButtonColor: "#073a40"
            });
        });
    }

    function limpiarEmpleadoFormulario() {
        empleadoEditando = false;
        document.getElementById("empleadoFormTitulo").textContent = "CRUD Empleado";
        bloquearFormularioEmpleado(false);
        empleadoForm.reset();
        empleadoCodigo.value = "xxx";
        empleadoCodigo.readOnly = true;
        empleadoFoto.dataset.fotoActual = "";
        empleadoDepartamento.value = "";
        pintarCargosEmpleado();
        actualizarFotoPreview(null);
        pintarDetalleEmpleado(null);
        empleadoApellidos.focus();
    }

    function bloquearFormularioEmpleado(protegido) {
        // Empleado protegido: solo bloquear departamento y cargo, el resto editable
        [empleadoDepartamento, empleadoCargo].forEach(function (campo) {
            if (campo) campo.disabled = protegido;
        });
        [empleadoApellidos, empleadoPrimerNombre, empleadoSegundoNombre, empleadoFoto,
         empleadoCedula, empleadoEmail, empleadoTelefono, empleadoNacimiento, empleadoDireccion
        ].forEach(function (campo) {
            if (campo) campo.disabled = false;
        });
        const guardarEmpleadoBtn = empleadoForm.querySelector(".employee-actions button[type='submit']");
        if (guardarEmpleadoBtn) {
            guardarEmpleadoBtn.disabled = false;
            guardarEmpleadoBtn.title = protegido ? "Departamento y cargo no se pueden cambiar" : "";
        }
    }

    function pintarDetalleEmpleado(empleado) {
        empleadoSeleccionado = empleado;
        familiarSeleccionadoCodigo = "";
        cerrarFormularioFamiliar();
        habilitarBotonesDetalleEmpleado(Boolean(empleado));
        const detalle = empleado && empleado.detalleEmpleado ? empleado.detalleEmpleado : {};
        const departamentoDetalle = detalle.departamento || null;
        const cargoDetalle = detalle.cargo || null;
        const familiaresDetalle = detalle.familiares || [];
        pintarHeroEmpleado(empleado, departamentoDetalle, cargoDetalle);
        document.getElementById("empleadoDetalleTitulo").textContent = "Empleados registrados";
        document.getElementById("empleadoDetalleSubtitulo").textContent = "Seleccione un empleado de la tabla para cargarlo en el formulario superior.";

        if (!empleado) {
            document.getElementById("empleadoDatosGeneralesBody").innerHTML = '<div class="empty-row">Seleccione un empleado.</div>';
            document.getElementById("empleadoFuncionBody").innerHTML = '<div class="empty-row">Seleccione un empleado.</div>';
            document.getElementById("empleadoFamiliaresBody").innerHTML = '<div class="empty-row">Seleccione un empleado.</div>';
            document.getElementById("nuevoFamiliarBtn").classList.remove("d-none");
            return;
        }

        document.getElementById("nuevoFamiliarBtn").classList.toggle("d-none", empleadoProtegido(empleado));
        activarDetalleEmpleado("datosGeneralesPane");

        document.getElementById("empleadoDatosGeneralesBody").innerHTML =
            filaDetalle("Cédula", empleado.cedulaEmpleado || "Sin registro")
            + filaDetalle("Email", empleado.email || "Sin registro")
            + filaDetalle("Teléfono", empleado.telefono || "Sin registro")
            + filaDetalle("Fecha nacimiento", empleado.fechaNacimiento || "Sin registro")
            + filaDetalle("Dirección", empleado.direccion || "Sin registro")
            + filaFotoDetalle(empleado);
        document.getElementById("empleadoFuncionBody").innerHTML =
            filaDetalle("Departamento", nombreDepartamentoEmpleadoDetalle(empleado, departamentoDetalle))
            + filaDetalle("Código departamento", empleado.codigoDepartamento || "Sin registro")
            + filaDetalle("Cargo", nombreCargoEmpleadoDetalle(empleado, cargoDetalle))
            + filaDetalle("Código cargo", empleado.codigoCargo || "Sin registro")
            + filaDetalle("Función", nombreCargoEmpleadoDetalle(empleado, cargoDetalle));
        document.getElementById("empleadoFamiliaresBody").innerHTML = familiaresDetalle.length
            ? familiaresDetalle.map(filaFamiliarDetalle).join("")
            : '<div class="empty-row">Sin registros familiares.</div>';
    }

    function filaDetalle(etiqueta, valor) {
        return '<div class="detail-info-card">'
            + '<i class="bi ' + iconoDetalle(etiqueta) + '"></i>'
            + '<div><span>' + escapeHtml(etiqueta) + '</span><strong>' + escapeHtml(valor) + '</strong></div>'
            + '</div>';
    }

    function iconoDetalle(etiqueta) {
        const iconos = {
            "Cédula": "bi-card-text",
            "Email": "bi-envelope",
            "Teléfono": "bi-telephone",
            "Fecha nacimiento": "bi-calendar-event",
            "Dirección": "bi-geo-alt",
            "Departamento": "bi-diagram-3",
            "Código departamento": "bi-hash",
            "Cargo": "bi-person-badge",
            "Código cargo": "bi-hash",
            "Función": "bi-briefcase"
        };
        return iconos[etiqueta] || "bi-info-circle";
    }

    function filaFotoDetalle(empleado) {
        const foto = (empleado.foto || "").trim();
        const nombre = nombreCompletoEmpleado(empleado);
        const iniciales = inicialesResponsable(nombre, empleado.codigoEmpleado);
        const imagen = foto
            ? '<img src="' + escapeAttr(rutaFotoEmpleado(foto)) + '" alt="' + escapeAttr(nombre) + '" onerror="this.remove()">'
            : "";
        return '<div class="detail-info-card detail-photo-card">'
            + '<div class="employee-photo-large"><span>' + escapeHtml(iniciales) + '</span>' + imagen + '</div>'
            + '<div class="photo-detail-copy"><span>Foto del empleado</span><strong>' + escapeHtml(nombre) + '</strong>'
            + '<small>' + escapeHtml(empleado.codigoEmpleado || "Sin código") + '</small></div>'
            + '</div>';
    }

    function pintarHeroEmpleado(empleado, departamento, cargo) {
        const avatar = document.getElementById("empleadoHeroAvatar");
        const nombre = document.getElementById("empleadoHeroNombre");
        const meta = document.getElementById("empleadoHeroMeta");
        if (!avatar || !nombre || !meta) {
            return;
        }

        if (!empleado) {
            avatar.innerHTML = '<i class="bi bi-person"></i>';
            nombre.textContent = "Empleado";
            meta.innerHTML = "";
            return;
        }

        const foto = (empleado.foto || "").trim();
        avatar.innerHTML = foto
            ? '<img src="' + escapeAttr(rutaFotoEmpleado(foto)) + '" alt="' + escapeAttr(nombreCompletoEmpleado(empleado)) + '">'
            : inicialesResponsable(nombreCompletoEmpleado(empleado), empleado.codigoEmpleado);
        nombre.textContent = nombreCompletoEmpleado(empleado);
        meta.innerHTML =
            chipHero("bi-hash", empleado.codigoEmpleado || "Sin código")
            + chipHero("bi-diagram-3", nombreDepartamentoEmpleadoDetalle(empleado, departamento))
            + chipHero("bi-person-badge", nombreCargoEmpleadoDetalle(empleado, cargo));
    }

    function chipHero(icono, texto) {
        return '<span class="employee-hero-chip"><i class="bi ' + icono + '"></i>' + escapeHtml(texto) + '</span>';
    }

    function filaFamiliarDetalle(familiar) {
        const nombre = [familiar.nombres, familiar.apellidos].filter(Boolean).join(" ") || "Sin nombre";
        const acciones = empleadoProtegido(empleadoSeleccionado)
            ? ""
            : '<div class="family-card-actions">'
                + "<button class=\"btn btn-edit\" type=\"button\" title=\"Editar familiar\" onclick=\"event.stopPropagation(); abrirEditarFamiliar('" + escapeAttr(familiar.codigoFamiliar || "") + "')\">"
                + '<i class="bi bi-pencil"></i>'
                + '</button>'
                + "<button class=\"btn btn-danger-soft\" type=\"button\" title=\"Eliminar familiar\" onclick=\"event.stopPropagation(); confirmarEliminarFamiliar('" + escapeAttr(familiar.codigoFamiliar || "") + "')\">"
                + '<i class="bi bi-trash3"></i>'
                + '</button>'
                + '</div>';
        const chips = [];
        if (familiar.genero) {
            const g = familiar.genero;
            const gLabel = g.charAt(0).toUpperCase() + g.slice(1).toLowerCase();
            const gIco = g.toUpperCase() === "FEMENINO" ? "bi-gender-female" : "bi-gender-male";
            chips.push('<span class="family-chip"><i class="bi ' + gIco + '"></i>' + escapeHtml(gLabel) + '</span>');
        }
        if (familiar.edad != null) {
            chips.push('<span class="family-chip"><i class="bi bi-hourglass-split"></i>' + escapeHtml(String(familiar.edad)) + ' años</span>');
        }
        if (familiar.fechaNacimiento) {
            chips.push('<span class="family-chip"><i class="bi bi-calendar3"></i>' + escapeHtml(formatearFecha(familiar.fechaNacimiento)) + '</span>');
        }
        return '<div class="family-info-card" data-familiar-codigo="' + escapeAttr(familiar.codigoFamiliar || "") + '" onclick="seleccionarFamiliar(\'' + escapeAttr(familiar.codigoFamiliar || "") + '\')">'
            + '<div class="family-info-head"><i class="bi bi-person-heart"></i>'
            + '<div><span>' + escapeHtml(familiar.parentesco || "Sin parentesco") + '</span>'
            + '<strong>' + escapeHtml(nombre) + '</strong></div></div>'
            + (chips.length ? '<div class="family-chips">' + chips.join("") + '</div>' : '')
            + acciones
            + '</div>';
    }

    function seleccionarFamiliar(codigoFamiliar) {
        familiarSeleccionadoCodigo = codigoFamiliar || "";
        document.querySelectorAll("#empleadoFamiliaresBody .family-info-card").forEach(function (card) {
            card.classList.toggle("active", card.dataset.familiarCodigo === familiarSeleccionadoCodigo);
        });
    }

    function abrirNuevoFamiliar() {
        if (!empleadoSeleccionado || !empleadoSeleccionado.codigoEmpleado) {
            mostrarError("Seleccione primero un empleado de la tabla inferior.");
            return;
        }
        if (empleadoProtegido(empleadoSeleccionado)) {
            mostrarError("Joffre Gomez/RRHH es predefinido. Sus datos familiares solo se pueden consultar.");
            return;
        }

        familiarSeleccionadoCodigo = "";
        abrirModalFamiliar(null);
    }

    function abrirEditarFamiliar(codigoFamiliar) {
        familiarSeleccionadoCodigo = codigoFamiliar || familiarSeleccionadoCodigo;
        seleccionarFamiliar(familiarSeleccionadoCodigo);
        const familiar = buscarFamiliarSeleccionado();
        if (!familiar) {
            mostrarError("Seleccione un familiar para editar.");
            return;
        }
        if (empleadoProtegido(empleadoSeleccionado)) {
            mostrarError("Joffre Gomez/RRHH es predefinido. Sus datos familiares solo se pueden consultar.");
            return;
        }

        abrirModalFamiliar(familiar);
    }

    function cerrarFormularioFamiliar() {
    }

    async function abrirModalFamiliar(familiar) {
        if (!empleadoSeleccionado || !empleadoSeleccionado.codigoEmpleado) {
            mostrarError("Seleccione primero un empleado de la tabla inferior.");
            return;
        }

        const resultado = await Swal.fire({
            title: familiar ? "Editar familiar" : "Crear familiar",
            html: htmlModalFamiliar(familiar),
            width: 720,
            customClass: {popup: "cargo-swal"},
            showCancelButton: true,
            confirmButtonText: "Guardar",
            cancelButtonText: "Cancelar",
            confirmButtonColor: "#073a40",
            cancelButtonColor: "#a69076",
            preConfirm: function () {
                const datos = leerFamiliarModal(familiar);
                const mensaje = validarFamiliarDatos(datos);
                if (mensaje) {
                    Swal.showValidationMessage(mensaje);
                    return false;
                }
                return datos;
            }
        });

        if (!resultado.isConfirmed) {
            return;
        }

        await guardarFamiliarDatos(resultado.value);
    }

    function htmlModalFamiliar(familiar) {
        return '<div class="cargo-modal">'
            + '<div class="cargo-modal-head"><span class="cargo-modal-logo"><img src="${pageContext.request.contextPath}/img/monster-logo.png" alt="Monster"></span>'
            + '<div><h3 class="cargo-modal-title">' + (familiar ? "Editar familiar" : "Crear familiar") + '</h3>'
            + '<span class="cargo-modal-subtitle">Datos familiares del empleado seleccionado.</span></div></div>'
            + '<div class="cargo-modal-body"><div class="cargo-modal-grid">'
            + '<input type="hidden" id="modalFamiliarCodigo" value="' + escapeAttr(familiar ? familiar.codigoFamiliar || "" : "") + '">'
            + inputModal("Nombres", "modalFamiliarNombres", familiar ? familiar.nombres || "" : "", "Nombres del familiar", ' maxlength="80"')
            + inputModal("Apellidos", "modalFamiliarApellidos", familiar ? familiar.apellidos || "" : "", "Apellidos del familiar", ' maxlength="80"')
            + inputModal("Fecha nacimiento", "modalFamiliarNacimiento", familiar ? familiar.fechaNacimiento || "" : "", "", ' type="date"')
            + '<div><label class="form-label" for="modalFamiliarGenero">Género</label><select class="form-control" id="modalFamiliarGenero">' + opcionesGeneros(familiar ? familiar.codigoGenero : "") + '</select></div>'
            + '<div><label class="form-label" for="modalFamiliarParentesco">Parentesco</label><select class="form-control" id="modalFamiliarParentesco">' + opcionesParentescos(familiar ? familiar.codigoParentesco : "") + '</select></div>'
            + '</div></div></div>';
    }

    function opcionesGeneros(seleccionado) {
        return '<option value="">Seleccione género</option>' + (familiaresCatalogos.generos || []).map(function (genero) {
            const selected = genero.codigoGenero === seleccionado ? " selected" : "";
            return '<option value="' + escapeAttr(genero.codigoGenero) + '"' + selected + '>'
                + escapeHtml(genero.descripcionGenero)
                + '</option>';
        }).join("");
    }

    function opcionesParentescos(seleccionado) {
        return '<option value="">Seleccione parentesco</option>' + (familiaresCatalogos.parentescos || []).map(function (parentesco) {
            const selected = parentesco.codigoParentesco === seleccionado ? " selected" : "";
            return '<option value="' + escapeAttr(parentesco.codigoParentesco) + '"' + selected + '>'
                + escapeHtml(parentesco.descripcionParentesco)
                + '</option>';
        }).join("");
    }

    function leerFamiliarModal(familiar) {
        return {
            codigoFamiliar: document.getElementById("modalFamiliarCodigo").value || (familiar ? familiar.codigoFamiliar : null),
            nombres: document.getElementById("modalFamiliarNombres").value.trim(),
            apellidos: document.getElementById("modalFamiliarApellidos").value.trim(),
            fechaNacimiento: document.getElementById("modalFamiliarNacimiento").value || null,
            codigoGenero: document.getElementById("modalFamiliarGenero").value || null,
            codigoParentesco: document.getElementById("modalFamiliarParentesco").value || null
        };
    }

    async function guardarFamiliarDatos(familiar) {
        if (!empleadoSeleccionado || !empleadoSeleccionado.codigoEmpleado) {
            mostrarError("Seleccione primero un empleado de la tabla inferior.");
            return;
        }
        if (empleadoProtegido(empleadoSeleccionado)) {
            mostrarError("Joffre Gomez/RRHH es predefinido. Sus datos familiares solo se pueden consultar.");
            return;
        }

        const mensaje = validarFamiliarFormulario(familiar);
        if (mensaje) {
            mostrarError(mensaje);
            return;
        }

        const editandoFamiliar = Boolean(familiar.codigoFamiliar);
        const url = apiEmpleadosCrud + "/" + empleadoSeleccionado.codigoEmpleado + "/familiares"
            + (editandoFamiliar ? "/" + familiar.codigoFamiliar : "");
        const respuesta = await fetch(url, {
            method: editandoFamiliar ? "PUT" : "POST",
            headers: {"Content-Type": "application/json"},
            body: JSON.stringify(familiar)
        });

        if (!respuesta.ok) {
            mostrarError(await obtenerMensajeError(respuesta, "No se pudo guardar el familiar."));
            return;
        }

        const detalle = await respuesta.json();
        const empleadoDetalle = detalle.empleado || empleadoSeleccionado;
        empleadoDetalle.detalleEmpleado = detalle;
        pintarDetalleEmpleado(empleadoDetalle);
        cerrarFormularioFamiliar();
        Swal.fire({
            icon: "success",
            title: editandoFamiliar ? "Familiar actualizado" : "Familiar registrado",
            text: "La información familiar fue guardada correctamente.",
            confirmButtonColor: "#073a40"
        });
    }

    function validarFamiliarFormulario(familiar) {
        return validarFamiliarDatos(familiar);
    }

    function validarFamiliarDatos(familiar) {
        if (!familiar.nombres) {
            return "Los nombres del familiar son obligatorios.";
        }
        if (!familiar.apellidos) {
            return "Los apellidos del familiar son obligatorios.";
        }
        if (!familiar.fechaNacimiento) {
            return "La fecha de nacimiento del familiar es obligatoria.";
        }
        if (!familiar.codigoGenero) {
            return "Seleccione el género del familiar.";
        }
        if (!familiar.codigoParentesco) {
            return "Seleccione el parentesco del familiar.";
        }
        return null;
    }

    function confirmarEliminarFamiliar(codigoFamiliar) {
        familiarSeleccionadoCodigo = codigoFamiliar || familiarSeleccionadoCodigo;
        seleccionarFamiliar(familiarSeleccionadoCodigo);
        const familiar = buscarFamiliarSeleccionado();
        if (!familiar) {
            mostrarError("Seleccione un familiar para eliminar.");
            return;
        }
        if (empleadoProtegido(empleadoSeleccionado)) {
            mostrarError("Joffre Gomez/RRHH es predefinido. Sus datos familiares solo se pueden consultar.");
            return;
        }

        Swal.fire({
            icon: "warning",
            title: "Eliminar familiar",
            text: "Esta acción quitará el familiar seleccionado.",
            showCancelButton: true,
            confirmButtonText: "Eliminar",
            cancelButtonText: "Cancelar",
            confirmButtonColor: "#073a40",
            cancelButtonColor: "#a69076"
        }).then(async function (resultado) {
            if (!resultado.isConfirmed) {
                return;
            }

            const respuesta = await fetch(apiEmpleadosCrud + "/" + empleadoSeleccionado.codigoEmpleado
                + "/familiares/" + familiar.codigoFamiliar, {method: "DELETE"});
            if (!respuesta.ok) {
                mostrarError(await obtenerMensajeError(respuesta, "No se pudo eliminar el familiar."));
                return;
            }

            const detalle = await respuesta.json();
            const empleadoDetalle = detalle.empleado || empleadoSeleccionado;
            empleadoDetalle.detalleEmpleado = detalle;
            pintarDetalleEmpleado(empleadoDetalle);
            Swal.fire({
                icon: "success",
                title: "Familiar eliminado",
                text: "El registro familiar fue eliminado correctamente.",
                confirmButtonColor: "#073a40"
            });
        });
    }

    function buscarFamiliarSeleccionado() {
        if (!empleadoSeleccionado || !empleadoSeleccionado.detalleEmpleado || !familiarSeleccionadoCodigo) {
            return null;
        }
        return (empleadoSeleccionado.detalleEmpleado.familiares || []).find(function (familiar) {
            return familiar.codigoFamiliar === familiarSeleccionadoCodigo;
        }) || null;
    }

    function filtrarDepartamentos(valor) {
        const texto = valor.trim().toLowerCase();
        if (!texto) {
            return departamentos;
        }

        return departamentos.filter(function (departamento) {
            return departamento.codigoDepartamento.toLowerCase().includes(texto)
                || departamento.nombreDepartamento.toLowerCase().includes(texto)
                || String(departamento.numeroDepartamento).includes(texto)
                || departamento.codigoEmpleadoJefe.toLowerCase().includes(texto)
                || (departamento.nombreEmpleadoJefe || "").toLowerCase().includes(texto);
        });
    }

    async function abrirModalDepartamento(departamento) {
        const editandoDepartamento = Boolean(departamento);
        const resultado = await Swal.fire({
            title: "",
            html: htmlModalDepartamento(departamento),
            width: 760,
            customClass: {popup: "cargo-swal"},
            showCancelButton: true,
            confirmButtonText: editandoDepartamento ? "Guardar cambios" : "Guardar",
            cancelButtonText: "Cancelar",
            confirmButtonColor: "#073a40",
            cancelButtonColor: "#a69076",
            preConfirm: function () {
                const datos = leerDepartamentoModal(departamento);
                const estadoAnterior = editando;
                editando = editandoDepartamento;
                const mensaje = validarDepartamentoFormulario(datos);
                editando = estadoAnterior;
                if (mensaje) {
                    Swal.showValidationMessage(mensaje);
                    return false;
                }
                return datos;
            }
        });
        if (!resultado.isConfirmed) {
            return;
        }

        const datos = resultado.value;
        const respuesta = await fetch(editandoDepartamento
                ? apiDepartamentos + "/" + datos.codigoDepartamento
                : apiDepartamentos, {
            method: editandoDepartamento ? "PUT" : "POST",
            headers: {"Content-Type": "application/json"},
            body: JSON.stringify(datos)
        });
        if (!respuesta.ok) {
            mostrarError(await obtenerMensajeError(respuesta, "No se pudo guardar el departamento."));
            return;
        }
        const departamentoGuardado = await respuesta.json();
        await cargarDepartamentos();
        await cargarCargos();
        Swal.fire({
            icon: "success",
            title: editandoDepartamento ? "Departamento actualizado" : "Departamento registrado",
            text: "Código: " + (departamentoGuardado.codigoDepartamento || "xxx"),
            confirmButtonColor: "#073a40"
        });
    }

    function htmlModalDepartamento(departamento) {
        const codigoDepartamento = departamento ? departamento.codigoDepartamento || "" : "";
        const campoCodigo = departamento
            ? '<input type="hidden" id="modalDepartamentoCodigo" value="' + escapeAttr(codigoDepartamento) + '">'
                + inputModal("Código", "modalDepartamentoCodigoVista", codigoDepartamento, "xxx", " readonly")
            : '<input type="hidden" id="modalDepartamentoCodigo" value="">'
                + inputModal("Código", "modalDepartamentoCodigoVista", "xxx", "xxx", " readonly");
        return '<div class="cargo-modal">'
            + '<div class="cargo-modal-head"><span class="cargo-modal-logo"><img src="${pageContext.request.contextPath}/img/monster-logo.png" alt="Monster"></span>'
            + '<div><h3 class="cargo-modal-title">' + (departamento ? "Editar departamento" : "Nuevo departamento") + '</h3><span class="cargo-modal-subtitle">Seleccione responsable y datos del departamento.</span></div></div>'
            + '<div class="cargo-modal-body"><div class="cargo-modal-grid">'
            + campoCodigo
            + inputModal("Nombre", "modalDepartamentoNombre", departamento ? departamento.nombreDepartamento || "" : "", "Investigación", "")
            + '<div><label class="form-label" for="modalDepartamentoJefe">Responsable</label><select class="form-control" id="modalDepartamentoJefe">' + opcionesEmpleados(departamento ? departamento.codigoEmpleadoJefe : "") + '</select></div>'
            + '<div><label class="form-label">Fecha asignación</label><input class="form-control" value="' + fechaHoy() + '" readonly></div>'
            + '</div></div></div>';
    }

    function leerDepartamentoModal(departamento) {
        const codigoModal = document.getElementById("modalDepartamentoCodigo").value.trim().toUpperCase();
        return {
            codigoDepartamento: codigoModal || null,
            nombreDepartamento: document.getElementById("modalDepartamentoNombre").value.trim(),
            numeroDepartamento: departamento ? departamento.numeroDepartamento : null,
            fechaInicioJefatura: fechaHoy(),
            codigoEmpleadoJefe: document.getElementById("modalDepartamentoJefe").value || null
        };
    }

    function opcionesEmpleados(seleccionado) {
        return '<option value="">Seleccione responsable</option>' + empleados.map(function (empleado) {
            const selected = empleado.codigoEmpleado === seleccionado ? " selected" : "";
            return '<option value="' + escapeAttr(empleado.codigoEmpleado) + '"' + selected + '>'
                + escapeHtml(nombreCompletoEmpleado(empleado))
                + '</option>';
        }).join("");
    }

    function editarDepartamento(codigoDepartamento) {
        const departamento = departamentos.find(function (item) {
            return item.codigoDepartamento === codigoDepartamento;
        });

        if (!departamento) {
            return;
        }

        abrirModalDepartamento(departamento);
        return;

        editando = true;
        document.getElementById("formTitulo").textContent = "Editar departamento";
        codigo.value = departamento.codigoDepartamento;
        codigo.readOnly = true;
        nombre.value = departamento.nombreDepartamento;
        numero.value = departamento.numeroDepartamento;
        jefe.value = departamento.codigoEmpleadoJefe;
        fecha.value = fechaHoy();
        pintarEmpleadoJefe();
        pintarListaEmpleadosDisponibles();
    }

    function confirmarEliminar(codigoDepartamento) {
        Swal.fire({
            icon: "warning",
            title: "Eliminar departamento",
            text: "Esta acción quitará el registro seleccionado.",
            showCancelButton: true,
            confirmButtonText: "Eliminar",
            cancelButtonText: "Cancelar",
            confirmButtonColor: "#073a40",
            cancelButtonColor: "#a69076"
        }).then(async function (resultado) {
            if (!resultado.isConfirmed) {
                return;
            }

            const respuesta = await fetch(apiDepartamentos + "/" + codigoDepartamento, {
                method: "DELETE"
            });

            if (!respuesta.ok) {
                mostrarError(await obtenerMensajeError(respuesta, "No se pudo eliminar el departamento."));
                return;
            }

            await cargarDepartamentos();
            limpiarFormulario();
            Swal.fire({
                icon: "success",
                title: "Departamento eliminado",
                text: "El registro fue eliminado correctamente.",
                confirmButtonColor: "#073a40"
            });
        });
    }

    function limpiarFormulario() {
        editando = false;
        document.getElementById("formTitulo").textContent = "Formulario";
        form.reset();
        codigo.value = "xxx";
        codigo.readOnly = true;
        actualizarNumeroAutomatico();
        fecha.value = fechaHoy();
        pintarEmpleadoJefe();
        pintarListaEmpleadosDisponibles();
        nombre.focus();
    }

    function validarDepartamentoFormulario(departamento) {
        if (departamento.codigoDepartamento && departamento.codigoDepartamento.length !== 3) {
            codigo.focus();
            return "El codigo del departamento debe tener 3 caracteres.";
        }

        if (!departamento.nombreDepartamento) {
            nombre.focus();
            return "El nombre del departamento es obligatorio.";
        }

        if (/[0-9]/.test(departamento.nombreDepartamento)) {
            nombre.focus();
            return "El nombre del departamento no debe contener números.";
        }

        if (!departamento.codigoEmpleadoJefe) {
            jefe.focus();
            return "Debe asignar un responsable.";
        }

        if (!buscarEmpleado(departamento.codigoEmpleadoJefe)) {
            jefe.focus();
            return "El responsable indicado no existe. Use Elegir empleado para seleccionar uno válido.";
        }

        if (departamento.fechaInicioJefatura !== fechaHoy()) {
            return "La fecha de jefatura debe ser la fecha actual.";
        }

        const codigoDuplicado = departamentos.some(function (item) {
            return item.codigoDepartamento === departamento.codigoDepartamento && !editando;
        });

        if (codigoDuplicado) {
            codigo.focus();
            return "Ya existe un departamento con ese codigo.";
        }

        const responsableDuplicado = departamentos.some(function (item) {
            return item.codigoEmpleadoJefe === departamento.codigoEmpleadoJefe
                && item.codigoDepartamento !== departamento.codigoDepartamento;
        });

        if (responsableDuplicado) {
            jefe.focus();
            return "Este empleado ya está asignado como responsable de otro departamento.";
        }

        return null;
    }

    function pintarEmpleadoJefe() {
        const empleado = buscarEmpleado(jefe.value);
        if (!empleado) {
            empleadoJefeInfo.innerHTML = '<strong>Responsable</strong><span>Seleccione un codigo de empleado.</span>';
            return;
        }

        empleadoJefeInfo.innerHTML = '<strong>' + nombreCompletoEmpleado(empleado) + '</strong>'
            + '<span>Código: ' + codigoEnmascarado(empleado.codigoEmpleado) + '</span>'
            + '<span>Cédula: ' + (empleado.cedulaEmpleado || "Sin registro") + '</span>'
            + '<span>Email: ' + (empleado.email || "Sin registro") + '</span>'
            + '<span>Teléfono: ' + (empleado.telefono || "Sin registro") + '</span>';
    }

    function mostrarEmpleados() {
        const disponibles = empleadosDisponibles();
        if (!disponibles.length) {
            mostrarError("No hay empleados registrados para asignar como responsable.");
            return;
        }

        const filas = disponibles.map(function (empleado) {
            return '<tr>'
                + '<td><strong>' + codigoEnmascarado(empleado.codigoEmpleado) + '</strong></td>'
                + '<td>' + nombreCompletoEmpleado(empleado) + '</td>'
                + '<td>' + (empleado.email || "Sin correo") + '</td>'
                + '<td>' + (empleado.cedulaEmpleado || "Sin cédula") + '</td>'
                + "<td class=\"text-right\"><button class=\"select-employee-btn\" type=\"button\" onclick=\"seleccionarEmpleado('" + empleado.codigoEmpleado + "')\">Elegir</button></td>"
                + '</tr>';
        }).join("");

        Swal.fire({
            width: 760,
            showConfirmButton: false,
            showCloseButton: true,
            html: '<div class="employee-modal-head">'
                + '<span class="employee-modal-logo"><img src="${pageContext.request.contextPath}/img/monster-logo.png" alt="Monster"></span>'
                + '<div><h3>Elegir responsable</h3><span>Seleccione un empleado registrado para asignarlo al departamento.</span></div>'
                + '</div>'
                + '<div class="table-responsive text-left">'
                + '<table class="table table-sm employee-modal-table">'
                + '<thead><tr><th>Código</th><th>Empleado</th><th>Email</th><th>Cédula</th><th></th></tr></thead>'
                + '<tbody>' + filas + '</tbody>'
                + '</table></div>'
        });
    }

    function seleccionarEmpleado(codigoEmpleado) {
        jefe.value = codigoEmpleado;
        pintarEmpleadoJefe();
        Swal.close();
        jefe.focus();
    }

    function buscarEmpleado(codigoEmpleado) {
        const codigoBuscado = (codigoEmpleado || "").trim().toUpperCase();
        return empleados.find(function (empleado) {
            return empleado.codigoEmpleado === codigoBuscado;
        });
    }

    function pintarListaEmpleadosDisponibles() {
        empleadosList.innerHTML = "";
    }

    function empleadosDisponibles() {
        const departamentoActual = editando ? codigo.value.trim().toUpperCase() : "";
        return empleados.filter(function (empleado) {
            const asignado = departamentos.some(function (departamento) {
                return departamento.codigoEmpleadoJefe === empleado.codigoEmpleado
                    && departamento.codigoDepartamento !== departamentoActual;
            });
            return !asignado;
        });
    }

    function actualizarNumeroAutomatico() {
        if (editando) {
            return;
        }

        const mayorNumero = departamentos.reduce(function (mayor, departamento) {
            return Math.max(mayor, Number(departamento.numeroDepartamento) || 0);
        }, 0);
        numero.value = mayorNumero + 1;
    }

    function nombreCompletoEmpleado(empleado) {
        return [
            empleado.primerNombre,
            empleado.segundoNombre,
            empleado.apellidos
        ].filter(Boolean).join(" ");
    }

    function nombresEmpleado(empleado) {
        return [
            empleado.primerNombre,
            empleado.segundoNombre
        ].filter(Boolean).join(" ");
    }

    function buscarEmpleadoCrudPorCodigo(codigoEmpleado) {
        const codigoBuscado = (codigoEmpleado || "").trim().toUpperCase();
        return empleadosCrud.find(function (empleado) {
            return empleado.codigoEmpleado === codigoBuscado;
        });
    }

    function empleadoProtegido(empleado) {
        if (!empleado) {
            return false;
        }
        const nombre = normalizarTextoEmpleado(nombreCompletoEmpleado(empleado));
        const esJoffreGomez = nombre.includes("joffre") && nombre.includes("gomez");
        const esCodigoBase = (empleado.codigoEmpleado || "").trim().toUpperCase() === "E01";
        const esRrhh = (empleado.codigoDepartamento || "").trim().toUpperCase() === "D00";
        return esRrhh && (esJoffreGomez || esCodigoBase);
    }

    function normalizarTextoEmpleado(valor) {
        const texto = String(valor || "");
        return (texto.normalize ? texto.normalize("NFD").replace(/[\u0300-\u036f]/g, "") : texto)
            .toLowerCase()
            .trim();
    }

    function buscarDepartamentoPorCodigo(codigoDepartamento) {
        const codigoBuscado = (codigoDepartamento || "").trim().toUpperCase();
        return departamentos.find(function (departamento) {
            return departamento.codigoDepartamento === codigoBuscado;
        });
    }

    function buscarCargoPorCodigo(codigoCargo) {
        const codigoBuscado = (codigoCargo || "").trim().toUpperCase();
        return cargos.find(function (cargo) {
            return cargo.codigoCargo === codigoBuscado;
        });
    }

    function nombreDepartamentoEmpleado(empleado) {
        const departamento = buscarDepartamentoPorCodigo(empleado.codigoDepartamento);
        return departamento ? departamento.nombreDepartamento : "Sin departamento";
    }

    function nombreDepartamentoEmpleadoDetalle(empleado, departamento) {
        if (departamento && departamento.nombreDepartamento) {
            return departamento.nombreDepartamento;
        }

        return nombreDepartamentoEmpleado(empleado);
    }

    function nombreCargoEmpleado(empleado) {
        const cargo = buscarCargoPorCodigo(empleado.codigoCargo);
        return cargo ? cargo.descripcionCargo : "Sin cargo";
    }

    function nombreCargoEmpleadoDetalle(empleado, cargo) {
        if (cargo && cargo.descripcionCargo) {
            return cargo.descripcionCargo;
        }

        return nombreCargoEmpleado(empleado);
    }

    function fotoEmpleadoHtml(empleado) {
        const foto = (empleado.foto || "").trim();
        if (!foto) {
            return '<span class="employee-photo">' + inicialesResponsable(nombreCompletoEmpleado(empleado), empleado.codigoEmpleado) + '</span>';
        }

        return '<span class="employee-photo"><img src="' + escapeAttr(rutaFotoEmpleado(foto)) + '" alt="' + escapeAttr(nombreCompletoEmpleado(empleado)) + '"></span>';
    }

    function actualizarFotoPreview(empleado) {
        if (!empleado) {
            empleadoFotoPreview.innerHTML = '<i class="bi bi-person"></i>';
            return;
        }
        if (!empleado.foto) {
            const iniciales = inicialesResponsable(nombreCompletoEmpleado(empleado), empleado.codigoEmpleado);
            empleadoFotoPreview.innerHTML = '<span>' + escapeHtml(iniciales) + '</span>';
            return;
        }
        const img = new Image();
        img.alt = "";
        img.style.cssText = "height:100%;width:100%;object-fit:cover";
        img.onerror = function () {
            const iniciales = inicialesResponsable(nombreCompletoEmpleado(empleado), empleado.codigoEmpleado);
            empleadoFotoPreview.innerHTML = '<span>' + escapeHtml(iniciales) + '</span>';
        };
        img.src = rutaFotoEmpleado(empleado.foto);
        empleadoFotoPreview.innerHTML = "";
        empleadoFotoPreview.appendChild(img);
    }

    function actualizarFotoPreviewLocal(archivo) {
        const lector = new FileReader();
        lector.onload = function (event) {
            empleadoFotoPreview.innerHTML = '<img src="' + escapeAttr(event.target.result) + '" alt="Foto seleccionada">';
        };
        lector.readAsDataURL(archivo);
    }

    function archivoFotoSeleccionado(input) {
        return input && input.files && input.files.length ? input.files[0] : null;
    }

    function validarArchivoFoto(archivo) {
        if (!archivo) {
            return null;
        }

        const extensionesPermitidas = ["jpg", "jpeg", "png", "gif", "webp"];
        const tiposPermitidos = ["image/jpeg", "image/png", "image/gif", "image/webp"];
        const nombre = archivo.name || "";
        const extension = nombre.includes(".") ? nombre.split(".").pop().toLowerCase() : "";
        if (!extensionesPermitidas.includes(extension) || !tiposPermitidos.includes(archivo.type)) {
            return "Solo se permiten imagenes JPG, JPEG, PNG, GIF o WEBP.";
        }

        if (archivo.size > 2 * 1024 * 1024) {
            return "La foto no debe superar 2 MB.";
        }

        return null;
    }

    async function subirFotoSeleccionada(input) {
        const archivo = archivoFotoSeleccionado(input);
        if (!archivo) {
            return null;
        }

        const mensaje = validarArchivoFoto(archivo);
        if (mensaje) {
            mostrarError(mensaje);
            return false;
        }

        const datos = new FormData();
        datos.append("foto", archivo);
        const respuesta = await fetch(apiEmpleadosCrud + "/foto", {
            method: "POST",
            body: datos
        });

        if (!respuesta.ok) {
            mostrarError(await obtenerMensajeError(respuesta, "No se pudo subir la foto."));
            return false;
        }

        const resultado = await respuesta.json();
        return resultado.foto || null;
    }

    function rutaFotoEmpleado(foto) {
        if (foto.startsWith("http://") || foto.startsWith("https://") || foto.startsWith("/")) {
            return foto.startsWith("/") ? "${pageContext.request.contextPath}" + foto : foto;
        }

        return "${pageContext.request.contextPath}/img/" + foto;
    }

    function escapeHtml(valor) {
        return String(valor == null ? "" : valor)
            .replace(/&/g, "&amp;")
            .replace(/</g, "&lt;")
            .replace(/>/g, "&gt;")
            .replace(/"/g, "&quot;")
            .replace(/'/g, "&#39;");
    }

    function escapeAttr(valor) {
        return escapeHtml(valor);
    }

    function codigoEnmascarado(valor) {
        return valor || "xxx";
    }

    function inicialesResponsable(nombre, codigoEmpleado) {
        const iniciales = (nombre || "").split(" ")
            .filter(Boolean)
            .slice(0, 2)
            .map(function (parte) {
                return parte.charAt(0).toUpperCase();
            })
            .join("");
        return iniciales || codigoEmpleado;
    }

    function formatearFecha(fecha) {
        if (!fecha) return "";
        const solo = String(fecha).split("T")[0];
        if (!/^\d{4}-\d{2}-\d{2}$/.test(solo)) return String(fecha);
        const partes = solo.split("-");
        return partes[2] + "/" + partes[1] + "/" + partes[0];
    }

    function fechaHoy() {
        const hoy = new Date();
        const mes = String(hoy.getMonth() + 1).padStart(2, "0");
        const dia = String(hoy.getDate()).padStart(2, "0");
        return hoy.getFullYear() + "-" + mes + "-" + dia;
    }

    function mostrarError(mensaje) {
        Swal.fire({
            icon: "error",
            title: "Operación no completada",
            text: mensaje,
            confirmButtonColor: "#073a40"
        });
    }

    async function obtenerMensajeError(respuesta, mensajeDefecto) {
        try {
            const datos = await respuesta.json();
            return datos.mensaje || mensajeDefecto;
        } catch (error) {
            return mensajeDefecto;
        }
    }
</script>
<% } %>
</body>
</html>
