<%@ Page Title="Movie Theater Occupancy" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MovieOccupancyForm.aspx.cs" Inherits="CinemaBookingSystem.MovieOccupancyForm" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
<style>
    .rank-badge {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        width: 28px; height: 28px;
        font-size: 13px;
        font-weight: 800;
        color: #fff;
    }
    .rank-1 { background: #f6c23e; color: #212529; }
    .rank-2 { background: #858796; }
    .rank-3 { background: #e74a3b; }
</style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-header">
        <div>
            <h1>Movie Theater Occupancy Performer</h1>
            <div class="breadcrumb">Reports &rsaquo; Top 3 Theaters by Seat Occupancy (PAID tickets only)</div>
        </div>
    </div>

    <!-- ======= FILTER BAR ======= -->
    <div class="filter-bar">
        <label>Select Movie:</label>
        <asp:DropDownList ID="ddlMovie" runat="server" CssClass="form-control"
            AutoPostBack="true" OnSelectedIndexChanged="ddlMovie_SelectedIndexChanged"
            AppendDataBoundItems="true">
            <asp:ListItem Value="">-- Select a Movie --</asp:ListItem>
        </asp:DropDownList>
        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary"
            OnClick="btnSearch_Click" />
        <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary"
            OnClick="btnClear_Click" CausesValidation="false" />
    </div>

    <!-- ======= MOVIE INFO PANEL ======= -->
    <asp:Panel ID="pnlMovieInfo" runat="server" Visible="false">
        <div class="info-panel" style="border-left-color:#28a745;">
            <div class="info-panel-title" style="color:#28a745;"><i class="fa fa-clapperboard"></i> Movie Details</div>
            <div class="info-grid">
                <div class="info-item">
                    <label>Title</label>
                    <span><asp:Label ID="lblMTitle" runat="server" /></span>
                </div>
                <div class="info-item">
                    <label>Genre</label>
                    <span><asp:Label ID="lblMGenre" runat="server" /></span>
                </div>
                <div class="info-item">
                    <label>Release Date</label>
                    <span><asp:Label ID="lblMRelease" runat="server" /></span>
                </div>
                <div class="info-item">
                    <label>Rating</label>
                    <span><asp:Label ID="lblMRating" runat="server" /></span>
                </div>
                <div class="info-item">
                    <label>Formula</label>
                    <span style="font-size:11px;">(PAID tickets / Hall capacity) &times; 100</span>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- ======= TOP 3 OCCUPANCY CARDS ======= -->
    <asp:Panel ID="pnlCards" runat="server" Visible="false">
        <asp:Repeater ID="rptTopTheaters" runat="server">
            <HeaderTemplate>
                <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:20px;margin-bottom:22px;">
            </HeaderTemplate>
            <ItemTemplate>
                <div class="card" style="padding:24px;position:relative;overflow:hidden;">
                    <div style="position:absolute;top:0;left:0;right:0;height:4px;background:<%# GetRankColor(Container.ItemIndex) %>;"></div>
                    <div style="display:flex;align-items:center;gap:12px;margin-bottom:16px;">
                        <span class="rank-badge rank-<%# Container.ItemIndex+1 %>"><%# Container.ItemIndex+1 %></span>
                        <div>
                            <div style="font-weight:700;font-size:15px;color:#1e2240;"><%# Eval("THEATERNAME") %></div>
                            <div style="font-size:12px;color:#6c757d;"><%# Eval("THEATERLOCATION") %></div>
                        </div>
                    </div>

                    <div style="margin-bottom:12px;">
                        <div style="font-size:11px;color:#6c757d;font-weight:700;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:4px;">Hall</div>
                        <div style="font-weight:600;"><%# Eval("HALLNAME") %> &nbsp;<span class="badge badge-secondary"><%# Eval("HALLTYPE") %></span></div>
                    </div>

                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;margin-bottom:16px;">
                        <div>
                            <div style="font-size:11px;color:#6c757d;font-weight:700;text-transform:uppercase;letter-spacing:0.5px;">Capacity</div>
                            <div style="font-size:20px;font-weight:800;color:#1e2240;"><%# Eval("HALLCAPACITY") %></div>
                        </div>
                        <div>
                            <div style="font-size:11px;color:#6c757d;font-weight:700;text-transform:uppercase;letter-spacing:0.5px;">Paid Tickets</div>
                            <div style="font-size:20px;font-weight:800;color:#28a745;"><%# Eval("PAIDTICKETS") %></div>
                        </div>
                    </div>

                    <!-- Occupancy percentage & bar -->
                    <div style="margin-bottom:8px;display:flex;justify-content:space-between;align-items:center;">
                        <span style="font-size:12px;font-weight:700;color:#6c757d;text-transform:uppercase;letter-spacing:0.5px;">Occupancy</span>
                        <span style="font-size:22px;font-weight:900;color:<%# GetOccupancyColor(Eval("OCCUPANCYPERCENTAGE")) %>;">
                            <%# Eval("OCCUPANCYPERCENTAGE", "{0:N1}") %>%
                        </span>
                    </div>
                    <div class="occupancy-bar-wrap">
                        <div class="occupancy-bar-fill <%# GetOccupancyClass(Eval("OCCUPANCYPERCENTAGE")) %>"
                             style="width:<%# GetBarWidth(Eval("OCCUPANCYPERCENTAGE")) %>%;"></div>
                    </div>
                </div>
            </ItemTemplate>
            <FooterTemplate>
                </div>
            </FooterTemplate>
        </asp:Repeater>
    </asp:Panel>

    <!-- ======= FULL RESULTS TABLE ======= -->
    <asp:Panel ID="pnlTable" runat="server" Visible="false">
        <div class="card">
            <div class="card-title">
                All Theaters — Occupancy Detail
                <span style="font-size:12px;font-weight:500;color:#6c757d;">
                    <asp:Label ID="lblTableCount" runat="server" />
                </span>
            </div>
            <div class="grid-wrapper">
                <asp:GridView ID="gvOccupancy" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="grid-table"
                    GridLines="None"
                    ShowHeaderWhenEmpty="True"
                    EmptyDataText="No data available for this movie.">
                    <Columns>
                        <asp:TemplateField HeaderText="Rank" ItemStyle-Width="60">
                            <ItemTemplate>
                                <span class="rank-badge rank-<%# Container.DataItemIndex < 3 ? (Container.DataItemIndex+1).ToString() : "" %>"
                                      style="<%# Container.DataItemIndex >= 3 ? "background:#dee2e6;color:#495057;" : "" %>">
                                    <%# Container.DataItemIndex + 1 %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="THEATERNAME"         HeaderText="Theater"        />
                        <asp:BoundField DataField="THEATERLOCATION"     HeaderText="Location"       />
                        <asp:BoundField DataField="HALLNAME"            HeaderText="Hall"           ItemStyle-Width="110" />
                        <asp:BoundField DataField="HALLCAPACITY"        HeaderText="Capacity"       ItemStyle-Width="90" />
                        <asp:BoundField DataField="PAIDTICKETS"         HeaderText="Paid Tickets"   ItemStyle-Width="100" />
                        <asp:TemplateField HeaderText="Occupancy %" ItemStyle-Width="160">
                            <ItemTemplate>
                                <div>
                                    <span style="font-weight:700;color:<%# GetOccupancyColor(Eval("OCCUPANCYPERCENTAGE")) %>;">
                                        <%# Eval("OCCUPANCYPERCENTAGE","{0:N1}") %>%
                                    </span>
                                    <div class="occupancy-bar-wrap" style="margin-top:4px;width:120px;">
                                        <div class="occupancy-bar-fill <%# GetOccupancyClass(Eval("OCCUPANCYPERCENTAGE")) %>"
                                             style="width:<%# GetBarWidth(Eval("OCCUPANCYPERCENTAGE")) %>%;"></div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </asp:Panel>

    <!-- Empty state -->
    <asp:Panel ID="pnlEmpty" runat="server" Visible="true">
        <div class="card" style="text-align:center;padding:40px;color:#6c757d;">
            <i class="fa fa-chart-bar" style="font-size:40px;opacity:0.2;margin-bottom:14px;display:block;"></i>
            <p style="font-size:15px;font-weight:600;">Select a movie above to view theater occupancy</p>
            <p style="font-size:13px;margin-top:4px;">Shows the top 3 theaters ranked by paid seat occupancy percentage</p>
        </div>
    </asp:Panel>

</asp:Content>
