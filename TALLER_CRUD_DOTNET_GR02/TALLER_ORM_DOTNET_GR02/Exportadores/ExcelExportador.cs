using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using OfficeOpenXml;
using OfficeOpenXml.Style;
using PRY_MONSTER_DOTNET_GR02.Models;

namespace PRY_MONSTER_DOTNET_GR02.Exportadores
{
    public static class ExcelExportador
    {
        private static readonly Color ColorPrimary = Color.FromArgb(7, 58, 64);
        private static readonly Color ColorGold    = Color.FromArgb(166, 144, 118);
        private static readonly Color ColorAlt     = Color.FromArgb(238, 245, 243);
        private static readonly Color ColorBorder  = Color.FromArgb(210, 220, 218);
        private static readonly Color ColorWhite   = Color.White;

        private const string Fmt = "dd/MM/yyyy";

        public static byte[] ExportarEmpleados(List<Empleado> empleados)
        {
            using (var pkg = new ExcelPackage())
            {
                var ws = pkg.Workbook.Worksheets.Add("Empleados");
                ws.DefaultRowHeight = 18;

                ws.Cells[1, 1, 1, 11].Merge = true;
                var t = ws.Cells[1, 1];
                t.Value = "MONSTER ENTERPRISE — Reporte de Empleados";
                EstiloTitulo(t, ColorPrimary);
                ws.Row(1).Height = 28;

                ws.Cells[2, 1, 2, 11].Merge = true;
                var f = ws.Cells[2, 1];
                f.Value = "Generado el: " + DateTime.Today.ToString(Fmt) + "   |   Total: " + empleados.Count + " empleados";
                EstiloSubtitulo(f, ColorGold);
                ws.Row(2).Height = 18;

                ws.Row(3).Height = 6;

                string[] headers = { "Código", "Apellidos", "Primer Nombre", "Segundo Nombre",
                                     "Cédula", "Email", "Teléfono", "Departamento", "Cargo",
                                     "F. Nacimiento", "Dirección" };
                for (int c = 0; c < headers.Length; c++)
                {
                    var cell = ws.Cells[4, c + 1];
                    cell.Value = headers[c];
                    EstiloHeader(cell, ColorPrimary);
                }
                ws.Row(4).Height = 20;

                for (int i = 0; i < empleados.Count; i++)
                {
                    var e = empleados[i];
                    int row = i + 5;
                    var bg = (i % 2 == 0) ? ColorAlt : ColorWhite;
                    ws.Row(row).Height = 16;

                    SetCelda(ws.Cells[row, 1],  e.CodigoEmpleado, bg);
                    SetCelda(ws.Cells[row, 2],  e.Apellidos, bg);
                    SetCelda(ws.Cells[row, 3],  e.PrimerNombre, bg);
                    SetCelda(ws.Cells[row, 4],  e.SegundoNombre, bg);
                    SetCelda(ws.Cells[row, 5],  e.CedulaEmpleado, bg);
                    SetCelda(ws.Cells[row, 6],  e.Email, bg);
                    SetCelda(ws.Cells[row, 7],  e.Telefono, bg);
                    SetCelda(ws.Cells[row, 8],  e.NombreDepartamento, bg);
                    SetCelda(ws.Cells[row, 9],  e.DescripcionCargo, bg);
                    SetCelda(ws.Cells[row, 10], e.FechaNacimiento.HasValue ? e.FechaNacimiento.Value.ToString(Fmt) : "", bg);
                    SetCelda(ws.Cells[row, 11], e.Direccion, bg);
                }

                for (int c = 1; c <= 11; c++) ws.Column(c).AutoFit();
                return pkg.GetAsByteArray();
            }
        }

        public static byte[] ExportarDepartamentos(List<Departamento> departamentos)
        {
            using (var pkg = new ExcelPackage())
            {
                var ws = pkg.Workbook.Worksheets.Add("Departamentos");
                ws.DefaultRowHeight = 18;

                ws.Cells[1, 1, 1, 5].Merge = true;
                var t = ws.Cells[1, 1];
                t.Value = "MONSTER ENTERPRISE — Reporte de Departamentos";
                EstiloTitulo(t, ColorPrimary);
                ws.Row(1).Height = 28;

                ws.Cells[2, 1, 2, 5].Merge = true;
                var f = ws.Cells[2, 1];
                f.Value = "Generado el: " + DateTime.Today.ToString(Fmt) + "   |   Total: " + departamentos.Count + " departamentos";
                EstiloSubtitulo(f, ColorGold);

                ws.Row(3).Height = 6;

                string[] headers = { "Código", "Nombre del Departamento", "Número", "Jefe del Departamento", "F. Inicio Jefatura" };
                for (int c = 0; c < headers.Length; c++)
                {
                    var cell = ws.Cells[4, c + 1];
                    cell.Value = headers[c];
                    EstiloHeader(cell, ColorPrimary);
                }
                ws.Row(4).Height = 20;

                for (int i = 0; i < departamentos.Count; i++)
                {
                    var d = departamentos[i];
                    int row = i + 5;
                    var bg = (i % 2 == 0) ? ColorAlt : ColorWhite;
                    ws.Row(row).Height = 16;

                    SetCelda(ws.Cells[row, 1], d.CodigoDepartamento, bg);
                    SetCelda(ws.Cells[row, 2], d.NombreDepartamento, bg);
                    SetCelda(ws.Cells[row, 3], d.NumeroDepartamento.ToString(), bg);
                    SetCelda(ws.Cells[row, 4], d.NombreEmpleadoJefe, bg);
                    SetCelda(ws.Cells[row, 5], d.FechaInicioJefatura.HasValue ? d.FechaInicioJefatura.Value.ToString(Fmt) : "", bg);
                }

                for (int c = 1; c <= 5; c++) ws.Column(c).AutoFit();
                return pkg.GetAsByteArray();
            }
        }

