package edu.ec.monster.ORM_JAVA_GR02.reporte;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Cargo;
import edu.ec.monster.ORM_JAVA_GR02.modelo.Departamento;
import edu.ec.monster.ORM_JAVA_GR02.modelo.Empleado;
import edu.ec.monster.ORM_JAVA_GR02.servicio.ReporteServicio;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.ss.util.CellRangeAddress;
import org.apache.poi.xssf.usermodel.XSSFColor;
import org.apache.poi.xssf.usermodel.XSSFCellStyle;
import org.apache.poi.xssf.usermodel.XSSFFont;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.ByteArrayOutputStream;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;

public class ExcelExportador {

    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    private static final byte[] COLOR_PRIMARY = new byte[]{7, 58, 64};
    private static final byte[] COLOR_ALT_ROW = new byte[]{(byte)238, (byte)245, (byte)243};
    private static final byte[] COLOR_GOLD = new byte[]{(byte)166, (byte)144, (byte)118};

    public static byte[] exportarEmpleados(List<Empleado> empleados, ReporteServicio servicio) throws Exception {
        try (XSSFWorkbook wb = new XSSFWorkbook()) {
            Sheet sheet = wb.createSheet("Empleados");
            sheet.setDefaultRowHeightInPoints(18);

            XSSFCellStyle titleStyle = crearEstiloTitulo(wb, COLOR_PRIMARY);
            XSSFCellStyle headerStyle = crearEstiloHeader(wb, COLOR_PRIMARY);
            XSSFCellStyle dataStyle = crearEstiloDato(wb, null);
            XSSFCellStyle dataAltStyle = crearEstiloDato(wb, COLOR_ALT_ROW);

            // Fila de título
            Row titleRow = sheet.createRow(0);
            titleRow.setHeightInPoints(28);
            Cell titleCell = titleRow.createCell(0);
            titleCell.setCellValue("MONSTER ENTERPRISE — Reporte de Empleados");
            titleCell.setCellStyle(titleStyle);
            sheet.addMergedRegion(new CellRangeAddress(0, 0, 0, 10));

            // Fila de fecha
            Row dateRow = sheet.createRow(1);
            Cell dateCell = dateRow.createCell(0);
            dateCell.setCellValue("Generado el: " + FMT.format(LocalDate.now()) + "   |   Total: " + empleados.size() + " empleados");
            XSSFCellStyle dateStyle = crearEstiloFecha(wb, COLOR_GOLD);
            dateCell.setCellStyle(dateStyle);
            sheet.addMergedRegion(new CellRangeAddress(1, 1, 0, 10));

            // Fila vacía
            sheet.createRow(2);

            // Encabezados
            String[] headers = {"Código", "Apellidos", "Primer Nombre", "Segundo Nombre",
                    "Cédula", "Email", "Teléfono", "Departamento", "Cargo",
                    "F. Nacimiento", "Dirección"};
            Row headerRow = sheet.createRow(3);
            headerRow.setHeightInPoints(20);
            for (int i = 0; i < headers.length; i++) {
                Cell cell = headerRow.createCell(i);
                cell.setCellValue(headers[i]);
                cell.setCellStyle(headerStyle);
            }

            // Datos
            int rowNum = 4;
            for (Empleado e : empleados) {
                Row row = sheet.createRow(rowNum);
                row.setHeightInPoints(16);
                XSSFCellStyle style = (rowNum % 2 == 0) ? dataAltStyle : dataStyle;
                crearCelda(row, 0, e.getCodigoEmpleado(), style);
                crearCelda(row, 1, e.getApellidos(), style);
                crearCelda(row, 2, e.getPrimerNombre(), style);
                crearCelda(row, 3, e.getSegundoNombre(), style);
                crearCelda(row, 4, e.getCedulaEmpleado(), style);
                crearCelda(row, 5, e.getEmail(), style);
                crearCelda(row, 6, e.getTelefono(), style);
                crearCelda(row, 7, servicio.nombreDepartamento(e.getCodigoDepartamento()), style);
                crearCelda(row, 8, servicio.nombreCargo(e.getCodigoCargo()), style);
                crearCelda(row, 9, e.getFechaNacimiento() != null ? FMT.format(e.getFechaNacimiento()) : "", style);
                crearCelda(row, 10, e.getDireccion(), style);
                rowNum++;
            }

            for (int i = 0; i <= 10; i++) sheet.autoSizeColumn(i);

            ByteArrayOutputStream out = new ByteArrayOutputStream();
            wb.write(out);
            return out.toByteArray();
        }
    }

