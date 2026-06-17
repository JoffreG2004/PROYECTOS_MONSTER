using System;
using System.Linq;
using System.Security.Cryptography;
using System.Text;

namespace PRY_MONSTER_DOTNET_GR02.Utils
{
    public static class SeguridadUtil
    {
        public const string RequisitosPassword =
            "La contraseña debe tener mínimo 8 caracteres, una mayúscula, una minúscula, un número y un símbolo.";

        public static string Sha256(string texto)
        {
            using (var sha = SHA256.Create())
            {
                var bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(texto ?? string.Empty));
                var builder = new StringBuilder();
                foreach (var item in bytes)
                {
                    builder.Append(item.ToString("x2"));
                }
                return builder.ToString();
            }
        }

        public static bool EsPasswordFuerte(string password)
        {
            return !string.IsNullOrEmpty(password)
                && password.Length >= 8
                && password.Any(char.IsUpper)
                && password.Any(char.IsLower)
                && password.Any(char.IsDigit)
                && password.Any(item => !char.IsLetterOrDigit(item));
        }
    }
}
