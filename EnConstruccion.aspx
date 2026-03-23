<%@ Page Title="En Construcción" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="EnConstruccion.aspx.cs" Inherits="Maqueta.EnConstruccion" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .placeholder-wrap { text-align:center; padding:40px; }
        .placeholder-icon { font-size:64px; color:#8FFA4F; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="placeholder-wrap">
            <i class="bi bi-tools placeholder-icon"></i>
            <h2>En construcción</h2>
            <p>Esta sección aún no está disponible. Estamos trabajando en ella.</p>
            <a class="btn btn-outline-primary" href="<%: ResolveUrl("~/Inicio.aspx") %>">Regresar</a>
        </div>
    </div>
</asp:Content>