using System;
using System.Collections.Generic;
using System.IO;
using iTextSharp.text;
using iTextSharp.text.pdf;
using iTextSharp.text.pdf.draw;
using PRY_MONSTER_DOTNET_GR02.Models;
using Font = iTextSharp.text.Font;

namespace PRY_MONSTER_DOTNET_GR02.Exportadores
{
    public static class PdfExportador
    {
        private static readonly BaseColor ColorPrimary = new BaseColor(7, 58, 64);
        private static readonly BaseColor ColorGold    = new BaseColor(166, 144, 118);
        private static readonly BaseColor ColorAlt     = new BaseColor(238, 245, 243);
        private static readonly BaseColor ColorWhite   = BaseColor.WHITE;
        private static readonly BaseColor ColorText    = new BaseColor(40, 40, 40);
        private static readonly BaseColor ColorBorder  = new BaseColor(210, 220, 218);

        private const string Fmt = "dd/MM/yyyy";

        public static byte[] ExportarEmpleados(List<Empleado> empleados)
        {
            var doc = new Document(PageSize.A4.Rotate(), 28, 28, 40, 28);
            var ms  = new MemoryStream();
            var writer = PdfWriter.GetInstance(doc, ms);
            AgregarMarcaDeAgua(writer);
            doc.Open();

            AgregarEncabezado(doc, "Reporte de Empleados", empleados.Count + " empleados registrados");

            var table = new PdfPTable(9);
            table.WidthPercentage = 100;
            table.SpacingBefore = 12f;
            table.SetWidths(new float[] { 1.4f, 3.2f, 2.8f, 3.4f, 2.6f, 2.4f, 2.8f, 2.8f, 2f });

            foreach (var h in new[] { "Código", "Apellidos", "Nombres", "Email", "Cédula", "Teléfono", "Departamento", "Cargo", "F. Nacimiento" })
                AgregarCeldaHeader(table, h);

            bool alt = false;
            foreach (var e in empleados)
            {
                var bg = alt ? ColorAlt : ColorWhite;
                var nombres = string.Join(" ", new[] { e.PrimerNombre, e.SegundoNombre }).Trim();
                AgregarCelda(table, Nvl(e.CodigoEmpleado), bg, Element.ALIGN_CENTER);
                AgregarCelda(table, Nvl(e.Apellidos), bg, Element.ALIGN_LEFT);
                AgregarCelda(table, Nvl(nombres), bg, Element.ALIGN_LEFT);
                AgregarCelda(table, Nvl(e.Email), bg, Element.ALIGN_LEFT);
                AgregarCelda(table, Nvl(e.CedulaEmpleado), bg, Element.ALIGN_CENTER);
                AgregarCelda(table, Nvl(e.Telefono), bg, Element.ALIGN_CENTER);
                AgregarCelda(table, Nvl(e.NombreDepartamento), bg, Element.ALIGN_LEFT);
                AgregarCelda(table, Nvl(e.DescripcionCargo), bg, Element.ALIGN_LEFT);
                AgregarCelda(table, e.FechaNacimiento.HasValue ? e.FechaNacimiento.Value.ToString(Fmt) : "—", bg, Element.ALIGN_CENTER);
                alt = !alt;
            }

            doc.Add(table);
            AgregarPie(doc, "Total: " + empleados.Count + " empleados  |  Generado el " + DateTime.Today.ToString(Fmt));
            doc.Close();
            return ms.ToArray();
        }

        public static byte[] ExportarDepartamentos(List<Departamento> departamentos)
        {
            var doc = new Document(PageSize.A4, 36, 36, 48, 36);
            var ms  = new MemoryStream();
            var writer = PdfWriter.GetInstance(doc, ms);
            AgregarMarcaDeAgua(writer);
            doc.Open();

            AgregarEncabezado(doc, "Reporte de Departamentos", departamentos.Count + " departamentos registrados");

            var table = new PdfPTable(5);
            table.WidthPercentage = 100;
            table.SpacingBefore = 12f;
            table.SetWidths(new float[] { 1.5f, 4.5f, 1.5f, 4f, 2.5f });

            foreach (var h in new[] { "Código", "Nombre del Departamento", "Número", "Jefe del Departamento", "F. Inicio Jefatura" })
                AgregarCeldaHeader(table, h);

            bool alt = false;
            foreach (var d in departamentos)
            {
                var bg = alt ? ColorAlt : ColorWhite;
                AgregarCelda(table, Nvl(d.CodigoDepartamento), bg, Element.ALIGN_CENTER);
                AgregarCelda(table, Nvl(d.NombreDepartamento), bg, Element.ALIGN_LEFT);
                AgregarCelda(table, d.NumeroDepartamento.ToString(), bg, Element.ALIGN_CENTER);
                AgregarCelda(table, Nvl(d.NombreEmpleadoJefe), bg, Element.ALIGN_LEFT);
                AgregarCelda(table, d.FechaInicioJefatura.HasValue ? d.FechaInicioJefatura.Value.ToString(Fmt) : "—", bg, Element.ALIGN_CENTER);
                alt = !alt;
            }

            doc.Add(table);
            AgregarPie(doc, "Total: " + departamentos.Count + " departamentos  |  Generado el " + DateTime.Today.ToString(Fmt));
            doc.Close();
            return ms.ToArray();
        }

