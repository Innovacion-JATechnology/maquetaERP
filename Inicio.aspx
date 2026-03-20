<%@ Page Title="Inicio" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Inicio.aspx.cs" Inherits="Maqueta._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    

    <!-- ===== Encabezado ===== -->
    <section class="row" aria-labelledby="erpTitle">
        <div class="col-12">
            <p class="lead">Elige un módulo para ver sus submódulos.</p>
        </div>
    </section>



 <!-- ===== Grid de módulos ERP ===== -->
<div class="row erp-grid">

    <!-- Compras -->
    <div class="col-6 col-sm-4 col-md-3 mb-3">
        <div class="erp-tile">
            <a href="#" data-bs-toggle="modal" data-bs-target="#modalCompras">
                <div class="erp-tile-content">
                    <i class="bi bi-basket erp-tile-icon"></i>
                    <h3 class="h5">Compras</h3>
                    <p class="small">Compra Foraneas • OC • Proveedores</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Inventario -->
    <div class="col-6 col-sm-4 col-md-3 mb-3">
        <div class="erp-tile">
            <a href="#" data-bs-toggle="modal" data-bs-target="#modalInventario">
                <div class="erp-tile-content">
                    <i class="bi bi-box-seam erp-tile-icon"></i>
                    <h3 class="h5">Inventario</h3>
                    <p class="small">Stock • Almacenes • Movimientos</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Finanzas -->
    <div class="col-6 col-sm-4 col-md-3 mb-3">
        <div class="erp-tile">
            <a href="#" data-bs-toggle="modal" data-bs-target="#modalFinanzas">
                <div class="erp-tile-content">
                    <i class="bi bi-cash-stack erp-tile-icon"></i>
                    <h3 class="h5">Finanzas</h3>
                    <p class="small">Contabilidad • CxP • CxC</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Ventas -->
    <div class="col-6 col-sm-4 col-md-3 mb-3">
        <div class="erp-tile">
            <a href="#" data-bs-toggle="modal" data-bs-target="#modalVentas">
                <div class="erp-tile-content">
                    <i class="bi bi-bag-check erp-tile-icon"></i>
                    <h3 class="h5">Ventas</h3>
                    <p class="small">Cotizaciones • Pedidos • Facturas</p>
                </div>
            </a>
        </div>
    </div>



    <!-- Producción -->
    <div class="col-6 col-sm-4 col-md-3 mb-3">
        <div class="erp-tile">
            <a href="#" data-bs-toggle="modal" data-bs-target="#modalProduccion">
                <div class="erp-tile-content">
                    <i class="bi bi-gear-wide-connected erp-tile-icon"></i>
                    <h3 class="h5">Producción</h3>
                    <p class="small">LdMateriales • Órdenes • Materiales RP</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Recursos Humanos -->
    <div class="col-6 col-sm-4 col-md-3 mb-3">
        <div class="erp-tile">
            <a href="#" data-bs-toggle="modal" data-bs-target="#modalRH">
                <div class="erp-tile-content">
                    <i class="bi bi-people erp-tile-icon"></i>
                    <h3 class="h5">RRHH</h3>
                    <p class="small">Empleados • Nómina • Asistencias</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Proyectos -->
    <div class="col-6 col-sm-4 col-md-3 mb-3">
        <div class="erp-tile">
            <a href="#" data-bs-toggle="modal" data-bs-target="#modalProyectos">
                <div class="erp-tile-content">
                    <i class="bi bi-kanban erp-tile-icon"></i>
                    <h3 class="h5">Proyectos</h3>
                    <p class="small">Tareas • Costos • Facturación</p>
                </div>
            </a>
        </div>
    </div>

  

    <!-- Analítica -->
    <div class="col-6 col-sm-4 col-md-3 mb-3">
        <div class="erp-tile">
            <a href="#" data-bs-toggle="modal" data-bs-target="#modalAnalitica">
                <div class="erp-tile-content">
                    <i class="bi bi-graph-up-arrow erp-tile-icon"></i>
                    <h3 class="h5">Reporteador</h3>
                    <p class="small">KPIs • Reportes • BI</p>
                </div>
            </a>
        </div>
    </div>

    <!-- Administración -->
    <div class="col-6 col-sm-4 col-md-3 mb-3">
        <div class="erp-tile">
            <a href="#" data-bs-toggle="modal" data-bs-target="#modalAdmin">
                <div class="erp-tile-content">
                    <i class="bi bi-sliders erp-tile-icon"></i>
                    <h3 class="h5">Administración</h3>
                    <p class="small">Usuarios • Roles • Configuración</p>
                </div>
            </a>
        </div>
    </div>

