using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Collections.Generic;
using System.IO;
using System.Linq;

namespace Maqueta
{
    public partial class Modulo : Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string modulo = Request.QueryString["m"] ?? "";
                RenderModulo(modulo);
            }
        }

        private void RenderModulo(string modulo)
        {
            modTitle.InnerText = string.IsNullOrEmpty(modulo) ? "Módulo" : modulo;

            // Sidebar: 9 módulos equivalentes a los tiles en Inicio (use slug for matching)


            var modules = new[]
{
    new { Name = "Inicio", Slug = "inicio", Icon = "bi bi-house",
          Url = ResolveUrl("~/Inicio.aspx") },

    new { Name = "Compras", Slug = "compras", Icon = "bi bi-basket",
          Url = ResolveUrl("~/Modulo.aspx?m=Compras") },

    new { Name = "Inventario", Slug = "inventario", Icon = "bi bi-box-seam",
          Url = ResolveUrl("~/Modulo.aspx?m=Inventario") },

    new { Name = "Finanzas", Slug = "finanzas", Icon = "bi bi-cash-stack",
          Url = ResolveUrl("~/Modulo.aspx?m=Finanzas") },

    new { Name = "Mantenimiento", Slug = "mantenimiento", Icon = "bi bi-tools",
          Url = ResolveUrl("~/Modulo.aspx?m=Mantenimiento") },

    new { Name = "Producción", Slug = "produccion", Icon = "bi bi-gear-wide-connected",
          Url = ResolveUrl("~/Modulo.aspx?m=Produccion") },

    new { Name = "RRHH", Slug = "rrhh", Icon = "bi bi-people",
          Url = ResolveUrl("~/Modulo.aspx?m=RRHH") },

    new { Name = "Proyectos", Slug = "proyectos", Icon = "bi bi-kanban",
          Url = ResolveUrl("~/Modulo.aspx?m=Proyectos") },

    new { Name = "Analítica", Slug = "analitica", Icon = "bi bi-graph-up-arrow",
          Url = ResolveUrl("~/Modulo.aspx?m=Analitica") },

    new { Name = "Administración", Slug = "admin", Icon = "bi bi-sliders",
          Url = ResolveUrl("~/Modulo.aspx?m=Admin") }
};


            var current = (modulo ?? string.Empty).Trim().ToLowerInvariant();
            var sidebarItems = new List<object>();
            foreach (var m in modules)
            {
                bool active = string.Equals(m.Slug, current, StringComparison.OrdinalIgnoreCase) ||
                              (string.IsNullOrEmpty(current) && m.Slug == "inicio");
                sidebarItems.Add(new { Name = m.Name, Icon = m.Icon, Url = m.Url, Active = active });
            }

            rptSidebar.DataSource = sidebarItems;
            rptSidebar.DataBind();

            // determine parent module display name and url for querystring
            var parentModule = modules.FirstOrDefault(x => string.Equals(x.Slug, current, StringComparison.OrdinalIgnoreCase));
            string parentName = parentModule != null ? parentModule.Name : (string.IsNullOrEmpty(current) ? "Inicio" : modulo);
            string parentUrl = parentModule != null ? parentModule.Url : "Inicio.aspx";

            // Subopciones para el módulo actual
            var suboptions = new List<object>();
            void AddOption(string text, string iconClass, string href, string target = "_self", string description = "")
            {
                // validate href: if target page doesn't exist, point to EnConstruccion
                string finalHref = href ?? "#";
                try
                {
                    if (!string.IsNullOrEmpty(finalHref) && finalHref != "#")
                    {
                        // if no extension, try .aspx
                        string check = finalHref;
                        if (!check.Contains(".")) check = finalHref.EndsWith("/") ? finalHref.TrimEnd('/') : finalHref;
                        string phys = Server.MapPath(check);
                        if (!System.IO.File.Exists(phys))
                        {
                            // try adding .aspx
                            string alt = finalHref.EndsWith("/") ? finalHref.TrimEnd('/') + ".aspx" : finalHref + ".aspx";
                            string phys2 = Server.MapPath(alt);
                            if (System.IO.File.Exists(phys2)) finalHref = alt;
                            else finalHref = "/EnConstruccion.aspx";
                        }
                    }
                }
                catch
                {
                    finalHref = "/EnConstruccion.aspx";
                }

                // append parent info so destination page can show where this suboption belongs
                try
                {
                    if (!string.IsNullOrEmpty(finalHref) && finalHref != "#")
                    {
                        var encodedName = HttpUtility.UrlEncode(parentName ?? "");
                        var encodedUrl = HttpUtility.UrlEncode(parentUrl ?? "");
                        var sep = finalHref.Contains("?") ? "&" : "?";
                        finalHref = finalHref + sep + "parentName=" + encodedName + "&parentUrl=" + encodedUrl;
                    }
                }
                catch { /* ignore */ }

                suboptions.Add(new { Text = text, Icon = iconClass, Url = finalHref, Target = target, Description = description });
            }

            switch (current.ToLower())
            {
                case "inventario":
                    AddOption("Catálogo", "bi bi-box", "/Inventario/Productos", "_self", "Gestión de productos y SKU");
                    AddOption("Almacenes", "bi bi-building", "/Inventario/Almacenes", "_self", "Configuración de ubicaciones y almacenes");
                    AddOption("Existencias", "bi bi-archive", "/Inventario/Existencias", "_self", "Niveles de stock y valuaciones");
                    AddOption("Movimientos", "bi bi-arrow-left-right", "/Inventario/Movimientos", "_self", "Movimientos internos y ajustes");
                    AddOption("Traspasos", "bi bi-shuffle", "/Inventario/Traspasos", "_self", "Traslado entre almacenes");
                    AddOption("Conteos", "bi bi-check2-square", "/Inventario/Conteos", "_self", "Conteos cíclicos e inventarios físicos");
                    break;
                case "compras":
                    AddOption("Compras Internacionales", "bi bi-list-check", "/Compras/ComprasInternacionales", "_self", "Negociación y documentación de importaciones");
                    AddOption("Órdenes", "bi bi-bag", "/Compras/Ordenes", "_self", "Creación y control de órdenes de compra");
                    AddOption("Proveedores", "bi bi-people", "/Compras/Proveedores", "_self", "Registro y evaluación de proveedores");
                    AddOption("Recepción", "bi bi-box-arrow-in-down", "/Compras/Recepcion", "_self", "Recepción y verificación de mercancías");
                    AddOption("Devoluciones", "bi bi-arrow-return-left", "/Compras/Devoluciones", "_self", "Gestión de devoluciones a proveedores");
                    break;
                case "finanzas":
                    AddOption("Contabilidad", "bi bi-journal-text", "/Finanzas/Contabilidad", "_self", "Registro de asientos y libros contables");
                    AddOption("CxP", "bi bi-credit-card", "/Finanzas/CxP", "_self", "Gestión de cuentas por pagar y proveedores");
                    AddOption("CxC", "bi bi-cash", "/Finanzas/CxC", "_self", "Gestión de cuentas por cobrar y clientes");
                    AddOption("Tesorería", "bi bi-bank", "/Finanzas/Tesoreria", "_self", "Movimientos bancarios y conciliaciones");
                    AddOption("Activos", "bi bi-building", "/Finanzas/Activos", "_self", "Control de activos fijos y depreciaciones");
                    AddOption("Presupuestos", "bi bi-bar-chart", "/Finanzas/Presupuestos", "_self", "Planificación y control presupuestal");
                    break;
                case "mantenimiento":
                    AddOption("Maquinaria y Equipo", "bi bi-hdd-rack", "/Mantenimiento/Equipos", "_self", "Inventario y gestión de equipos");
                    AddOption("Preventivo", "bi bi-calendar-check", "/Mantenimiento/Preventivo", "_self", "Programación de mantenimiento preventivo");
                    AddOption("Correctivo", "bi bi-tools", "/Mantenimiento/Correctivo", "_self", "Gestión de órdenes correctivas");
                    AddOption("Taller", "bi bi-list-task", "/Mantenimiento/Tareas", "_self", "Asignación y seguimiento de tareas de mantenimiento");
                    AddOption("Historial", "bi bi-clock-history", "/Mantenimiento/Historial", "_self", "Registro de intervenciones y servicios");
                    AddOption("Reportes", "bi bi-bar-chart", "/Analitica/Reportes", "_self", "Informes de cumplimiento y costos");
                    break;
                case "produccion":
                    AddOption("BOM", "bi bi-diagram-3", "/EnConstruccion.aspx", "_self", "Manejo de lista de materiales");
                    AddOption("Órdenes", "bi bi-gear", "/EnConstruccion.aspx", "_self", "Planificación y ejecución de órdenes de producción");
                    AddOption("Ruteo", "bi bi-signpost", "/EnConstruccion.aspx", "_self", "Definición de rutas y centros de trabajo");
                    AddOption("MRP", "bi bi-cpu", "/EnConstruccion.aspx", "_self", "Planificación de necesidades de materiales");
                    AddOption("Programación", "bi bi-calendar", "/EnConstruccion.aspx", "_self", "Calendario y asignación de capacidad");
                    break;
                case "rrhh":
                case "rh":
                    AddOption("Empleados", "bi bi-person", "/RRHH/Empleados", "_self", "Gestión de datos y contratos");
                    AddOption("Asistencias", "bi bi-clock", "/RRHH/Asistencias", "_self", "Registro de entradas y salidas");
                    AddOption("Nómina", "bi bi-cash-stack", "/RRHH/Nomina", "_self", "Cálculo y pagos de salarios");
                    AddOption("Prestaciones", "bi bi-gift", "/RRHH/Prestaciones", "_self", "Beneficios y prestaciones laborales");
                    AddOption("Evaluaciones", "bi bi-bar-chart", "/RRHH/Evaluaciones", "_self", "Evaluación de desempeño y KPIs");
                    break;
                case "proyectos":
                    AddOption("Proyectos", "bi bi-folder", "/EnConstruccion.aspx", "_self", "Gestión de portafolio y fases");
                    AddOption("Tareas", "bi bi-list-task", "/EnConstruccion.aspx", "_self", "Asignación y seguimiento de tareas");
                    AddOption("Tiempo", "bi bi-clock-history", "/EnConstruccion.aspx", "_self", "Registro de tiempos y productividad");
                    AddOption("Costos", "bi bi-currency-dollar", "/EnConstruccion.aspx", "_self", "Control de costos por proyecto");
                    AddOption("Facturación", "bi bi-receipt", "/EnConstruccion.aspx", "_self", "Facturación vinculada a proyectos");
                    break;
                case "analitica":
                    AddOption("Dashboards", "bi bi-speedometer2", "/Analitica/Reportes", "_self", "Visualización interactiva de métricas");
                    AddOption("KPIs", "bi bi-graph-up", "/Analitica/Reportes", "_self", "Indicadores clave de rendimiento");
                    AddOption("Reportes", "bi bi-file-earmark-bar-graph", "/Analitica/Reportes", "_self", "Generación y programación de reportes");
                    AddOption("Exportación", "bi bi-download", "/EnConstruccion.aspx", "_self", "Exportación de datos a formatos comunes");
                    break;
                case "admin":
                case "administracion":
                    AddOption("Usuarios", "bi bi-person-gear", "/Admin/Usuarios", "_self", "Gestión de cuentas y permisos");
                    AddOption("Roles", "bi bi-shield-lock", "/Admin/Roles", "_self", "Definición de roles y perfiles");
                    AddOption("Configuración", "bi bi-sliders", "/Admin/Configuracion", "_self", "Parámetros y preferencias del sistema");
                    AddOption("Integraciones", "bi bi-plug", "/Admin/Integraciones", "_self", "Conexiones con servicios externos");
                    AddOption("Logs", "bi bi-journal-code", "/Admin/Logs", "_self", "Registro de auditoría y eventos");
                    break;
                default:
                    AddOption("No hay subopciones", "bi bi-x-circle", "#", "_self", "");
                    break;
            }

            rptSuboptions.DataSource = suboptions;
            rptSuboptions.DataBind();
        }
    }
}