    public static byte[] exportarDepartamentos(List<Departamento> departamentos, ReporteServicio servicio) throws Exception {
        try (XSSFWorkbook wb = new XSSFWorkbook()) {
            Sheet sheet = wb.createSheet("Departamentos");
            sheet.setDefaultRowHeightInPoints(18);

            XSSFCellStyle titleStyle = crearEstiloTitulo(wb, COLOR_PRIMARY);
            XSSFCellStyle headerStyle = crearEstiloHeader(wb, COLOR_PRIMARY);
            XSSFCellStyle dataStyle = crearEstiloDato(wb, null);
            XSSFCellStyle dataAltStyle = crearEstiloDato(wb, COLOR_ALT_ROW);

            Row titleRow = sheet.createRow(0);
            titleRow.setHeightInPoints(28);
            Cell titleCell = titleRow.createCell(0);
            titleCell.setCellValue("MONSTER ENTERPRISE — Reporte de Departamentos");
            titleCell.setCellStyle(titleStyle);
            sheet.addMergedRegion(new CellRangeAddress(0, 0, 0, 4));

            Row dateRow = sheet.createRow(1);
            Cell dateCell = dateRow.createCell(0);
            dateCell.setCellValue("Generado el: " + FMT.format(LocalDate.now()) + "   |   Total: " + departamentos.size() + " departamentos");
            dateCell.setCellStyle(crearEstiloFecha(wb, COLOR_GOLD));
            sheet.addMergedRegion(new CellRangeAddress(1, 1, 0, 4));

            sheet.createRow(2);

            String[] headers = {"Código", "Nombre del Departamento", "Número", "Jefe del Departamento", "F. Inicio Jefatura"};
            Row headerRow = sheet.createRow(3);
            headerRow.setHeightInPoints(20);
            for (int i = 0; i < headers.length; i++) {
                Cell cell = headerRow.createCell(i);
                cell.setCellValue(headers[i]);
                cell.setCellStyle(headerStyle);
            }

            int rowNum = 4;
            for (Departamento d : departamentos) {
                Row row = sheet.createRow(rowNum);
                row.setHeightInPoints(16);
                XSSFCellStyle style = (rowNum % 2 == 0) ? dataAltStyle : dataStyle;
                crearCelda(row, 0, d.getCodigoDepartamento(), style);
                crearCelda(row, 1, d.getNombreDepartamento(), style);
                crearCelda(row, 2, d.getNumeroDepartamento() != null ? String.valueOf(d.getNumeroDepartamento()) : "", style);
                crearCelda(row, 3, servicio.nombreEmpleado(d.getCodigoEmpleadoJefe()), style);
                crearCelda(row, 4, d.getFechaInicioJefatura() != null ? FMT.format(d.getFechaInicioJefatura()) : "", style);
                rowNum++;
            }

            for (int i = 0; i <= 4; i++) sheet.autoSizeColumn(i);

            ByteArrayOutputStream out = new ByteArrayOutputStream();
            wb.write(out);
            return out.toByteArray();
        }
    }

    public static byte[] exportarCargos(List<Cargo> cargos, ReporteServicio servicio) throws Exception {
        try (XSSFWorkbook wb = new XSSFWorkbook()) {
            Sheet sheet = wb.createSheet("Cargos");
            sheet.setDefaultRowHeightInPoints(18);

            XSSFCellStyle titleStyle = crearEstiloTitulo(wb, COLOR_PRIMARY);
            XSSFCellStyle headerStyle = crearEstiloHeader(wb, COLOR_PRIMARY);
            XSSFCellStyle dataStyle = crearEstiloDato(wb, null);
            XSSFCellStyle dataAltStyle = crearEstiloDato(wb, COLOR_ALT_ROW);

            Row titleRow = sheet.createRow(0);
            titleRow.setHeightInPoints(28);
            Cell titleCell = titleRow.createCell(0);
            titleCell.setCellValue("MONSTER ENTERPRISE — Reporte de Cargos");
            titleCell.setCellStyle(titleStyle);
            sheet.addMergedRegion(new CellRangeAddress(0, 0, 0, 3));

            Row dateRow = sheet.createRow(1);
            Cell dateCell = dateRow.createCell(0);
            dateCell.setCellValue("Generado el: " + FMT.format(LocalDate.now()) + "   |   Total: " + cargos.size() + " cargos");
            dateCell.setCellStyle(crearEstiloFecha(wb, COLOR_GOLD));
            sheet.addMergedRegion(new CellRangeAddress(1, 1, 0, 3));

            sheet.createRow(2);

            String[] headers = {"Código", "Descripción del Cargo", "Departamento", "Preestablecido"};
            Row headerRow = sheet.createRow(3);
            headerRow.setHeightInPoints(20);
            for (int i = 0; i < headers.length; i++) {
                Cell cell = headerRow.createCell(i);
                cell.setCellValue(headers[i]);
                cell.setCellStyle(headerStyle);
            }

            int rowNum = 4;
            for (Cargo c : cargos) {
                Row row = sheet.createRow(rowNum);
                row.setHeightInPoints(16);
                XSSFCellStyle style = (rowNum % 2 == 0) ? dataAltStyle : dataStyle;
                crearCelda(row, 0, c.getCodigoCargo(), style);
                crearCelda(row, 1, c.getDescripcionCargo(), style);
                crearCelda(row, 2, servicio.nombreDepartamento(c.getCodigoDepartamento()), style);
                crearCelda(row, 3, Boolean.TRUE.equals(c.getPreestablecido()) ? "Sí" : "No", style);
                rowNum++;
            }

            for (int i = 0; i <= 3; i++) sheet.autoSizeColumn(i);

            ByteArrayOutputStream out = new ByteArrayOutputStream();
            wb.write(out);
            return out.toByteArray();
        }
    }

