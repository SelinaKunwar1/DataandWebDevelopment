using System;
using System.Data;
using System.Web.UI;

namespace CinemaBookingSystem
{
    public partial class MovieOccupancyForm : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            (Master as SiteMaster)?.SetPageTitle("Movie Theater Occupancy");
            if (!IsPostBack)
                LoadMovies();
        }

        private void LoadMovies()
        {
            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT MovieID, MovieTitle FROM Movie ORDER BY MovieTitle");
            ddlMovie.DataSource     = dt;
            ddlMovie.DataTextField  = "MOVIETITLE";
            ddlMovie.DataValueField = "MOVIEID";
            ddlMovie.DataBind();
        }

        protected void ddlMovie_SelectedIndexChanged(object sender, EventArgs e)
        {
            RunSearch();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            RunSearch();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlMovie.SelectedIndex   = 0;
            pnlMovieInfo.Visible = false;
            pnlCards.Visible     = false;
            pnlTable.Visible     = false;
            pnlEmpty.Visible     = true;
        }

        private void RunSearch()
        {
            if (string.IsNullOrEmpty(ddlMovie.SelectedValue))
            {
                pnlMovieInfo.Visible = false;
                pnlCards.Visible     = false;
                pnlTable.Visible     = false;
                pnlEmpty.Visible     = true;
                return;
            }

            int movieId = Convert.ToInt32(ddlMovie.SelectedValue);

            // ---- Movie details ----
            var movie = DatabaseHelper.ExecuteQuery(
                "SELECT MovieID, MovieTitle, Genre, ReleaseDate, Rating " +
                "FROM Movie WHERE MovieID = :mid",
                new[] { DatabaseHelper.ParamInt("mid", movieId) });

            if (movie.Rows.Count > 0)
            {
                var r = movie.Rows[0];
                lblMTitle.Text   = r["MOVIETITLE"].ToString();
                lblMGenre.Text   = r["GENRE"].ToString();
                lblMRating.Text  = r["RATING"].ToString();
                lblMRelease.Text = r["RELEASEDATE"] != DBNull.Value
                    ? Convert.ToDateTime(r["RELEASEDATE"]).ToString("dd MMM yyyy")
                    : "N/A";
                pnlMovieInfo.Visible = true;
            }

            // ---- Occupancy query: (PAID tickets / HallCapacity) * 100 ----
            // Only count tickets from User_Booking where PaymentStatus = 'PAID'
            var occupancy = DatabaseHelper.ExecuteQuery(
                "SELECT th.TheaterName, " +
                "       th.TheaterLocation, " +
                "       h.HallName, " +
                "       h.HallType, " +
                "       h.HallCapacity, " +
                "       COUNT(t.TicketID) AS PaidTickets, " +
                "       ROUND((COUNT(t.TicketID) / h.HallCapacity) * 100, 2) AS OccupancyPercentage " +
                "FROM Theater th " +
                "JOIN Hall h         ON th.TheaterID  = h.TheaterID " +
                "JOIN Show s         ON h.HallID      = s.HallID " +
                "JOIN User_Booking ub ON s.ShowID     = ub.ShowID " +
                "JOIN Ticket t       ON ub.BookingID  = t.BookingID " +
                "WHERE s.MovieID = :mid " +
                "  AND UPPER(ub.PaymentStatus) = 'PAID' " +
                "GROUP BY th.TheaterID, th.TheaterName, th.TheaterLocation, " +
                "         h.HallID, h.HallName, h.HallType, h.HallCapacity " +
                "ORDER BY OccupancyPercentage DESC",
                new[] { DatabaseHelper.ParamInt("mid", movieId) });

            // Top 3 cards
            DataTable top3 = occupancy.Clone();
            for (int i = 0; i < Math.Min(3, occupancy.Rows.Count); i++)
                top3.ImportRow(occupancy.Rows[i]);

            rptTopTheaters.DataSource = top3;
            rptTopTheaters.DataBind();
            pnlCards.Visible = (top3.Rows.Count > 0);

            // Full results table
            gvOccupancy.DataSource = occupancy;
            gvOccupancy.DataBind();
            lblTableCount.Text = $"{occupancy.Rows.Count} theater-hall combination(s) found";
            pnlTable.Visible  = true;
            pnlEmpty.Visible  = false;
        }

        // ---- Helper methods used from ASPX ----

        protected string GetRankColor(int index)
        {
            return index switch
            {
                0 => "#f6c23e",
                1 => "#858796",
                2 => "#e74a3b",
                _ => "#4a6cf7"
            };
        }

        protected string GetOccupancyColor(object pct)
        {
            if (pct == null || pct == DBNull.Value) return "#6c757d";
            double val = Convert.ToDouble(pct);
            if (val >= 80) return "#dc3545";   // red
            if (val >= 50) return "#ffc107";   // amber
            return "#28a745";                   // green
        }

        protected string GetOccupancyClass(object pct)
        {
            if (pct == null || pct == DBNull.Value) return "low";
            double val = Convert.ToDouble(pct);
            if (val >= 80) return "high";
            if (val >= 50) return "medium";
            return "low";
        }

        protected string GetBarWidth(object pct)
        {
            if (pct == null || pct == DBNull.Value) return "0";
            double val = Convert.ToDouble(pct);
            return Math.Min(100, val).ToString("F0");
        }
    }
}
