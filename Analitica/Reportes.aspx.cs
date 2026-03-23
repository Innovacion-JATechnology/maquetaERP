using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;

namespace Maqueta
{
    public partial class Reportes : Page
    {
        private readonly string _strcon = ConfigurationManager.ConnectionStrings["ServerCon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProductMetrics();
            }
        }

        private void LoadProductMetrics()
        {
            var dt = new DataTable();
            using (var con = new SqlConnection(_strcon))
            using (var cmd = new SqlCommand("SELECT Id, Producto, Talla FROM hd.Catalogo", con))
            using (var da = new SqlDataAdapter(cmd))
            {
                da.Fill(dt);
            }

            int total = dt.Rows.Count;
            int distinctProducts = dt.AsEnumerable()
                .Select(r => (r.Field<string>("Producto") ?? string.Empty).Trim())
                .Where(s => !string.IsNullOrEmpty(s))
                .Distinct(StringComparer.OrdinalIgnoreCase)
                .Count();

            int distinctTallas = dt.AsEnumerable()
                .Select(r => (r.Field<string>("Talla") ?? string.Empty).Trim())
                .Where(s => !string.IsNullOrEmpty(s))
                .Distinct(StringComparer.OrdinalIgnoreCase)
                .Count();

            lblTotalProducts.Text = total.ToString();
            lblDistinctProducts.Text = distinctProducts.ToString();
            lblDistinctTallas.Text = distinctTallas.ToString();

            var groups = dt.AsEnumerable()
                .GroupBy(r => (r.Field<string>("Producto") ?? string.Empty).Trim())
                .Select(g => new { Name = string.IsNullOrEmpty(g.Key) ? "(sin nombre)" : g.Key, Count = g.Count() })
                .OrderByDescending(x => x.Count)
                .Take(10)
                .ToList();

            var labels = string.Join(",", groups.Select(x => "\"" + x.Name.Replace("\"", "\\\"") + "\""));
            var values = string.Join(",", groups.Select(x => x.Count.ToString()));

            var js = "(function(){" +
                     "var productLabels = [" + labels + "];" +
                     "var productValues = [" + values + "];" +
                     "var ctx = document.getElementById('chartProducts').getContext('2d');" +
                     "new Chart(ctx, { type: 'bar', data: { labels: productLabels, datasets: [{ label: 'Cantidad', data: productValues, backgroundColor: 'rgba(34,29,138,0.7)' }] }, options: { responsive: true, scales: { y: { beginAtZero: true } } } });" +
                     "})();";

            ScriptManager.RegisterStartupScript(this, GetType(), "chartProducts", js, true);
        }
    }
}
