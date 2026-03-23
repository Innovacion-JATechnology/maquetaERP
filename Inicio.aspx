<%@ Page Title="Inicio" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Inicio.aspx.cs" Inherits="Maqueta._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

   



 <!-- ===== Grid de módulos ERP ===== -->
<!-- Inicio: contenedor con sidebar y contenido principal -->
<div class="container">
    <div class="row">

        <!-- Sidebar -->
        <div class="col-auto">
            <aside class="me-4 sidebar">
                <div class="bg-light border rounded p-2 h-100">
                    <div class="d-flex align-items-center mb-2">
                        <strong class="small text-muted">Módulos</strong>
                    </div>

                    <nav class="nav flex-column">                  
                        <a class="nav-link d-flex align-items-center py-2 sidebar-item" href="Modulo.aspx?m=Compras" title="Compras"><i class="bi bi-basket" style="width:22px;text-align:center"></i><span class="ms-2">Compras</span></a>
                        <a class="nav-link d-flex align-items-center py-2 sidebar-item" href="Modulo.aspx?m=Inventario" title="Inventario"><i class="bi bi-box-seam" style="width:22px;text-align:center"></i><span class="ms-2">Inventario</span></a>
                        <a class="nav-link d-flex align-items-center py-2 sidebar-item" href="Modulo.aspx?m=Finanzas" title="Finanzas"><i class="bi bi-cash-stack" style="width:22px;text-align:center"></i><span class="ms-2">Finanzas</span></a>
                        <a class="nav-link d-flex align-items-center py-2 sidebar-item" href="Modulo.aspx?m=Mantenimiento" title="Mantenimiento"><i class="bi bi-tools" style="width:22px;text-align:center"></i><span class="ms-2">Mantenimiento</span></a>
                        <a class="nav-link d-flex align-items-center py-2 sidebar-item" href="Modulo.aspx?m=Produccion" title="Producción"><i class="bi bi-gear-wide-connected" style="width:22px;text-align:center"></i><span class="ms-2">Producci&oacute;n</span></a>
                        <a class="nav-link d-flex align-items-center py-2 sidebar-item" href="Modulo.aspx?m=RRHH" title="RRHH"><i class="bi bi-people" style="width:22px;text-align:center"></i><span class="ms-2">RRHH</span></a>
                        <a class="nav-link d-flex align-items-center py-2 sidebar-item" href="Modulo.aspx?m=Proyectos" title="Proyectos"><i class="bi bi-kanban" style="width:22px;text-align:center"></i><span class="ms-2">Proyectos</span></a>
                        <a class="nav-link d-flex align-items-center py-2 sidebar-item" href="Modulo.aspx?m=Analitica" title="Analítica"><i class="bi bi-graph-up-arrow" style="width:22px;text-align:center"></i><span class="ms-2">Anal&iacute;tica</span></a>
                        <a class="nav-link d-flex align-items-center py-2 sidebar-item" href="Modulo.aspx?m=Admin" title="Administración"><i class="bi bi-sliders" style="width:22px;text-align:center"></i><span class="ms-2">Administraci&oacute;n</span></a>
                    </nav>
                </div>
            </aside>
        </div>

        <!-- Contenido principal -->
        <div class="col">
            <div class="row erp-grid">
                <h3>Inicio</h3>
    <!-- Compras -->
    <div class="col-6   col-md-4 mb-3">
        <div class="erp-tile">
            <a href="Modulo.aspx?m=Compras">
                <div class="erp-tile-content">
                    <i class="bi bi-basket erp-tile-icon"></i>
                    <h3 class="h5">Compras</h3>
                    <p class="small">Compras Foráneas • OC • Proveedores</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Inventario -->
    <div class="col-6  col-md-4 mb-3">
        <div class="erp-tile">
            <a href="Modulo.aspx?m=Inventario">
                <div class="erp-tile-content">
                    <i class="bi bi-box-seam erp-tile-icon"></i>
                    <h3 class="h5">Inventario</h3>
                    <p class="small">Stock • Almacenes • Movimientos</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Finanzas -->
    <div class="col-6   col-md-4 mb-3">
        <div class="erp-tile">
            <a href="Modulo.aspx?m=Finanzas">
                <div class="erp-tile-content">
                    <i class="bi bi-cash-stack erp-tile-icon"></i>
                    <h3 class="h5">Finanzas</h3>
                    <p class="small">Contabilidad • CxP • CxC</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Mantenimiento (reemplaza Ventas) -->
    <div class="col-6   col-md-4 mb-3">
        <div class="erp-tile">
            <a href="Modulo.aspx?m=Mantenimiento">
                <div class="erp-tile-content">
                    <i class="bi bi-tools erp-tile-icon"></i>
                    <h3 class="h5">Mantenimiento</h3>
                    <p class="small">Equipos • Preventivo • Correctivo</p>
                </div>
            </a>
        </div>
    </div>



    <!-- Producción -->
    <div class="col-6   col-md-4 mb-3">
        <div class="erp-tile">
            <a href="Modulo.aspx?m=Produccion">
                <div class="erp-tile-content">
                    <i class="bi bi-gear-wide-connected erp-tile-icon"></i>
                    <h3 class="h5">Producción</h3>
                    <p class="small">LdMateriales • Órdenes • Materiales RP</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Recursos Humanos -->
    <div class="col-6   col-md-4 mb-3">
        <div class="erp-tile">
            <a href="Modulo.aspx?m=RRHH">
                <div class="erp-tile-content">
                    <i class="bi bi-people erp-tile-icon"></i>
                    <h3 class="h5">RRHH</h3>
                    <p class="small">Empleados • Nómina • Asistencias</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Proyectos -->
    <div class="col-6   col-md-4 mb-3">
        <div class="erp-tile">
            <a href="Modulo.aspx?m=Proyectos">
                <div class="erp-tile-content">
                    <i class="bi bi-kanban erp-tile-icon"></i>
                    <h3 class="h5">Proyectos</h3>
                    <p class="small">Tareas • Costos • Facturación</p>
                </div>
            </a>
        </div>
    </div>

  

    <!-- Analítica -->
    <div class="col-6  col-md-4 mb-3">
        <div class="erp-tile">
            <a href="Modulo.aspx?m=Analitica">
                <div class="erp-tile-content">
                    <i class="bi bi-graph-up-arrow erp-tile-icon"></i>
                    <h3 class="h5">Reporteador</h3>
                    <p class="small">KPIs • Reportes • BI</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Administración -->
    <div class="col-6   col-md-4 mb-3">
        <div class="erp-tile">
            <a href="Modulo.aspx?m=Admin">
                <div class="erp-tile-content">
                    <i class="bi bi-sliders erp-tile-icon"></i>
                    <h3 class="h5">Administración</h3>
                    <p class="small">Usuarios • Roles • Configuración</p>
                </div>
            </a>
        </div>
    </div>

            </div>
        </div>
    </div>
</div>
      
    
</asp:Content>
