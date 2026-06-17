using System.Web;
using System.Web.Mvc;

namespace PRY_MONSTER_DOTNET_GR02
{
    public class FilterConfig
    {
        public static void RegisterGlobalFilters(GlobalFilterCollection filters)
        {
            filters.Add(new HandleErrorAttribute());
        }
    }
}
