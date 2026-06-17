package edu.ec.monster.ORM_JAVA_GR02.reporte;

import com.lowagie.text.*;
import com.lowagie.text.Font;
import com.lowagie.text.pdf.*;
import com.lowagie.text.pdf.draw.LineSeparator;
import edu.ec.monster.ORM_JAVA_GR02.modelo.Cargo;
import edu.ec.monster.ORM_JAVA_GR02.modelo.Departamento;
import edu.ec.monster.ORM_JAVA_GR02.modelo.Empleado;
import edu.ec.monster.ORM_JAVA_GR02.servicio.ReporteServicio;

import java.awt.Color;
import java.io.ByteArrayOutputStream;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;

public class PdfExportador {

    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    private static final Color COLOR_PRIMARY   = new Color(7, 58, 64);
    private static final Color COLOR_GOLD      = new Color(166, 144, 118);
    private static final Color COLOR_ALT_ROW   = new Color(238, 245, 243);
    private static final Color COLOR_WHITE     = Color.WHITE;
    private static final Color COLOR_TEXT      = new Color(40, 40, 40);
    private static final Color COLOR_BORDER    = new Color(210, 220, 218);

    public static byte[] exportarEmpleados(List<Empleado> empleados, ReporteServicio servicio) throws Exception {
        Document doc = new Document(PageSize.A4.rotate(), 28, 28, 40, 28);
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        PdfWriter writer = PdfWriter.getInstance(doc, out);
        agregarMarcaDeAgua(writer);
        doc.open();

        agregarEncabezado(doc, "Reporte de Empleados", empleados.size() + " empleados registrados");

        PdfPTable table = new PdfPTable(9);
        table.setWidthPercentage(100);
        table.setSpacingBefore(12f);
        table.setWidths(new float[]{1.4f, 3.2f, 2.8f, 3.4f, 2.6f, 2.4f, 2.8f, 2.8f, 2f});

        String[] headers = {"Código", "Apellidos", "Nombres", "Email",
                "Cédula", "Teléfono", "Departamento", "Cargo", "F. Nacimiento"};
        for (String h : headers) agregarCeldaHeader(table, h);

        boolean alt = false;
        for (Empleado e : empleados) {
            Color bg = alt ? COLOR_ALT_ROW : COLOR_WHITE;
            String nombres = join(e.getPrimerNombre(), e.getSegundoNombre());
            agregarCelda(table, nvl(e.getCodigoEmpleado()), bg, Element.ALIGN_CENTER);
            agregarCelda(table, nvl(e.getApellidos()), bg, Element.ALIGN_LEFT);
            agregarCelda(table, nombres, bg, Element.ALIGN_LEFT);
            agregarCelda(table, nvl(e.getEmail()), bg, Element.ALIGN_LEFT);
            agregarCelda(table, nvl(e.getCedulaEmpleado()), bg, Element.ALIGN_CENTER);
            agregarCelda(table, nvl(e.getTelefono()), bg, Element.ALIGN_CENTER);
            agregarCelda(table, servicio.nombreDepartamento(e.getCodigoDepartamento()), bg, Element.ALIGN_LEFT);
            agregarCelda(table, servicio.nombreCargo(e.getCodigoCargo()), bg, Element.ALIGN_LEFT);
            agregarCelda(table, e.getFechaNacimiento() != null ? FMT.format(e.getFechaNacimiento()) : "—", bg, Element.ALIGN_CENTER);
            alt = !alt;
        }

        doc.add(table);
        agregarPie(doc, "Total: " + empleados.size() + " empleados  |  Generado el " + FMT.format(LocalDate.now()));
        doc.close();
        return out.toByteArray();
    }