        public static byte[] ExportarCargos(List<Cargo> cargos)
        {
            var doc = new Document(PageSize.A4, 36, 36, 48, 36);
            var ms  = new MemoryStream();
            var writer = PdfWriter.GetInstance(doc, ms);
            AgregarMarcaDeAgua(writer);
            doc.Open();

            AgregarEncabezado(doc, "Reporte de Cargos", cargos.Count + " cargos registrados");

            var table = new PdfPTable(4);
            table.WidthPercentage = 100;
            table.SpacingBefore = 12f;
            table.SetWidths(new float[] { 1.5f, 5f, 4f, 2f });

            foreach (var h in new[] { "Código", "Descripción del Cargo", "Departamento", "Preestablecido" })
                AgregarCeldaHeader(table, h);

            bool alt = false;
            foreach (var c in cargos)
            {
                var bg = alt ? ColorAlt : ColorWhite;
                AgregarCelda(table, Nvl(c.CodigoCargo), bg, Element.ALIGN_CENTER);
                AgregarCelda(table, Nvl(c.DescripcionCargo), bg, Element.ALIGN_LEFT);
                AgregarCelda(table, Nvl(c.NombreDepartamento), bg, Element.ALIGN_LEFT);
                AgregarCelda(table, c.Preestablecido ? "Sí" : "No", bg, Element.ALIGN_CENTER);
                alt = !alt;
            }

            doc.Add(table);
            AgregarPie(doc, "Total: " + cargos.Count + " cargos  |  Generado el " + DateTime.Today.ToString(Fmt));
            doc.Close();
            return ms.ToArray();
        }

        private static void AgregarEncabezado(Document doc, string titulo, string subtitulo)
        {
            var fEmpresa   = new Font(Font.FontFamily.HELVETICA, 20, Font.BOLD, ColorPrimary);
            var fTitulo    = new Font(Font.FontFamily.HELVETICA, 13, Font.BOLD, ColorGold);
            var fSubtitulo = new Font(Font.FontFamily.HELVETICA, 9,  Font.NORMAL, new BaseColor(100, 100, 100));

            var empresa = new Paragraph("MONSTER ENTERPRISE", fEmpresa) { Alignment = Element.ALIGN_CENTER };
            empresa.SpacingAfter = 3f;

            var t = new Paragraph(titulo, fTitulo) { Alignment = Element.ALIGN_CENTER };
            t.SpacingAfter = 2f;

            var sub = new Paragraph(subtitulo + "  ·  " + DateTime.Today.ToString(Fmt), fSubtitulo) { Alignment = Element.ALIGN_CENTER };
            sub.SpacingAfter = 8f;

            doc.Add(empresa);
            doc.Add(t);
            doc.Add(sub);
            doc.Add(new LineSeparator(1.5f, 100, ColorGold, Element.ALIGN_CENTER, -2));
        }

        private static void AgregarCeldaHeader(PdfPTable table, string texto)
        {
            var font = new Font(Font.FontFamily.HELVETICA, 9, Font.BOLD, ColorWhite);
            var cell = new PdfPCell(new Phrase(texto, font))
            {
                BackgroundColor     = ColorPrimary,
                HorizontalAlignment = Element.ALIGN_CENTER,
                VerticalAlignment   = Element.ALIGN_MIDDLE,
                Padding             = 6f,
                BorderColor         = ColorWhite,
                BorderWidth         = 0.5f
            };
            table.AddCell(cell);
        }

        private static void AgregarCelda(PdfPTable table, string texto, BaseColor bg, int alignment)
        {
            var font = new Font(Font.FontFamily.HELVETICA, 8, Font.NORMAL, ColorText);
            var cell = new PdfPCell(new Phrase(texto, font))
            {
                BackgroundColor     = bg,
                HorizontalAlignment = alignment,
                VerticalAlignment   = Element.ALIGN_MIDDLE,
                Padding             = 5f,
                BorderColor         = ColorBorder,
                BorderWidth         = 0.4f
            };
            table.AddCell(cell);
        }

        private static void AgregarPie(Document doc, string texto)
        {
            var font = new Font(Font.FontFamily.HELVETICA, 8, Font.ITALIC, new BaseColor(140, 140, 140));
            var pie  = new Paragraph(texto, font) { Alignment = Element.ALIGN_RIGHT };
            pie.SpacingBefore = 10f;
            doc.Add(pie);
        }

        private static void AgregarMarcaDeAgua(PdfWriter writer)
        {
            writer.PageEvent = new MarcaDeAguaHelper();
        }

        private class MarcaDeAguaHelper : PdfPageEventHelper
        {
            public override void OnEndPage(PdfWriter writer, Document document)
            {
                var cb = writer.DirectContentUnder;
                cb.SaveState();
                var font   = new Font(Font.FontFamily.HELVETICA, 52, Font.BOLD, new BaseColor(7, 58, 64, 18));
                var phrase = new Phrase("MONSTER ENTERPRISE", font);
                ColumnText.ShowTextAligned(cb, Element.ALIGN_CENTER, phrase,
                    document.PageSize.Width / 2,
                    document.PageSize.Height / 2,
                    45);
                cb.RestoreState();
            }
        }

        private static string Nvl(string s)
        {
            return string.IsNullOrWhiteSpace(s) ? "—" : s;
        }
    }
}