        public static byte[] ExportarCargos(List<Cargo> cargos)
        {
            using (var pkg = new ExcelPackage())
            {
                var ws = pkg.Workbook.Worksheets.Add("Cargos");
                ws.DefaultRowHeight = 18;

                ws.Cells[1, 1, 1, 4].Merge = true;
                var t = ws.Cells[1, 1];
                t.Value = "MONSTER ENTERPRISE — Reporte de Cargos";
                EstiloTitulo(t, ColorPrimary);
                ws.Row(1).Height = 28;

                ws.Cells[2, 1, 2, 4].Merge = true;
                var f = ws.Cells[2, 1];
                f.Value = "Generado el: " + DateTime.Today.ToString(Fmt) + "   |   Total: " + cargos.Count + " cargos";
                EstiloSubtitulo(f, ColorGold);

                ws.Row(3).Height = 6;

                string[] headers = { "Código", "Descripción del Cargo", "Departamento", "Preestablecido" };
                for (int c = 0; c < headers.Length; c++)
                {
                    var cell = ws.Cells[4, c + 1];
                    cell.Value = headers[c];
                    EstiloHeader(cell, ColorPrimary);
                }
                ws.Row(4).Height = 20;

                for (int i = 0; i < cargos.Count; i++)
                {
                    var c = cargos[i];
                    int row = i + 5;
                    var bg = (i % 2 == 0) ? ColorAlt : ColorWhite;
                    ws.Row(row).Height = 16;

                    SetCelda(ws.Cells[row, 1], c.CodigoCargo, bg);
                    SetCelda(ws.Cells[row, 2], c.DescripcionCargo, bg);
                    SetCelda(ws.Cells[row, 3], c.NombreDepartamento, bg);
                    SetCelda(ws.Cells[row, 4], c.Preestablecido ? "Sí" : "No", bg);
                }

                for (int c = 1; c <= 4; c++) ws.Column(c).AutoFit();
                return pkg.GetAsByteArray();
            }
        }

        private static void EstiloTitulo(ExcelRange cell, Color bg)
        {
            cell.Style.Fill.PatternType = ExcelFillStyle.Solid;
            cell.Style.Fill.BackgroundColor.SetColor(bg);
            cell.Style.Font.Bold = true;
            cell.Style.Font.Size = 14;
            cell.Style.Font.Color.SetColor(ColorWhite);
            cell.Style.HorizontalAlignment = ExcelHorizontalAlignment.Center;
            cell.Style.VerticalAlignment   = ExcelVerticalAlignment.Center;
        }

        private static void EstiloSubtitulo(ExcelRange cell, Color bg)
        {
            cell.Style.Fill.PatternType = ExcelFillStyle.Solid;
            cell.Style.Fill.BackgroundColor.SetColor(bg);
            cell.Style.Font.Italic = true;
            cell.Style.Font.Size = 10;
            cell.Style.Font.Color.SetColor(ColorWhite);
            cell.Style.HorizontalAlignment = ExcelHorizontalAlignment.Left;
            cell.Style.VerticalAlignment   = ExcelVerticalAlignment.Center;
        }

        private static void EstiloHeader(ExcelRange cell, Color bg)
        {
            cell.Style.Fill.PatternType = ExcelFillStyle.Solid;
            cell.Style.Fill.BackgroundColor.SetColor(bg);
            cell.Style.Font.Bold = true;
            cell.Style.Font.Size = 10;
            cell.Style.Font.Color.SetColor(ColorWhite);
            cell.Style.HorizontalAlignment = ExcelHorizontalAlignment.Center;
            cell.Style.VerticalAlignment   = ExcelVerticalAlignment.Center;
            cell.Style.Border.BorderAround(ExcelBorderStyle.Thin, ColorWhite);
        }

        private static void SetCelda(ExcelRange cell, string value, Color bg)
        {
            cell.Value = value ?? "";
            cell.Style.Fill.PatternType = ExcelFillStyle.Solid;
            cell.Style.Fill.BackgroundColor.SetColor(bg);
            cell.Style.Font.Size = 10;
            cell.Style.VerticalAlignment = ExcelVerticalAlignment.Center;
            cell.Style.Border.BorderAround(ExcelBorderStyle.Thin, ColorBorder);
        }
    }
}
