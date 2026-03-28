<%@ Page Title="Theater Movies & Showtimes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterMovieForm.aspx.cs" Inherits="CinemaBookingSystem.TheaterMovieForm" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-header">
        <div>
            <h1>Theater Movies &amp; Showtimes</h1>
            <div class="breadcrumb">Reports &rsaquo; Theater Schedule</div>
        </div>
    </div>

    <!-- ======= FILTER BAR ======= -->
    <div class="filter-bar">
        <label>Select Theater:</label>
        <asp:DropDownList ID="ddlTheater" runat="server" CssClass="form-control"
            AutoPostBack="true" OnSelectedIndexChanged="ddlTheater_SelectedIndexChanged"
            AppendDataBoundItems="true">
            <asp:ListItem Value="">-- Select a Theater --</asp:ListItem>
        </asp:DropDownList>
        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary"
            OnClick="btnSearch_Click" />
        <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary"
            OnClick="btnClear_Click" CausesValidation="false" />
    </div>

    <!-- ======= THEATER INFO ======= -->
    <asp:Panel ID="pnlTheaterInfo" runat="server" Visible="false">
        <div class="info-panel">
            <div class="info-panel-title"><i class="fa fa-building"></i> Theater Information</div>
            <div class="info-grid">
                <div class="info-item">
                    <label>Name</label>
                    <span><asp:Label ID="lblTName" runat="server" /></span>
                </div>
                <div class="info-item">
                    <label>Location</label>
                    <span><asp:Label ID="lblTLocation" runat="server" /></span>
                </div>
                <div class="info-item">
                    <label>Email</label>
                    <span><asp:Label ID="lblTEmail" runat="server" /></span>
                </div>
                <div class="info-item">
                    <label>Total Halls</label>
                    <span><asp:Label ID="lblTHalls" runat="server" /></span>
                </div>
                <div class="info-item">
                    <label>Upcoming Shows</label>
                    <span><asp:Label ID="lblTShows" runat="server" /></span>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- ======= RESULTS ======= -->
    <asp:Panel ID="pnlResults" runat="server" Visible="false">
        <div class="card">
            <div class="card-title">
                Movies &amp; Showtimes Schedule
                <span style="font-size:12px;font-weight:500;color:#6c757d;">
                    <asp:Label ID="lblScheduleCount" runat="server" />
                </span>
            </div>
            <div class="grid-wrapper">
                <asp:GridView ID="gvSchedule" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="grid-table"
                    GridLines="None"
                    ShowHeaderWhenEmpty="True"
                    EmptyDataText="No showtimes scheduled for this theater.">
                    <Columns>
                        <asp:BoundField DataField="MOVIETITLE"  HeaderText="Movie"       />
                        <asp:BoundField DataField="GENRE"       HeaderText="Genre"       ItemStyle-Width="110" />
                        <asp:TemplateField HeaderText="Rating" ItemStyle-Width="80">
                            <ItemTemplate>
                                <span class="badge badge-info"><%# Eval("RATING") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="HALLNAME"    HeaderText="Hall"        ItemStyle-Width="120" />
                        <asp:BoundField DataField="HALLTYPE"    HeaderText="Hall Type"   ItemStyle-Width="90" />
                        <asp:BoundField DataField="HALLCAPACITY" HeaderText="Capacity"  ItemStyle-Width="90" />
                        <asp:BoundField DataField="SHOWDATE"    HeaderText="Date"        DataFormatString="{0:dd MMM yyyy}" ItemStyle-Width="115" />
                        <asp:BoundField DataField="SHOWTIME"    HeaderText="Time"        ItemStyle-Width="70" />
                        <asp:TemplateField HeaderText="Format" ItemStyle-Width="80">
                            <ItemTemplate>
                                <span class="badge badge-primary"><%# Eval("SHOWTYPE") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="LANGUAGE"    HeaderText="Language"   ItemStyle-Width="90" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </asp:Panel>

    <!-- Empty state -->
    <asp:Panel ID="pnlEmpty" runat="server" Visible="true">
        <div class="card" style="text-align:center;padding:40px;color:#6c757d;">
            <i class="fa fa-list-film" style="font-size:40px;opacity:0.2;margin-bottom:14px;display:block;"></i>
            <p style="font-size:15px;font-weight:600;">Select a theater above to view its schedule</p>
            <p style="font-size:13px;margin-top:4px;">Displays all movies and upcoming showtimes for the selected venue</p>
        </div>
    </asp:Panel>

</asp:Content>
