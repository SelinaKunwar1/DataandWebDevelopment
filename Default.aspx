<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CinemaBookingSystem.Default" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-header">
        <div>
            <h1>Dashboard</h1>
            <div class="breadcrumb">Overview &mdash; Cinema Booking System</div>
        </div>
        <asp:Label ID="lblDate" runat="server" style="font-size:13px;color:#6c757d;font-weight:600;"></asp:Label>
    </div>

    <!-- ======= STAT CARDS ======= -->
    <div class="stats-row">
        <div class="stat-card blue">
            <div>
                <div class="stat-label">Total Tickets Sold</div>
                <div class="stat-value"><asp:Label ID="lblTotalTickets" runat="server" Text="0" /></div>
                <div class="stat-sub">All time</div>
            </div>
            <div class="stat-icon"><i class="fa fa-ticket"></i></div>
        </div>
        <div class="stat-card green">
            <div>
                <div class="stat-label">Total Revenue</div>
                <div class="stat-value">$<asp:Label ID="lblTotalRevenue" runat="server" Text="0" /></div>
                <div class="stat-sub">Paid bookings</div>
            </div>
            <div class="stat-icon"><i class="fa fa-dollar-sign"></i></div>
        </div>
        <div class="stat-card orange">
            <div>
                <div class="stat-label">Active Movies</div>
                <div class="stat-value"><asp:Label ID="lblActiveMovies" runat="server" Text="0" /></div>
                <div class="stat-sub">In database</div>
            </div>
            <div class="stat-icon"><i class="fa fa-clapperboard"></i></div>
        </div>
        <div class="stat-card red">
            <div>
                <div class="stat-label">Registered Users</div>
                <div class="stat-value"><asp:Label ID="lblTotalUsers" runat="server" Text="0" /></div>
                <div class="stat-sub">All accounts</div>
            </div>
            <div class="stat-icon"><i class="fa fa-users"></i></div>
        </div>
    </div>

    <!-- ======= SECONDARY STATS ======= -->
    <div class="stats-row" style="margin-top:-8px;">
        <div class="stat-card purple">
            <div>
                <div class="stat-label">Total Theaters</div>
                <div class="stat-value"><asp:Label ID="lblTotalTheaters" runat="server" Text="0" /></div>
                <div class="stat-sub">Venues</div>
            </div>
            <div class="stat-icon"><i class="fa fa-building"></i></div>
        </div>
        <div class="stat-card blue">
            <div>
                <div class="stat-label">Total Halls</div>
                <div class="stat-value"><asp:Label ID="lblTotalHalls" runat="server" Text="0" /></div>
                <div class="stat-sub">Across all theaters</div>
            </div>
            <div class="stat-icon"><i class="fa fa-door-open"></i></div>
        </div>
        <div class="stat-card green">
            <div>
                <div class="stat-label">Upcoming Shows</div>
                <div class="stat-value"><asp:Label ID="lblUpcomingShows" runat="server" Text="0" /></div>
                <div class="stat-sub">Scheduled</div>
            </div>
            <div class="stat-icon"><i class="fa fa-calendar"></i></div>
        </div>
        <div class="stat-card orange">
            <div>
                <div class="stat-label">Cancellations</div>
                <div class="stat-value"><asp:Label ID="lblCancellations" runat="server" Text="0" /></div>
                <div class="stat-sub">Total cancelled</div>
            </div>
            <div class="stat-icon"><i class="fa fa-ban"></i></div>
        </div>
    </div>

    <!-- ======= CHARTS ROW 1 ======= -->
    <div class="charts-row">
        <div class="card">
            <div class="card-title">
                Monthly Ticket Sales
                <span style="font-size:11px;font-weight:500;color:#6c757d;">Current Year</span>
            </div>
            <div class="chart-container">
                <canvas id="chartMonthlySales"></canvas>
            </div>
        </div>
        <div class="card">
            <div class="card-title">
                Tickets by Genre
                <span style="font-size:11px;font-weight:500;color:#6c757d;">All time</span>
            </div>
            <div class="chart-container">
                <canvas id="chartGenre"></canvas>
            </div>
        </div>
    </div>

    <!-- ======= CHARTS ROW 2 ======= -->
    <div class="dash-bottom-row">
        <div class="card">
            <div class="card-title">
                Revenue by Month
                <span style="font-size:11px;font-weight:500;color:#6c757d;">Current Year</span>
            </div>
            <div class="chart-container">
                <canvas id="chartRevenue"></canvas>
            </div>
        </div>
        <div class="card">
            <div class="card-title">Top Movies
                <span style="font-size:11px;font-weight:500;color:#6c757d;">By ticket count</span>
            </div>
            <div class="chart-container" style="height:240px;">
                <canvas id="chartTopMovies"></canvas>
            </div>
        </div>
    </div>

    <!-- ======= RECENT BOOKINGS TABLE ======= -->
    <div class="card">
        <div class="card-title">
            Recent Bookings
            <a href="UserTicketForm.aspx" style="font-size:12px;font-weight:600;color:#4a6cf7;">View All &rarr;</a>
        </div>
        <div class="grid-wrapper">
            <asp:GridView ID="gvRecentBookings" runat="server"
                AutoGenerateColumns="False"
                CssClass="grid-table"
                GridLines="None"
                ShowHeaderWhenEmpty="True"
                EmptyDataText="No recent bookings found.">
                <Columns>
                    <asp:BoundField DataField="BookingID"     HeaderText="Booking #"    />
                    <asp:BoundField DataField="UserName"      HeaderText="User"         />
                    <asp:BoundField DataField="MovieTitle"    HeaderText="Movie"        />
                    <asp:BoundField DataField="TheaterName"   HeaderText="Theater"      />
                    <asp:BoundField DataField="BookingTime"   HeaderText="Booked On" DataFormatString="{0:dd MMM yyyy HH:mm}" />
                    <asp:TemplateField HeaderText="Payment">
                        <ItemTemplate>
                            <%# GetPaymentBadge(Convert.ToString(Eval("PaymentStatus"))) %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <%# GetStatusBadge(Convert.ToString(Eval("BookingStatus"))) %>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

