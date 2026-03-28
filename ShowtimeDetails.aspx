<%@ Page Title="Showtime Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ShowtimeDetails.aspx.cs" Inherits="CinemaBookingSystem.ShowtimeDetails" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-header">
        <div>
            <h1>Showtime Details</h1>
            <div class="breadcrumb">Management &rsaquo; Showtimes</div>
        </div>
        <asp:Button ID="btnShowForm" runat="server" Text="&#43; Add New Showtime"
            CssClass="btn btn-primary" OnClick="btnShowForm_Click" />
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false">
        <asp:Label ID="lblMessage" runat="server" CssClass="alert" />
    </asp:Panel>

    <!-- ======= FORM ======= -->
    <asp:Panel ID="pnlForm" runat="server" Visible="false" CssClass="form-section">
        <div class="form-section-title">
            <asp:Label ID="lblFormTitle" runat="server" Text="Add New Showtime" />
        </div>
        <asp:HiddenField ID="hfShowID" runat="server" Value="0" />

        <div class="form-row">
            <div class="form-group">
                <label>Movie *</label>
                <asp:DropDownList ID="ddlMovie" runat="server" CssClass="form-control" AppendDataBoundItems="true">
                    <asp:ListItem Value="">-- Select Movie --</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlMovie" InitialValue=""
                    ErrorMessage="Movie is required." CssClass="field-validator" ValidationGroup="ShowForm" Display="Dynamic" />
            </div>
            <div class="form-group">
                <label>Hall *</label>
                <asp:DropDownList ID="ddlHall" runat="server" CssClass="form-control" AppendDataBoundItems="true">
                    <asp:ListItem Value="">-- Select Hall --</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlHall" InitialValue=""
                    ErrorMessage="Hall is required." CssClass="field-validator" ValidationGroup="ShowForm" Display="Dynamic" />
            </div>
            <div class="form-group">
                <label>Show Date *</label>
                <asp:TextBox ID="txtShowDate" runat="server" CssClass="form-control" TextMode="Date" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtShowDate"
                    ErrorMessage="Date is required." CssClass="field-validator" ValidationGroup="ShowForm" Display="Dynamic" />
            </div>
        </div>
        <div class="form-row">
            <div class="form-group">
                <label>Show Time *</label>
                <asp:TextBox ID="txtShowTime" runat="server" CssClass="form-control" MaxLength="10" placeholder="e.g. 14:30" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtShowTime"
                    ErrorMessage="Time is required." CssClass="field-validator" ValidationGroup="ShowForm" Display="Dynamic" />
            </div>
            <div class="form-group">
                <label>Show Type</label>
                <asp:DropDownList ID="ddlShowType" runat="server" CssClass="form-control">
                    <asp:ListItem Value="">-- Select Type --</asp:ListItem>
                    <asp:ListItem>2D</asp:ListItem>
                    <asp:ListItem>3D</asp:ListItem>
                    <asp:ListItem>IMAX</asp:ListItem>
                    <asp:ListItem>4DX</asp:ListItem>
                    <asp:ListItem>ScreenX</asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="form-group">
                <label>Language</label>
                <asp:DropDownList ID="ddlLanguage" runat="server" CssClass="form-control">
                    <asp:ListItem Value="">-- Select Language --</asp:ListItem>
                    <asp:ListItem>English</asp:ListItem>
                    <asp:ListItem>Spanish</asp:ListItem>
                    <asp:ListItem>French</asp:ListItem>
                    <asp:ListItem>German</asp:ListItem>
                    <asp:ListItem>Arabic</asp:ListItem>
                    <asp:ListItem>Subtitled</asp:ListItem>
                    <asp:ListItem>Other</asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>

        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Save Showtime" CssClass="btn btn-primary"
                OnClick="btnSave_Click" ValidationGroup="ShowForm" />
            <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary"
                OnClick="btnCancel_Click" CausesValidation="false" />
        </div>
    </asp:Panel>

    <!-- ======= GRID ======= -->
    <div class="card">
        <div class="card-title">
            All Showtimes
            <span style="font-size:12px;font-weight:500;color:#6c757d;">
                Total: <asp:Label ID="lblCount" runat="server" Text="0" />
            </span>
        </div>
        <div class="grid-wrapper">
            <asp:GridView ID="gvShowtimes" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="SHOWID"
                CssClass="grid-table"
                GridLines="None"
                ShowHeaderWhenEmpty="True"
                EmptyDataText="No showtimes found."
                OnRowEditing="gvShowtimes_RowEditing"
                OnRowDeleting="gvShowtimes_RowDeleting"
                OnRowCancelingEdit="gvShowtimes_RowCancelingEdit">
                <Columns>
                    <asp:BoundField DataField="SHOWID"     HeaderText="#"        ReadOnly="True" ItemStyle-Width="50" />
                    <asp:BoundField DataField="MOVIETITLE" HeaderText="Movie"    />
                    <asp:BoundField DataField="THEATERNAME" HeaderText="Theater" />
                    <asp:BoundField DataField="HALLNAME"   HeaderText="Hall"     ItemStyle-Width="110" />
                    <asp:BoundField DataField="SHOWDATE"   HeaderText="Date"     DataFormatString="{0:dd MMM yyyy}" ItemStyle-Width="120" />
                    <asp:BoundField DataField="SHOWTIME"   HeaderText="Time"     ItemStyle-Width="70" />
                    <asp:BoundField DataField="SHOWTYPE"   HeaderText="Type"     ItemStyle-Width="70" />
                    <asp:BoundField DataField="LANGUAGE"   HeaderText="Language" ItemStyle-Width="90" />
                    <asp:TemplateField HeaderText="Actions" ItemStyle-Width="130">
                        <ItemTemplate>
                            <asp:Button runat="server" Text="Edit" CssClass="btn btn-warning btn-sm"
                                CommandName="Edit" CausesValidation="false" />
                            <asp:Button runat="server" Text="Delete" CssClass="btn btn-danger btn-sm"
                                CommandName="Delete" CausesValidation="false"
                                OnClientClick="return confirm('Delete this showtime?');" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

</asp:Content>
