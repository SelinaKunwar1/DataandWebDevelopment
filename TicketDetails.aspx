<%@ Page Title="Ticket Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TicketDetails.aspx.cs" Inherits="CinemaBookingSystem.TicketDetails" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-header">
        <div>
            <h1>Ticket Details</h1>
            <div class="breadcrumb">Management &rsaquo; Tickets</div>
        </div>
        <asp:Button ID="btnShowForm" runat="server" Text="&#43; Add New Ticket"
            CssClass="btn btn-primary" OnClick="btnShowForm_Click" />
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false">
        <asp:Label ID="lblMessage" runat="server" CssClass="alert" />
    </asp:Panel>

    <!-- ======= FORM ======= -->
    <asp:Panel ID="pnlForm" runat="server" Visible="false" CssClass="form-section">
        <div class="form-section-title">
            <asp:Label ID="lblFormTitle" runat="server" Text="Add New Ticket" />
        </div>
        <asp:HiddenField ID="hfTicketID" runat="server" Value="0" />

        <div class="form-row">
            <div class="form-group">
                <label>Ticket Number *</label>
                <asp:TextBox ID="txtTicketNumber" runat="server" CssClass="form-control" MaxLength="50" placeholder="e.g. TKT-2026-0001" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtTicketNumber"
                    ErrorMessage="Ticket number is required." CssClass="field-validator" ValidationGroup="TicketForm" Display="Dynamic" />
            </div>
            <div class="form-group">
                <label>Status</label>
                <asp:DropDownList ID="ddlTicketStatus" runat="server" CssClass="form-control">
                    <asp:ListItem Value="ACTIVE">ACTIVE</asp:ListItem>
                    <asp:ListItem Value="USED">USED</asp:ListItem>
                    <asp:ListItem Value="CANCELLED">CANCELLED</asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="form-group">
                <label>Booking *</label>
                <asp:DropDownList ID="ddlBooking" runat="server" CssClass="form-control" AppendDataBoundItems="true">
                    <asp:ListItem Value="">-- Select Booking --</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlBooking" InitialValue=""
                    ErrorMessage="Booking is required." CssClass="field-validator" ValidationGroup="TicketForm" Display="Dynamic" />
            </div>
        </div>
        <div class="form-row">
            <div class="form-group">
                <label>Seat *</label>
                <asp:DropDownList ID="ddlSeat" runat="server" CssClass="form-control" AppendDataBoundItems="true">
                    <asp:ListItem Value="">-- Select Seat --</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlSeat" InitialValue=""
                    ErrorMessage="Seat is required." CssClass="field-validator" ValidationGroup="TicketForm" Display="Dynamic" />
            </div>
            <div class="form-group">
                <label>Pricing *</label>
                <asp:DropDownList ID="ddlPricing" runat="server" CssClass="form-control" AppendDataBoundItems="true">
                    <asp:ListItem Value="">-- Select Price --</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlPricing" InitialValue=""
                    ErrorMessage="Pricing is required." CssClass="field-validator" ValidationGroup="TicketForm" Display="Dynamic" />
            </div>
        </div>

        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Save Ticket" CssClass="btn btn-primary"
                OnClick="btnSave_Click" ValidationGroup="TicketForm" />
            <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary"
                OnClick="btnCancel_Click" CausesValidation="false" />
        </div>
    </asp:Panel>

    <!-- ======= GRID ======= -->
    <div class="card">
        <div class="card-title">
            All Tickets
            <span style="font-size:12px;font-weight:500;color:#6c757d;">
                Total: <asp:Label ID="lblCount" runat="server" Text="0" />
            </span>
        </div>
        <div class="grid-wrapper">
            <asp:GridView ID="gvTickets" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="TICKETID"
                CssClass="grid-table"
                GridLines="None"
                ShowHeaderWhenEmpty="True"
                EmptyDataText="No tickets found."
                OnRowEditing="gvTickets_RowEditing"
                OnRowDeleting="gvTickets_RowDeleting"
                OnRowCancelingEdit="gvTickets_RowCancelingEdit">
                <Columns>
                    <asp:BoundField DataField="TICKETID"     HeaderText="#"            ReadOnly="True" ItemStyle-Width="50" />
                    <asp:BoundField DataField="TICKETNUMBER" HeaderText="Ticket No."   />
                    <asp:BoundField DataField="USERNAME"     HeaderText="User"         />
                    <asp:BoundField DataField="MOVIETITLE"   HeaderText="Movie"        />
                    <asp:BoundField DataField="SEATINFO"     HeaderText="Seat"         ItemStyle-Width="70" />
                    <asp:BoundField DataField="BASEPRICE"    HeaderText="Price ($)"    DataFormatString="{0:N2}" ItemStyle-Width="90" />
                    <asp:TemplateField HeaderText="Status" ItemStyle-Width="100">
                        <ItemTemplate>
                            <%# GetTicketBadge(Convert.ToString(Eval("TICKETSTATUS"))) %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Actions" ItemStyle-Width="130">
                        <ItemTemplate>
                            <asp:Button runat="server" Text="Edit" CssClass="btn btn-warning btn-sm"
                                CommandName="Edit" CausesValidation="false" />
                            <asp:Button runat="server" Text="Delete" CssClass="btn btn-danger btn-sm"
                                CommandName="Delete" CausesValidation="false"
                                OnClientClick="return confirm('Delete this ticket?');" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

</asp:Content>
