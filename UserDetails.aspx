<%@ Page Title="User Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserDetails.aspx.cs" Inherits="CinemaBookingSystem.UserDetails" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-header">
        <div>
            <h1>User Details</h1>
            <div class="breadcrumb">Management &rsaquo; Users</div>
        </div>
        <asp:Button ID="btnShowForm" runat="server" Text="&#43; Add New User"
            CssClass="btn btn-primary" OnClick="btnShowForm_Click" />
    </div>

    <!-- ======= MESSAGES ======= -->
    <asp:Panel ID="pnlMessage" runat="server" Visible="false">
        <asp:Label ID="lblMessage" runat="server" CssClass="alert" />
    </asp:Panel>

    <!-- ======= INSERT / EDIT FORM ======= -->
    <asp:Panel ID="pnlForm" runat="server" Visible="false" CssClass="form-section">
        <div class="form-section-title">
            <asp:Label ID="lblFormTitle" runat="server" Text="Add New User" />
        </div>
        <asp:HiddenField ID="hfUserID" runat="server" Value="0" />

        <div class="form-row">
            <div class="form-group">
                <label for="txtUserName">Full Name *</label>
                <asp:TextBox ID="txtUserName" runat="server" CssClass="form-control" MaxLength="100" placeholder="Enter full name" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtUserName"
                    ErrorMessage="Name is required." CssClass="field-validator" ValidationGroup="UserForm" Display="Dynamic" />
            </div>
            <div class="form-group">
                <label for="txtPhone">Phone</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" MaxLength="20" placeholder="e.g. 555-0101" />
            </div>
            <div class="form-group">
                <label for="txtEmail">Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" MaxLength="150" TextMode="Email" placeholder="user@example.com" />
                <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail"
                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                    ErrorMessage="Invalid email." CssClass="field-validator" ValidationGroup="UserForm" Display="Dynamic" />
            </div>
        </div>
        <div class="form-row-2">
            <div class="form-group">
                <label for="txtAge">Age</label>
                <asp:TextBox ID="txtAge" runat="server" CssClass="form-control" MaxLength="3" placeholder="e.g. 25" />
                <asp:RangeValidator runat="server" ControlToValidate="txtAge"
                    MinimumValue="0" MaximumValue="150" Type="Integer"
                    ErrorMessage="Age must be 0-150." CssClass="field-validator" ValidationGroup="UserForm" Display="Dynamic" />
            </div>
        </div>

        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Save User" CssClass="btn btn-primary"
                OnClick="btnSave_Click" ValidationGroup="UserForm" />
            <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary"
                OnClick="btnCancel_Click" CausesValidation="false" />
        </div>
    </asp:Panel>

    <!-- ======= GRID VIEW ======= -->
    <div class="card">
        <div class="card-title">
            All Users
            <span style="font-size:12px;font-weight:500;color:#6c757d;">
                Total: <asp:Label ID="lblCount" runat="server" Text="0" />
            </span>
        </div>
        <div class="grid-wrapper">
            <asp:GridView ID="gvUsers" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="USERID"
                CssClass="grid-table"
                GridLines="None"
                ShowHeaderWhenEmpty="True"
                EmptyDataText="No users found. Click 'Add New User' to get started."
                OnRowEditing="gvUsers_RowEditing"
                OnRowDeleting="gvUsers_RowDeleting"
                OnRowCancelingEdit="gvUsers_RowCancelingEdit">
                <Columns>
                    <asp:BoundField DataField="USERID"   HeaderText="#"     ReadOnly="True" ItemStyle-Width="50" />
                    <asp:BoundField DataField="USERNAME" HeaderText="Name"  />
                    <asp:BoundField DataField="PHONE"    HeaderText="Phone" />
                    <asp:BoundField DataField="EMAIL"    HeaderText="Email" />
                    <asp:BoundField DataField="AGE"      HeaderText="Age"   ItemStyle-Width="60" />
                    <asp:TemplateField HeaderText="Actions" ItemStyle-Width="130">
                        <ItemTemplate>
                            <asp:Button runat="server" Text="Edit" CssClass="btn btn-warning btn-sm"
                                CommandName="Edit" CausesValidation="false" />
                            <asp:Button runat="server" Text="Delete" CssClass="btn btn-danger btn-sm"
                                CommandName="Delete" CausesValidation="false"
                                OnClientClick="return confirm('Delete this user?');" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

</asp:Content>