    public static byte[] exportarDepartamentos(List<Departamento> departamentos, ReporteServicio servicio) throws Exception {
        Document doc = new Document(PageSize.A4, 36, 36, 48, 36);
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        PdfWriter writer = PdfWriter.getInstance(doc, out);
        agregarMarcaDeAgua(writer);
        doc.open();

        agregarEncabezado(doc, "Reporte de Departamentos", departamentos.size() + " departamentos registrados");

        PdfPTable table = new PdfPTable(5);
        table.setWidthPercentage(100);
        table.setSpacingBefore(12f);
        table.setWidths(new float[]{1.5f, 4.5f, 1.5f, 4f, 2.5f});

        String[] headers = {"Código", "Nombre del Departamento", "Número", "Jefe del Departamento", "F. Inicio Jefatura"};
        for (String h : headers) agregarCeldaHeader(table, h);

        boolean alt = false;
        for (Departamento d : departamentos) {
            Color bg = alt ? COLOR_ALT_ROW : COLOR_WHITE;
            agregarCelda(table, nvl(d.getCodigoDepartamento()), bg, Element.ALIGN_CENTER);
            agregarCelda(table, nvl(d.getNombreDepartamento()), bg, Element.ALIGN_LEFT);
            agregarCelda(table, d.getNumeroDepartamento() != null ? String.valueOf(d.getNumeroDepartamento()) : "—", bg, Element.ALIGN_CENTER);
            agregarCelda(table, servicio.nombreEmpleado(d.getCodigoEmpleadoJefe()), bg, Element.ALIGN_LEFT);
            agregarCelda(table, d.getFechaInicioJefatura() != null ? FMT.format(d.getFechaInicioJefatura()) : "—", bg, Element.ALIGN_CENTER);
            alt = !alt;
        }

        doc.add(table);
        agregarPie(doc, "Total: " + departamentos.size() + " departamentos  |  Generado el " + FMT.format(LocalDate.now()));
        doc.close();
        return out.toByteArray();
    }

    public static byte[] exportarCargos(List<Cargo> cargos, ReporteServicio servicio) throws Exception {
        Document doc = new Document(PageSize.A4, 36, 36, 48, 36);
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        PdfWriter writer = PdfWriter.getInstance(doc, out);
        agregarMarcaDeAgua(writer);
        doc.open();

        agregarEncabezado(doc, "Reporte de Cargos", cargos.size() + " cargos registrados");

        PdfPTable table = new PdfPTable(4);
        table.setWidthPercentage(100);
        table.setSpacingBefore(12f);
        table.setWidths(new float[]{1.5f, 5f, 4f, 2f});

        String[] headers = {"Código", "Descripción del Cargo", "Departamento", "Preestablecido"};
        for (String h : headers) agregarCeldaHeader(table, h);

        boolean alt = false;
        for (Cargo c : cargos) {
            Color bg = alt ? COLOR_ALT_ROW : COLOR_WHITE;
            agregarCelda(table, nvl(c.getCodigoCargo()), bg, Element.ALIGN_CENTER);
            agregarCelda(table, nvl(c.getDescripcionCargo()), bg, Element.ALIGN_LEFT);
            agregarCelda(table, servicio.nombreDepartamento(c.getCodigoDepartamento()), bg, Element.ALIGN_LEFT);
            agregarCelda(table, Boolean.TRUE.equals(c.getPreestablecido()) ? "Sí" : "No", bg, Element.ALIGN_CENTER);
            alt = !alt;
        }

        doc.add(table);
        agregarPie(doc, "Total: " + cargos.size() + " cargos  |  Generado el " + FMT.format(LocalDate.now()));
        doc.close();
        return out.toByteArray();
    }

    // ── Encabezado ───────────────────────────────────────────────────────────