</div>
      
    
<!-- ===== MODALES ERP ===== -->

<!-- Finanzas -->
<div id="modalFinanzas" class="modal fade" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">

            <!-- Header -->
            <div class="modal-header border-0">
                <h5 class="modal-title fw-bold" style="color:#221D8A;">
                    💰 Finanzas
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <!-- Body -->
            <div class="modal-body">
                <div class="row g-3">

                    <!-- Item -->
                    <div class="col-6 col-md-4">
                        <a href="#" class="erp-subtile">
                            <i class="bi bi-journal-text"></i>
                            <span>Contabilidad</span>
                        </a>
                    </div>

                    <div class="col-6 col-md-4">
                        <a href="#" class="erp-subtile">
                            <i class="bi bi-credit-card"></i>
                            <span>CxP</span>
                        </a>
                    </div>

                    <div class="col-6 col-md-4">
                        <a href="#" class="erp-subtile">
                            <i class="bi bi-cash"></i>
                            <span>CxC</span>
                        </a>
                    </div>

                    <div class="col-6 col-md-4">
                        <a href="#" class="erp-subtile">
                            <i class="bi bi-bank"></i>
                            <span>Tesorería</span>
                        </a>
                    </div>

                    <div class="col-6 col-md-4">
                        <a href="#" class="erp-subtile">
                            <i class="bi bi-building"></i>
                            <span>Activos</span>
                        </a>
                    </div>

                    <div class="col-6 col-md-4">
                        <a href="#" class="erp-subtile">
                            <i class="bi bi-bar-chart"></i>
                            <span>Presupuestos</span>
                        </a>
                    </div>

                </div>
            </div>

        </div>
    </div>
</div>

    <!-- ===== VENTAS ===== -->
<div id="modalVentas" class="modal fade" tabindex="-1">
<div class="modal-dialog modal-lg"><div class="modal-content">
<div class="modal-header border-0">
<h5 class="modal-title fw-bold" style="color:#221D8A;">📊 Ventas</h5>
<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
</div>
<div class="modal-body"><div class="row g-3">
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-file-earmark-text"></i><span>Cotizaciones</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-cart"></i><span>Pedidos</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-receipt"></i><span>Facturación</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-truck"></i><span>Entregas</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-tags"></i><span>Precios</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-arrow-counterclockwise"></i><span>Devoluciones</span></a></div>
</div></div>
</div></div>
</div>

<!-- ===== COMPRAS ===== -->
<div id="modalCompras" class="modal fade" tabindex="-1">
<div class="modal-dialog modal-lg"><div class="modal-content">
<div class="modal-header border-0">
<h5 class="modal-title fw-bold" style="color:#221D8A;">🛒 Compras</h5>
<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
</div>
<div class="modal-body"><div class="row g-3">

    <div class="col-6 col-md-4">
        <a href="/Compras/ComprasInternacionales" class="erp-subtile">
            <i class="bi bi-list-check"></i>
            <span>Compras Internacionales</span>
        </a>
    </div>

<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-bag"></i><span>Órdenes</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-people"></i><span>Proveedores</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-box-arrow-in-down"></i><span>Recepción</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-arrow-return-left"></i><span>Devoluciones</span></a></div>
</div></div>
</div></div>
</div>

