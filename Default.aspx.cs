using System;
using System.Data;
using System.Text;
using System.Web.UI;

namespace CinemaBookingSystem
{
    public partial class Default : Page
    {
        // Exposed to ASPX for Chart.js data injection
        public string MonthlySalesLabels  { get; private set; } = "[]";
        public string MonthlySalesData    { get; private set; } = "[]";
        public string GenreLabels         { get; private set; } = "[]";
        public string GenreData           { get; private set; } = "[]";
        public string MonthlyRevenueLabels{ get; private set; } = "[]";
        public string MonthlyRevenueData  { get; private set; } = "[]";
        public string TopMovieLabels      { get; private set; } = "[]";
        public string TopMovieData        { get; private set; } = "[]";

        protected void Page_Load(object sender, EventArgs e)
        {
            var master = this.Master as SiteMaster;
            master?.SetPageTitle("Dashboard");

            lblDate.Text = DateTime.Now.ToString("dddd, dd MMMM yyyy");

            if (!IsPostBack)
            {
                LoadStatCards();
                LoadChartData();
                LoadRecentBookings();
            }
        }

        private void LoadStatCards()
        {
            lblTotalTickets.Text   = SafeScalar("SELECT COUNT(*) FROM Ticket");
            lblTotalRevenue.Text   = SafeDecimal(
                "SELECT NVL(SUM(p.BasePrice),0) FROM Ticket t " +
                "JOIN User_Booking ub ON t.BookingID = ub.BookingID " +
                "JOIN Pricing p ON t.PriceID = p.PriceID " +
                "WHERE UPPER(ub.PaymentStatus) = 'PAID'");
            lblActiveMovies.Text   = SafeScalar("SELECT COUNT(*) FROM Movie");
            lblTotalUsers.Text     = SafeScalar("SELECT COUNT(*) FROM \"User\"");
            lblTotalTheaters.Text  = SafeScalar("SELECT COUNT(*) FROM Theater");
            lblTotalHalls.Text     = SafeScalar("SELECT COUNT(*) FROM Hall");
            lblUpcomingShows.Text  = SafeScalar("SELECT COUNT(*) FROM Show WHERE ShowDate >= TRUNC(SYSDATE)");
            lblCancellations.Text  = SafeScalar("SELECT COUNT(*) FROM Cancellation");
        }

        private void LoadChartData()
        {
            // Monthly Sales (current year)
            var monthlySales = DatabaseHelper.ExecuteQuery(
                "SELECT TO_CHAR(ub.BookingTime,'MON') AS Mon, " +
                "       EXTRACT(MONTH FROM ub.BookingTime) AS MonNum, " +
                "       COUNT(t.TicketID) AS Cnt " +
                "FROM User_Booking ub " +
                "JOIN Ticket t ON ub.BookingID = t.BookingID " +
                "WHERE EXTRACT(YEAR FROM ub.BookingTime) = EXTRACT(YEAR FROM SYSDATE) " +
                "GROUP BY TO_CHAR(ub.BookingTime,'MON'), EXTRACT(MONTH FROM ub.BookingTime) " +
                "ORDER BY MonNum");
            MonthlySalesLabels = BuildJsonStringArray(monthlySales, "MON");
            MonthlySalesData   = BuildJsonNumberArray(monthlySales, "CNT");

            // Monthly Revenue (current year, PAID only)
            var monthlyRev = DatabaseHelper.ExecuteQuery(
                "SELECT TO_CHAR(ub.BookingTime,'MON') AS Mon, " +
                "       EXTRACT(MONTH FROM ub.BookingTime) AS MonNum, " +
                "       NVL(SUM(p.BasePrice),0) AS Rev " +
                "FROM User_Booking ub " +
                "JOIN Ticket t ON ub.BookingID = t.BookingID " +
                "JOIN Pricing p ON t.PriceID = p.PriceID " +
                "WHERE EXTRACT(YEAR FROM ub.BookingTime) = EXTRACT(YEAR FROM SYSDATE) " +
                "  AND UPPER(ub.PaymentStatus) = 'PAID' " +
                "GROUP BY TO_CHAR(ub.BookingTime,'MON'), EXTRACT(MONTH FROM ub.BookingTime) " +
                "ORDER BY MonNum");
            MonthlyRevenueLabels = BuildJsonStringArray(monthlyRev, "MON");
            MonthlyRevenueData   = BuildJsonNumberArray(monthlyRev, "REV");

            // Genre distribution
            var genre = DatabaseHelper.ExecuteQuery(
                "SELECT m.Genre, COUNT(t.TicketID) AS Cnt " +
                "FROM Ticket t " +
                "JOIN User_Booking ub ON t.BookingID = ub.BookingID " +
                "JOIN Show s ON ub.ShowID = s.ShowID " +
                "JOIN Movie m ON s.MovieID = m.MovieID " +
                "GROUP BY m.Genre ORDER BY Cnt DESC FETCH FIRST 8 ROWS ONLY");
            GenreLabels = BuildJsonStringArray(genre, "GENRE");
            GenreData   = BuildJsonNumberArray(genre, "CNT");

            // Top 5 movies
            var topMovies = DatabaseHelper.ExecuteQuery(
                "SELECT m.MovieTitle, COUNT(t.TicketID) AS Cnt " +
                "FROM Ticket t " +
                "JOIN User_Booking ub ON t.BookingID = ub.BookingID " +
                "JOIN Show s ON ub.ShowID = s.ShowID " +
                "JOIN Movie m ON s.MovieID = m.MovieID " +
                "GROUP BY m.MovieTitle ORDER BY Cnt DESC FETCH FIRST 5 ROWS ONLY");
            TopMovieLabels = BuildJsonStringArray(topMovies, "MOVIETITLE");
            TopMovieData   = BuildJsonNumberArray(topMovies, "CNT");
        }