</asp:Content>

<asp:Content ID="ScriptContent" ContentPlaceHolderID="ScriptContent" runat="server">
<script>
    // ---- Monthly Sales Chart ----
    var salesLabels = <%=MonthlySalesLabels%>;
    var salesData   = <%=MonthlySalesData%>;
    new Chart(document.getElementById('chartMonthlySales'), {
        type: 'bar',
        data: {
            labels: salesLabels,
            datasets: [{
                label: 'Tickets Sold',
                data: salesData,
                backgroundColor: 'rgba(74,108,247,0.75)',
                borderColor: '#4a6cf7',
                borderWidth: 1,
                borderRadius: 0
            }]
        },
        options: {
            responsive: true, maintainAspectRatio: false,
            plugins: { legend: { display: false } },
            scales: {
                y: { beginAtZero: true, ticks: { precision: 0 }, grid: { color: '#f0f2f8' } },
                x: { grid: { display: false } }
            }
        }
    });

    // ---- Genre Donut Chart ----
    var genreLabels = <%=GenreLabels%>;
    var genreData   = <%=GenreData%>;
    new Chart(document.getElementById('chartGenre'), {
        type: 'doughnut',
        data: {
            labels: genreLabels,
            datasets: [{
                data: genreData,
                backgroundColor: ['#4a6cf7','#28a745','#ffc107','#dc3545','#6f42c1','#17a2b8','#fd7e14','#20c997'],
                borderWidth: 2,
                borderColor: '#fff'
            }]
        },
        options: {
            responsive: true, maintainAspectRatio: false,
            plugins: {
                legend: { position: 'bottom', labels: { boxWidth: 12, padding: 10, font: { size: 11 } } }
            },
            cutout: '62%'
        }
    });

    // ---- Revenue Line Chart ----
    var revLabels = <%=MonthlyRevenueLabels%>;
    var revData   = <%=MonthlyRevenueData%>;
    new Chart(document.getElementById('chartRevenue'), {
        type: 'line',
        data: {
            labels: revLabels,
            datasets: [{
                label: 'Revenue ($)',
                data: revData,
                fill: true,
                backgroundColor: 'rgba(74,108,247,0.10)',
                borderColor: '#4a6cf7',
                borderWidth: 2,
                pointBackgroundColor: '#4a6cf7',
                pointRadius: 4,
                tension: 0.3
            }]
        },
        options: {
            responsive: true, maintainAspectRatio: false,
            plugins: { legend: { display: false } },
            scales: {
                y: { beginAtZero: true, grid: { color: '#f0f2f8' } },
                x: { grid: { display: false } }
            }
        }
    });

    // ---- Top Movies Horizontal Bar ----
    var movLabels = <%=TopMovieLabels%>;
    var movData   = <%=TopMovieData%>;
    new Chart(document.getElementById('chartTopMovies'), {
        type: 'bar',
        data: {
            labels: movLabels,
            datasets: [{
                label: 'Tickets',
                data: movData,
                backgroundColor: ['#4a6cf7','#28a745','#ffc107','#dc3545','#6f42c1'],
                borderWidth: 0,
                borderRadius: 0
            }]
        },
        options: {
            indexAxis: 'y',
            responsive: true, maintainAspectRatio: false,
            plugins: { legend: { display: false } },
            scales: {
                x: { beginAtZero: true, ticks: { precision: 0 }, grid: { color: '#f0f2f8' } },
                y: { grid: { display: false }, ticks: { font: { size: 12 } } }
            }
        }
    });
</script>
</asp:Content>