<!-- ===== INVENTARIO ===== -->
<div id="modalInventario" class="modal fade" tabindex="-1">
<div class="modal-dialog modal-lg"><div class="modal-content">
<div class="modal-header border-0">
<h5 class="modal-title fw-bold" style="color:#221D8A;">📦 Inventario</h5>
<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
</div>
<div class="modal-body"><div class="row g-3">
     
<div class="col-6 col-md-4"><a href="/Inventario/Productos" class="erp-subtile"><i class="bi bi-box"></i><span>Catálogo</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-building"></i><span>Almacenes</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-archive"></i><span>Existencias</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-arrow-left-right"></i><span>Movimientos</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-shuffle"></i><span>Traspasos</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-check2-square"></i><span>Conteos</span></a></div>
</div></div>
</div></div>
</div>

<!-- ===== PRODUCCIÓN ===== -->
<div id="modalProduccion" class="modal fade" tabindex="-1">
<div class="modal-dialog modal-lg"><div class="modal-content">
<div class="modal-header border-0">
<h5 class="modal-title fw-bold" style="color:#221D8A;">🏭 Producción</h5>
<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
</div>
<div class="modal-body"><div class="row g-3">
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-diagram-3"></i><span>BOM</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-gear"></i><span>Órdenes</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-signpost"></i><span>Ruteo</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-cpu"></i><span>MRP</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-calendar"></i><span>Programación</span></a></div>
</div></div>
</div></div>
</div>

<!-- ===== RRHH ===== -->
<div id="modalRH" class="modal fade" tabindex="-1">
<div class="modal-dialog modal-lg"><div class="modal-content">
<div class="modal-header border-0">
<h5 class="modal-title fw-bold" style="color:#221D8A;">👥 Recursos Humanos</h5>
<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
</div>
<div class="modal-body"><div class="row g-3">
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-person"></i><span>Empleados</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-clock"></i><span>Asistencias</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-cash-stack"></i><span>Nómina</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-gift"></i><span>Prestaciones</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-bar-chart"></i><span>Evaluaciones</span></a></div>
</div></div>
</div></div>
</div>

<!-- ===== PROYECTOS ===== -->
<div id="modalProyectos" class="modal fade" tabindex="-1">
<div class="modal-dialog modal-lg"><div class="modal-content">
<div class="modal-header border-0">
<h5 class="modal-title fw-bold" style="color:#221D8A;">📁 Proyectos</h5>
<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
</div>
<div class="modal-body"><div class="row g-3">
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-folder"></i><span>Proyectos</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-list-task"></i><span>Tareas</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-clock-history"></i><span>Tiempo</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-currency-dollar"></i><span>Costos</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-receipt"></i><span>Facturación</span></a></div>
</div></div>
</div></div>
</div>

<!-- ===== ANALÍTICA ===== -->
<div id="modalAnalitica" class="modal fade" tabindex="-1">
<div class="modal-dialog modal-lg"><div class="modal-content">
<div class="modal-header border-0">
<h5 class="modal-title fw-bold" style="color:#221D8A;">📈 Analítica</h5>
<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
</div>
<div class="modal-body"><div class="row g-3">
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-speedometer2"></i><span>Dashboards</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-graph-up"></i><span>KPIs</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-file-earmark-bar-graph"></i><span>Reportes</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-download"></i><span>Exportación</span></a></div>
</div></div>
</div></div>
</div>

<!-- ===== ADMIN ===== -->
<div id="modalAdmin"    class="modal fade" tabindex="-1">
<div class="modal-dialog modal-lg"><div class="modal-content">
<div class="modal-header border-0">
<h5 class="modal-title fw-bold" style="color:#221D8A;">⚙️ Administración</h5>
<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
</div>
<div class="modal-body"><div class="row g-3">
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-person-gear"></i><span>Usuarios</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-shield-lock"></i><span>Roles</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-sliders"></i><span>Configuración</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-plug"></i><span>Integraciones</span></a></div>
<div class="col-6 col-md-4"><a href="#" class="erp-subtile"><i class="bi bi-journal-code"></i><span>Logs</span></a></div>
</div></div>
</div></div>
</div>



</asp:Content>