    // ── Utilidades de estilo ──────────────────────────────────────────────────

    private static void crearCelda(Row row, int col, String value, XSSFCellStyle style) {
        Cell cell = row.createCell(col);
        cell.setCellValue(value != null ? value : "");
        cell.setCellStyle(style);
    }

    private static XSSFCellStyle crearEstiloTitulo(XSSFWorkbook wb, byte[] rgb) {
        XSSFCellStyle style = wb.createCellStyle();
        XSSFFont font = wb.createFont();
        font.setBold(true);
        font.setFontHeightInPoints((short) 14);
        font.setColor(new XSSFColor(new byte[]{(byte)255, (byte)255, (byte)255}, null));
        style.setFont(font);
        style.setFillForegroundColor(new XSSFColor(rgb, null));
        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        style.setAlignment(HorizontalAlignment.CENTER);
        style.setVerticalAlignment(VerticalAlignment.CENTER);
        return style;
    }

    private static XSSFCellStyle crearEstiloFecha(XSSFWorkbook wb, byte[] rgb) {
        XSSFCellStyle style = wb.createCellStyle();
        XSSFFont font = wb.createFont();
        font.setItalic(true);
        font.setFontHeightInPoints((short) 10);
        font.setColor(new XSSFColor(new byte[]{(byte)255, (byte)255, (byte)255}, null));
        style.setFont(font);
        style.setFillForegroundColor(new XSSFColor(rgb, null));
        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        style.setAlignment(HorizontalAlignment.LEFT);
        style.setVerticalAlignment(VerticalAlignment.CENTER);
        return style;
    }

    private static XSSFCellStyle crearEstiloHeader(XSSFWorkbook wb, byte[] rgb) {
        XSSFCellStyle style = wb.createCellStyle();
        XSSFFont font = wb.createFont();
        font.setBold(true);
        font.setFontHeightInPoints((short) 10);
        font.setColor(new XSSFColor(new byte[]{(byte)255, (byte)255, (byte)255}, null));
        style.setFont(font);
        style.setFillForegroundColor(new XSSFColor(rgb, null));
        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        style.setAlignment(HorizontalAlignment.CENTER);
        style.setVerticalAlignment(VerticalAlignment.CENTER);
        style.setBorderBottom(BorderStyle.THIN);
        style.setBorderTop(BorderStyle.THIN);
        style.setBorderLeft(BorderStyle.THIN);
        style.setBorderRight(BorderStyle.THIN);
        style.setBottomBorderColor(new XSSFColor(new byte[]{(byte)255, (byte)255, (byte)255}, null));
        return style;
    }

    private static XSSFCellStyle crearEstiloDato(XSSFWorkbook wb, byte[] rgb) {
        XSSFCellStyle style = wb.createCellStyle();
        XSSFFont font = wb.createFont();
        font.setFontHeightInPoints((short) 10);
        style.setFont(font);
        if (rgb != null) {
            style.setFillForegroundColor(new XSSFColor(rgb, null));
            style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        }
        style.setBorderBottom(BorderStyle.THIN);
        style.setBorderTop(BorderStyle.THIN);
        style.setBorderLeft(BorderStyle.THIN);
        style.setBorderRight(BorderStyle.THIN);
        XSSFColor borderColor = new XSSFColor(new byte[]{(byte)210, (byte)220, (byte)218}, null);
        style.setTopBorderColor(borderColor);
        style.setBottomBorderColor(borderColor);
        style.setLeftBorderColor(borderColor);
        style.setRightBorderColor(borderColor);
        style.setVerticalAlignment(VerticalAlignment.CENTER);
        return style;
    }
}
