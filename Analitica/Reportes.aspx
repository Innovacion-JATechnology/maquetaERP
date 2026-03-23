<%@ Page Title="Reportes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Reportes.aspx.cs" Inherits="Maqueta.Reportes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .dashboard-cards { display:flex; gap:1rem; margin-bottom:1rem; }
        .dash-card { flex:1; background:#fff; border-radius:8px; padding:16px; box-shadow:0 6px 18px rgba(0,0,0,0.06); text-align:center; }
        .dash-card h4 { margin:0.5rem 0 0; }
        .chart-wrap { background:#fff; padding:16px; border-radius:8px; box-shadow:0 6px 18px rgba(0,0,0,0.06); }
    </style>
    <!-- Chart.js CDN -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <h3>Reportes</h3>

        <div class="dashboard-cards">
            <div class="dash-card">
                <div class="h1 text-primary" style="font-weight:700;"> <asp:Label ID="lblTotalProducts" runat="server" Text="0"></asp:Label> </div>
                <h4>Total de productos</h4>
            </div>
            <div class="dash-card">
                <div class="h1 text-primary" style="font-weight:700;"> <asp:Label ID="lblDistinctProducts" runat="server" Text="0"></asp:Label> </div>
                <h4>Productos distintos</h4>
            </div>
            <div class="dash-card">
                <div class="h1 text-primary" style="font-weight:700;"> <asp:Label ID="lblDistinctTallas" runat="server" Text="0"></asp:Label> </div>
                <h4>Tallas distintas</h4>
            </div>
        </div>

        <div class="chart-wrap">
            <canvas id="chartProducts" width="800" height="300"></canvas>
        </div>
    </div>
</asp:Content>