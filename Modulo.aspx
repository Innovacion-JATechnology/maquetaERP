<%@ Page Title="Módulo" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Modulo.aspx.cs" Inherits="Maqueta.Modulo" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="row">
            <!-- Sidebar column -->
            <div class="col-auto">
                <aside id="sideBar" runat="server" class="me-4 sidebar">
                    <div class="bg-light border rounded p-2 h-100">
                        <div class="d-flex align-items-center mb-2">
                            <strong class="small text-muted">Módulos</strong>
                        </div>

                        <asp:Repeater ID="rptSidebar" runat="server">
                            <ItemTemplate>
                                <a href='<%# Eval("Url") %>' class='nav-link d-flex align-items-center py-2 sidebar-item <%# Convert.ToBoolean(Eval("Active")) ? "active" : "" %>' title='<%# Eval("Name") %>' data-bs-toggle="tooltip">
                                    <i class='<%# Eval("Icon") %>' style="width:22px;text-align:center"></i>
                                    <span class='ms-2 sidebar-label'><%# Eval("Name") %></span>
                                </a>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </aside>
            </div>

            <!-- Main column -->
            <div class="col">
                <main>
                    <h3 id="modTitle" runat="server">Modulo</h3>
                    <div id="modBody" runat="server" class="mt-3">
                <!-- Subopciones renderizadas desde code-behind (Repeater) -->
                <div class="row g-3">
                    <asp:Repeater ID="rptSuboptions" runat="server">
                        <ItemTemplate>
                            <div class="col-6 col-md-4">
                                <div class="erp-tile">
                                    <a href='<%# Eval("Url") %>' class="erp-tile-link" target='<%# Eval("Target") %>'>
                                       
                                        <div class="erp-tile-content text-center">
                                            <i class='<%# Eval("Icon") %> erp-tile-icon'></i>
                                            <h5 class="mt-2 mb-0"><%# Eval("Text") %></h5>
                                            <p class="small text-muted"><%# Eval("Description") %></p>
                                        </div>
                                    </a>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
                    </div>
                </main>
            </div>
        </div>
    </div>

    <style>
        /* Sidebar styles (no collapse) */
        .sidebar { width: 220px; }
        .sidebar .nav-link { color: #222; border-radius: 6px; display:flex; align-items:center; gap:8px; padding:8px 10px; text-decoration:none; }
        .sidebar .nav-link i { font-size: 1.1rem; }
        .sidebar .nav-link.active { background: #c3feaa; font-weight:600; }
        /* Suboptions: aplicar mismo estilo que items del sidebar */
        .erp-subtile { display:flex; align-items:center; gap:8px; padding:10px; border-radius:6px; text-decoration:none; color:inherit; border:1px solid transparent; }
        .erp-subtile i { font-size:1.1rem; }
        .erp-subtile:hover, .sidebar .nav-link:hover { background:#f8f9fa; border-color:#e9ecef; }
    </style>

    <script>
        // initialize bootstrap tooltips for sidebar
        document.addEventListener('DOMContentLoaded', function () {
            var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
            tooltipTriggerList.forEach(function (el) { new bootstrap.Tooltip(el); });
        });
    </script>
</asp:Content>