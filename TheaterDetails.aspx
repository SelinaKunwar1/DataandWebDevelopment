<%@ Page Title="Theater Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterDetails.aspx.cs" Inherits="CinemaBookingSystem.TheaterDetails" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-header">
        <div>
            <h1>Theater Details</h1>
            <div class="breadcrumb">Management &rsaquo; Theaters</div>
        </div>
        <asp:Button ID="btnShowForm" runat="server" Text="&#43; Add New Theater"
            CssClass="btn btn-primary" OnClick="btnShowForm_Click" />
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false">
        <asp:Label ID="lblMessage" runat="server" CssClass="alert" />
    </asp:Panel>

    <!-- ======= FORM ======= -->
    <asp:Panel ID="pnlForm" runat="server" Visible="false" CssClass="form-section">
        <div class="form-section-title">
            <asp:Label ID="lblFormTitle" runat="server" Text="Add New Theater" />
        </div>
        <asp:HiddenField ID="hfTheaterID" runat="server" Value="0" />

        <div class="form-row">
            <div class="form-group">
                <label>Theater Name *</label>
                <asp:TextBox ID="txtTheaterName" runat="server" CssClass="form-control" MaxLength="200" placeholder="e.g. CinePlex Downtown" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtTheaterName"
                    ErrorMessage="Theater name is required." CssClass="field-validator" ValidationGroup="TheaterForm" Display="Dynamic" />
            </div>
            <div class="form-group">
                <label>Location</label>
                <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control" MaxLength="500" placeholder="Street address" />
            </div>
            <div class="form-group">
                <label>Email</label>
                <asp:TextBox ID="txtTheaterEmail" runat="server" CssClass="form-control" MaxLength="150" TextMode="Email" placeholder="theater@example.com" />
                <asp:RegularExpressionValidator runat="server" ControlToValidate="txtTheaterEmail"
                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                    ErrorMessage="Invalid email." CssClass="field-validator" ValidationGroup="TheaterForm" Display="Dynamic" />
            </div>
        </div>
        <div class="form-row-2">
            <div class="form-group">
                <label>Total Halls</label>
                <asp:TextBox ID="txtTotalHalls" runat="server" CssClass="form-control" MaxLength="4" placeholder="e.g. 4" />
                <asp:RangeValidator runat="server" ControlToValidate="txtTotalHalls"
                    MinimumValue="0" MaximumValue="9999" Type="Integer"
                    ErrorMessage="Must be a valid number." CssClass="field-validator" ValidationGroup="TheaterForm" Display="Dynamic" />
            </div>
        </div>

        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Save Theater" CssClass="btn btn-primary"
                OnClick="btnSave_Click" ValidationGroup="TheaterForm" />
            <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary"
                OnClick="btnCancel_Click" CausesValidation="false" />
        </div>
    </asp:Panel>

    <!-- ======= GRID ======= -->
    <div class="card">
        <div class="card-title">
            All Theaters
            <span style="font-size:12px;font-weight:500;color:#6c757d;">
                Total: <asp:Label ID="lblCount" runat="server" Text="0" />
            </span>
        </div>
        <div class="grid-wrapper">
            <asp:GridView ID="gvTheaters" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="THEATERID"
                CssClass="grid-table"
                GridLines="None"
                ShowHeaderWhenEmpty="True"
                EmptyDataText="No theaters found."
                OnRowEditing="gvTheaters_RowEditing"
                OnRowDeleting="gvTheaters_RowDeleting"
                OnRowCancelingEdit="gvTheaters_RowCancelingEdit">
                <Columns>
                    <asp:BoundField DataField="THEATERID"       HeaderText="#"          ReadOnly="True" ItemStyle-Width="50" />
                    <asp:BoundField DataField="THEATERNAME"     HeaderText="Name"       />
                    <asp:BoundField DataField="THEATERLOCATION" HeaderText="Location"   />
                    <asp:BoundField DataField="THEATEREMAIL"    HeaderText="Email"      />
                    <asp:BoundField DataField="TOTALHALLS"      HeaderText="Halls"      ItemStyle-Width="60" />
                    <asp:TemplateField HeaderText="Actions" ItemStyle-Width="130">
                        <ItemTemplate>
                            <asp:Button runat="server" Text="Edit" CssClass="btn btn-warning btn-sm"
                                CommandName="Edit" CausesValidation="false" />
                            <asp:Button runat="server" Text="Delete" CssClass="btn btn-danger btn-sm"
                                CommandName="Delete" CausesValidation="false"
                                OnClientClick="return confirm('Delete this theater and all its halls?');" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

</asp:Content>
