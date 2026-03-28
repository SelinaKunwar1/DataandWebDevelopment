<%@ Page Title="User Ticket History" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserTicketForm.aspx.cs" Inherits="CinemaBookingSystem.UserTicketForm" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-header">
        <div>
            <h1>User Ticket History</h1>
            <div class="breadcrumb">Reports &rsaquo; User Tickets (Last 6 Months)</div>
        </div>
    </div>

    <!-- ======= FILTER ======= -->
    <div class="filter-bar">
        <label>Select User:</label>
        <asp:DropDownList ID="ddlUser" runat="server" CssClass="form-control"
            AutoPostBack="true" OnSelectedIndexChanged="ddlUser_SelectedIndexChanged"
            AppendDataBoundItems="true">
            <asp:ListItem Value="">-- Select a User --</asp:ListItem>
        </asp:DropDownList>
        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary"
            OnClick="btnSearch_Click" />
        <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary"
            OnClick="btnClear_Click" CausesValidation="false" />
    </div>

    <!-- ======= USER INFO PANEL ======= -->
    <asp:Panel ID="pnlUserInfo" runat="server" Visible="false">
        <div class="info-panel">
            <div class="info-panel-title"><i class="fa fa-user"></i> User Profile</div>
            <div class="info-grid">
                <div class="info-item">
                    <label>ID</label>
                    <span><asp:Label ID="lblUID" runat="server" /></span>
                </div>
                <div class="info-item">
                    <label>Name</label>
                    <span><asp:Label ID="lblUName" runat="server" /></span>
                </div>
                <div class="info-item">
                    <label>Email</label>
                    <span><asp:Label ID="lblUEmail" runat="server" /></span>
                </div>
                <div class="info-item">
                    <label>Phone</label>
                    <span><asp:Label ID="lblUPhone" runat="server" /></span>
                </div>
                <div class="info-item">
                    <label>Age</label>
                    <span><asp:Label ID="lblUAge" runat="server" /></span>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- ======= TICKET RESULTS ======= -->
    <asp:Panel ID="pnlResults" runat="server" Visible="false">
        <div class="card">
            <div class="card-title">
                Ticket History — Last 6 Months
                <span style="font-size:12px;font-weight:500;color:#6c757d;">
                    <asp:Label ID="lblTicketCount" runat="server" Text="0 tickets found" />
                </span>
            </div>
            <div class="grid-wrapper">
                <asp:GridView ID="gvTickets" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="grid-table"
                    GridLines="None"
                    ShowHeaderWhenEmpty="True"
                    EmptyDataText="No tickets found in the last 6 months.">
                    <Columns>
                        <asp:BoundField DataField="TICKETNUMBER"  HeaderText="Ticket #"    />
                        <asp:BoundField DataField="MOVIETITLE"    HeaderText="Movie"       />
                        <asp:BoundField DataField="THEATERNAME"   HeaderText="Theater"     />
                        <asp:BoundField DataField="HALLNAME"      HeaderText="Hall"        ItemStyle-Width="100" />
                        <asp:BoundField DataField="SHOWDATE"      HeaderText="Show Date"   DataFormatString="{0:dd MMM yyyy}" ItemStyle-Width="115" />
                        <asp:BoundField DataField="SHOWTIME"      HeaderText="Time"        ItemStyle-Width="70" />
                        <asp:BoundField DataField="SEATINFO"      HeaderText="Seat"        ItemStyle-Width="70" />
                        <asp:BoundField DataField="BASEPRICE"     HeaderText="Price ($)"   DataFormatString="{0:N2}" ItemStyle-Width="90" />
                        <asp:BoundField DataField="BOOKINGTIME"   HeaderText="Booked On"   DataFormatString="{0:dd MMM yyyy}" ItemStyle-Width="115" />
                        <asp:TemplateField HeaderText="Payment" ItemStyle-Width="100">
                            <ItemTemplate>
                                <%# GetPaymentBadge(Convert.ToString(Eval("PAYMENTSTATUS"))) %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Ticket Status" ItemStyle-Width="110">
                            <ItemTemplate>
                                <%# GetTicketBadge(Convert.ToString(Eval("TICKETSTATUS"))) %>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
            <!-- Summary row -->
            <asp:Panel ID="pnlSummary" runat="server" Visible="false">
                <div style="padding:14px 0 4px; border-top:1px solid #f0f2f8; margin-top:8px; display:flex; gap:32px; font-size:13px;">
                    <span><strong>Total Spent:</strong> $<asp:Label ID="lblTotalSpent" runat="server" /></span>
                    <span><strong>Paid Tickets:</strong> <asp:Label ID="lblPaidCount" runat="server" /></span>
                    <span><strong>Cancelled:</strong> <asp:Label ID="lblCancelledCount" runat="server" /></span>
                </div>
            </asp:Panel>
        </div>
    </asp:Panel>

    <!-- Empty state when no user selected -->
    <asp:Panel ID="pnlEmpty" runat="server" Visible="true">
        <div class="card" style="text-align:center;padding:40px;color:#6c757d;">
            <i class="fa fa-receipt" style="font-size:40px;opacity:0.2;margin-bottom:14px;display:block;"></i>
            <p style="font-size:15px;font-weight:600;">Select a user above to view their ticket history</p>
            <p style="font-size:13px;margin-top:4px;">Shows all tickets purchased in the last 6 months</p>
        </div>
    </asp:Panel>

</asp:Content>
