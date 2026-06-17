using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Net.Mime;
using System.Web;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Utils;

namespace PRY_MONSTER_DOTNET_GR02.Services
{
    public class RecuperacionPasswordService
    {
        private const int MinutosVigencia = 30;
        private const int MaxTokensVentana = 5;
        private const int HorasVentana = 5;

        public bool Solicitar(string correoRecuperacion, string baseUrl)
        {
            new SqlServerSchemaService().PrepararRecuperacion();

            if (string.IsNullOrWhiteSpace(correoRecuperacion))
            {
                return true;
            }

            using (var connection = SqlServerConnectionFactory.Create())
            {
                connection.Open();
                var usuario = BuscarUsuarioPorCorreo(connection, correoRecuperacion.Trim());
                if (usuario == null)
                {
                    return true;
                }

                if (ContarTokens(connection, usuario.CodigoUsuario) >= MaxTokensVentana)
                {
                    return false;
                }

                string token = Guid.NewGuid().ToString("N") + Guid.NewGuid().ToString("N");
                using (var command = new SqlCommand(@"
INSERT INTO token_recuperacion_password (CodigoUsuario, Token, FechaExpiracion, Usado, FechaCreacion)
VALUES (@codigoUsuario, @token, @fechaExpiracion, 0, @fechaCreacion)", connection))
                {
                    command.Parameters.AddWithValue("@codigoUsuario", usuario.CodigoUsuario);
                    command.Parameters.AddWithValue("@token", token);
                    command.Parameters.AddWithValue("@fechaExpiracion", DateTime.Now.AddMinutes(MinutosVigencia));
                    command.Parameters.AddWithValue("@fechaCreacion", DateTime.Now);
                    command.ExecuteNonQuery();
                }

                EnviarCorreo(usuario.CorreoRecuperacion, baseUrl.TrimEnd('/') + "/RecuperacionPassword/Restablecer?token=" + token);
                return true;
            }
        }

        public bool TokenValido(string token)
        {
            new SqlServerSchemaService().PrepararRecuperacion();
            using (var connection = SqlServerConnectionFactory.Create())
            {
                connection.Open();
                return BuscarTokenValido(connection, token) != null;
            }
        }

        public bool Restablecer(string token, string password, string confirmacion)
        {
            if (!SeguridadUtil.EsPasswordFuerte(password) || password != confirmacion)
            {
                return false;
            }

            new SqlServerSchemaService().PrepararRecuperacion();
            using (var connection = SqlServerConnectionFactory.Create())
            {
                connection.Open();
                var tokenDb = BuscarTokenValido(connection, token);
                if (tokenDb == null)
                {
                    return false;
                }

                using (var command = new SqlCommand(@"
UPDATE usuario SET Password = @password, FechaModificacion = @fecha WHERE CodigoUsuario = @codigoUsuario;
UPDATE token_recuperacion_password SET Usado = 1 WHERE Id = @id;", connection))
                {
                    command.Parameters.AddWithValue("@password", SeguridadUtil.Sha256(password));
                    command.Parameters.AddWithValue("@fecha", DateTime.Today);
                    command.Parameters.AddWithValue("@codigoUsuario", tokenDb.CodigoUsuario);
                    command.Parameters.AddWithValue("@id", tokenDb.Id);
                    command.ExecuteNonQuery();
                }

                return true;
            }
        }

        private UsuarioRecuperacion BuscarUsuarioPorCorreo(SqlConnection connection, string correo)
        {
            using (var command = new SqlCommand(@"
SELECT TOP 1 CodigoUsuario, CorreoRecuperacion
FROM usuario
WHERE CorreoRecuperacion = @correo AND CodigoEstado = 'A'", connection))
            {
                command.Parameters.AddWithValue("@correo", correo);
                using (var reader = command.ExecuteReader())
                {
                    if (!reader.Read())
                    {
                        return null;
                    }

                    return new UsuarioRecuperacion
                    {
                        CodigoUsuario = reader.GetString(0),
                        CorreoRecuperacion = reader.GetString(1)
                    };
                }
            }
        }

        private int ContarTokens(SqlConnection connection, string codigoUsuario)
        {
            using (var command = new SqlCommand(@"
SELECT COUNT(*)
FROM token_recuperacion_password
WHERE CodigoUsuario = @codigoUsuario AND FechaCreacion >= @desde", connection))
            {
                command.Parameters.AddWithValue("@codigoUsuario", codigoUsuario);
                command.Parameters.AddWithValue("@desde", DateTime.Now.AddHours(-HorasVentana));
                return Convert.ToInt32(command.ExecuteScalar());
            }
        }

        private TokenRecuperacion BuscarTokenValido(SqlConnection connection, string token)
        {
            using (var command = new SqlCommand(@"
SELECT TOP 1 Id, CodigoUsuario
FROM token_recuperacion_password
WHERE Token = @token AND Usado = 0 AND FechaExpiracion > @ahora", connection))
            {
                command.Parameters.AddWithValue("@token", token ?? string.Empty);
                command.Parameters.AddWithValue("@ahora", DateTime.Now);
                using (var reader = command.ExecuteReader())
                {
                    if (!reader.Read())
                    {
                        return null;
                    }

                    return new TokenRecuperacion
                    {
                        Id = reader.GetInt64(0),
                        CodigoUsuario = reader.GetString(1)
                    };
                }
            }
        }

        private void EnviarCorreo(string destino, string enlace)
        {
            string username = ConfigurationManager.AppSettings["MailUsername"];
            string password = ConfigurationManager.AppSettings["MailPassword"];
            if (string.IsNullOrWhiteSpace(username) || string.IsNullOrWhiteSpace(password))
            {
                Console.WriteLine("Enlace de recuperación para " + destino + ": " + enlace);
                return;
            }

            using (var message = new MailMessage())
            {
                message.From = new MailAddress(username, "MONSTER");
                message.To.Add(destino);
                message.Subject = "Recuperación de contraseña - MONSTER";
                message.IsBodyHtml = true;

                string html = ConstruirHtml(enlace);
                var view = AlternateView.CreateAlternateViewFromString(html, null, MediaTypeNames.Text.Html);
                string logoPath = HttpContext.Current.Server.MapPath("~/Content/img/monster-logo.png");
                var logo = new LinkedResource(logoPath, "image/png") { ContentId = "monsterLogo" };
                view.LinkedResources.Add(logo);
                message.AlternateViews.Add(view);

                using (var smtp = new SmtpClient("smtp.gmail.com", 587))
                {
                    smtp.EnableSsl = true;
                    smtp.Credentials = new NetworkCredential(username, password);
                    smtp.Send(message);
                }
            }
        }

        private string ConstruirHtml(string enlace)
        {
            return @"<!DOCTYPE html><html lang='es'><head><meta charset='UTF-8'></head>
<body style='margin:0;padding:0;background:#ece9e3;font-family:Segoe UI,Arial,sans-serif;color:#202526;'>
<table width='100%' cellspacing='0' cellpadding='0' style='background:#ece9e3;padding:34px 12px;'><tr><td align='center'>
<table width='100%' cellspacing='0' cellpadding='0' style='max-width:590px;background:#fff;border:1px solid #dedbd5;border-radius:8px;overflow:hidden;box-shadow:0 18px 42px rgba(32,37,38,.16);'>
<tr><td style='background:#073a40;padding:26px 30px;color:#fff;border-bottom:4px solid #a69076;'><table width='100%'><tr><td style='width:58px;'><span style='display:inline-block;background:rgba(255,255,255,.10);border:1px solid rgba(255,255,255,.24);border-radius:8px;padding:9px;'><img src='cid:monsterLogo' width='36' height='36' alt='MONSTER' style='display:block;border:0;'></span></td><td><div style='font-size:24px;font-weight:900;letter-spacing:2px;'>MONSTER</div><div style='color:#cbb69b;font-size:12px;font-weight:800;letter-spacing:2px;margin-top:7px;text-transform:uppercase;'>Seguridad de cuenta</div></td></tr></table></td></tr>
<tr><td style='padding:34px 32px 30px;'><div style='display:inline-block;background:#e7f0ee;border:1px solid #c9dbd7;border-radius:999px;color:#073a40;font-size:12px;font-weight:800;letter-spacing:1px;padding:7px 12px;text-transform:uppercase;margin-bottom:18px;'>Recuperación de contraseña</div><h1 style='margin:0 0 12px;color:#073a40;font-size:26px;'>Restablece tu acceso</h1><p style='margin:0 0 18px;line-height:1.65;color:#5f5d58;font-size:15px;'>Recibimos una solicitud para cambiar la contraseña de tu cuenta.</p><p style='margin:0 0 26px;line-height:1.65;color:#5f5d58;font-size:15px;'>Este enlace vence en <strong>" + MinutosVigencia + @" minutos</strong>. Si no solicitaste este cambio, puedes ignorar este correo.</p><a href='" + enlace + @"' style='display:inline-block;background:#073a40;color:#fff;text-decoration:none;font-weight:900;padding:14px 22px;border-radius:8px;'>Restablecer contraseña</a><table width='100%' cellspacing='0' cellpadding='0' style='margin-top:28px;background:#f7f6f3;border:1px solid #dedbd5;border-radius:8px;'><tr><td style='padding:14px 16px;color:#5f5d58;font-size:13px;line-height:1.55;'><strong style='color:#073a40;'>Tip de seguridad:</strong> MONSTER nunca te pedirá tu contraseña por correo. Este enlace solo sirve una vez.</td></tr></table><p style='margin:24px 0 0;font-size:12px;line-height:1.6;color:#817e78;'>Si el botón no funciona, copia y pega este enlace:<br><span style='word-break:break-all;color:#073a40;'>" + enlace + @"</span></p></td></tr>
<tr><td style='background:#f2f0eb;border-top:1px solid #dedbd5;padding:16px 30px;color:#7d7a75;font-size:12px;text-align:center;'>ORM_DOTNET_GR02 | MONSTER</td></tr>
</table></td></tr></table></body></html>";
        }

        private class UsuarioRecuperacion
        {
            public string CodigoUsuario { get; set; }
            public string CorreoRecuperacion { get; set; }
        }

        private class TokenRecuperacion
        {
            public long Id { get; set; }
            public string CodigoUsuario { get; set; }
        }
    }
}