    private static void agregarEncabezado(Document doc, String titulo, String subtitulo) throws DocumentException {
        Font fEmpresa  = new Font(Font.HELVETICA, 20, Font.BOLD,   COLOR_PRIMARY);
        Font fTitulo   = new Font(Font.HELVETICA, 13, Font.BOLD,   COLOR_GOLD);
        Font fSubtitulo = new Font(Font.HELVETICA, 9,  Font.NORMAL, new Color(100, 100, 100));

        Paragraph empresa = new Paragraph("MONSTER ENTERPRISE", fEmpresa);
        empresa.setAlignment(Element.ALIGN_CENTER);
        empresa.setSpacingAfter(3f);

        Paragraph t = new Paragraph(titulo, fTitulo);
        t.setAlignment(Element.ALIGN_CENTER);
        t.setSpacingAfter(2f);

        Paragraph sub = new Paragraph(subtitulo + "  ·  " + FMT.format(LocalDate.now()), fSubtitulo);
        sub.setAlignment(Element.ALIGN_CENTER);
        sub.setSpacingAfter(8f);

        doc.add(empresa);
        doc.add(t);
        doc.add(sub);
        doc.add(new LineSeparator(1.5f, 100, COLOR_GOLD, Element.ALIGN_CENTER, -2));
    }

    // ── Celdas ───────────────────────────────────────────────────────────────

    private static void agregarCeldaHeader(PdfPTable table, String texto) {
        Font font = new Font(Font.HELVETICA, 9, Font.BOLD, COLOR_WHITE);
        PdfPCell cell = new PdfPCell(new Phrase(texto, font));
        cell.setBackgroundColor(COLOR_PRIMARY);
        cell.setHorizontalAlignment(Element.ALIGN_CENTER);
        cell.setVerticalAlignment(Element.ALIGN_MIDDLE);
        cell.setPadding(6f);
        cell.setBorderColor(COLOR_WHITE);
        cell.setBorderWidth(0.5f);
        table.addCell(cell);
    }

    private static void agregarCelda(PdfPTable table, String texto, Color bg, int alignment) {
        Font font = new Font(Font.HELVETICA, 8, Font.NORMAL, COLOR_TEXT);
        PdfPCell cell = new PdfPCell(new Phrase(texto, font));
        cell.setBackgroundColor(bg);
        cell.setHorizontalAlignment(alignment);
        cell.setVerticalAlignment(Element.ALIGN_MIDDLE);
        cell.setPadding(5f);
        cell.setBorderColor(COLOR_BORDER);
        cell.setBorderWidth(0.4f);
        table.addCell(cell);
    }

    // ── Pie de página ────────────────────────────────────────────────────────

    private static void agregarPie(Document doc, String texto) throws DocumentException {
        Font font = new Font(Font.HELVETICA, 8, Font.ITALIC, new Color(140, 140, 140));
        Paragraph pie = new Paragraph(texto, font);
        pie.setAlignment(Element.ALIGN_RIGHT);
        pie.setSpacingBefore(10f);
        doc.add(pie);
    }

    // ── Marca de agua ────────────────────────────────────────────────────────

    private static void agregarMarcaDeAgua(PdfWriter writer) {
        writer.setPageEvent(new PdfPageEventHelper() {
            @Override
            public void onEndPage(PdfWriter w, Document d) {
                PdfContentByte cb = w.getDirectContentUnder();
                cb.saveState();
                Font font = new Font(Font.HELVETICA, 52, Font.BOLD,
                        new Color(7, 58, 64, 18));
                Phrase phrase = new Phrase("MONSTER ENTERPRISE", font);
                ColumnText.showTextAligned(cb, Element.ALIGN_CENTER,
                        phrase,
                        d.getPageSize().getWidth() / 2,
                        d.getPageSize().getHeight() / 2,
                        45);
                cb.restoreState();
            }
        });
    }

    // ── Helpers ──────────────────────────────────────────────────────────────

    private static String nvl(String s) {
        return s != null && !s.isBlank() ? s : "—";
    }

    private static String join(String a, String b) {
        String s = ((a != null ? a : "") + " " + (b != null ? b : "")).trim();
        return s.isEmpty() ? "—" : s;
    }
}