        private void LoadRecentBookings()
        {
            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT ub.BookingID, u.UserName, m.MovieTitle, th.TheaterName, " +
                "       ub.BookingTime, ub.PaymentStatus, ub.BookingStatus " +
                "FROM User_Booking ub " +
                "JOIN \"User\" u ON ub.UserID = u.UserID " +
                "JOIN Show s ON ub.ShowID = s.ShowID " +
                "JOIN Movie m ON s.MovieID = m.MovieID " +
                "JOIN Hall h ON s.HallID = h.HallID " +
                "JOIN Theater th ON h.TheaterID = th.TheaterID " +
                "ORDER BY ub.BookingTime DESC FETCH FIRST 10 ROWS ONLY");
            gvRecentBookings.DataSource = dt;
            gvRecentBookings.DataBind();
        }

        // ---- Badge helpers called from ASPX ----
        protected string GetPaymentBadge(string status)
        {
            if (string.IsNullOrEmpty(status)) return "";
            string css = status.ToUpper() switch
            {
                "PAID"    => "badge-success",
                "PENDING" => "badge-warning",
                "FAILED"  => "badge-danger",
                _         => "badge-secondary"
            };
            return $"<span class='badge {css}'>{status}</span>";
        }

        protected string GetStatusBadge(string status)
        {
            if (string.IsNullOrEmpty(status)) return "";
            string css = status.ToUpper() switch
            {
                "CONFIRMED"  => "badge-success",
                "BOOKED"     => "badge-primary",
                "CANCELLED"  => "badge-danger",
                "PENDING"    => "badge-warning",
                _            => "badge-secondary"
            };
            return $"<span class='badge {css}'>{status}</span>";
        }

        // ---- Helpers ----
        private string SafeScalar(string sql)
        {
            try { return (DatabaseHelper.ExecuteScalar(sql) ?? "0").ToString(); }
            catch { return "0"; }
        }

        private string SafeDecimal(string sql)
        {
            try
            {
                var val = DatabaseHelper.ExecuteScalar(sql);
                return val == null ? "0" : Convert.ToDecimal(val).ToString("N0");
            }
            catch { return "0"; }
        }

        private string BuildJsonStringArray(DataTable dt, string colName)
        {
            if (dt == null || dt.Rows.Count == 0) return "[]";
            var sb = new StringBuilder("[");
            foreach (DataRow r in dt.Rows)
                sb.Append($"\"{EscapeJs(r[colName]?.ToString())}\",");
            if (sb.Length > 1) sb.Length--;
            sb.Append("]");
            return sb.ToString();
        }

        private string BuildJsonNumberArray(DataTable dt, string colName)
        {
            if (dt == null || dt.Rows.Count == 0) return "[]";
            var sb = new StringBuilder("[");
            foreach (DataRow r in dt.Rows)
                sb.Append($"{Convert.ToDecimal(r[colName] ?? 0)},");
            if (sb.Length > 1) sb.Length--;
            sb.Append("]");
            return sb.ToString();
        }

        private string EscapeJs(string s)
            => (s ?? "").Replace("\\", "\\\\").Replace("\"", "\\\"").Replace("'", "\\'");
    }
}
