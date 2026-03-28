using System;
using System.Data;
using System.Web.UI;

namespace CinemaBookingSystem
{
    public partial class TheaterMovieForm : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            (Master as SiteMaster)?.SetPageTitle("Theater Movies & Showtimes");
            if (!IsPostBack)
                LoadTheaters();
        }

        private void LoadTheaters()
        {
            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT TheaterID, TheaterName FROM Theater ORDER BY TheaterName");
            ddlTheater.DataSource     = dt;
            ddlTheater.DataTextField  = "THEATERNAME";
            ddlTheater.DataValueField = "THEATERID";
            ddlTheater.DataBind();
        }

        protected void ddlTheater_SelectedIndexChanged(object sender, EventArgs e)
        {
            RunSearch();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            RunSearch();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlTheater.SelectedIndex = 0;
            pnlTheaterInfo.Visible = false;
            pnlResults.Visible     = false;
            pnlEmpty.Visible       = true;
        }

        private void RunSearch()
        {
            if (string.IsNullOrEmpty(ddlTheater.SelectedValue))
            {
                pnlTheaterInfo.Visible = false;
                pnlResults.Visible     = false;
                pnlEmpty.Visible       = true;
                return;
            }

            int theaterId = Convert.ToInt32(ddlTheater.SelectedValue);

            // ---- Theater details ----
            var theater = DatabaseHelper.ExecuteQuery(
                "SELECT TheaterID, TheaterName, TheaterLocation, TheaterEmail, TotalHalls " +
                "FROM Theater WHERE TheaterID = :tid",
                new[] { DatabaseHelper.ParamInt("tid", theaterId) });

            if (theater.Rows.Count > 0)
            {
                var r = theater.Rows[0];
                lblTName.Text     = r["THEATERNAME"].ToString();
                lblTLocation.Text = r["THEATERLOCATION"].ToString();
                lblTEmail.Text    = r["THEATEREMAIL"].ToString();
                lblTHalls.Text    = r["TOTALHALLS"].ToString();

                // Count upcoming shows for this theater
                var showCount = DatabaseHelper.ExecuteScalar(
                    "SELECT COUNT(*) FROM Show s " +
                    "JOIN Hall h ON s.HallID = h.HallID " +
                    "WHERE h.TheaterID = :tid AND s.ShowDate >= TRUNC(SYSDATE)",
                    new[] { DatabaseHelper.ParamInt("tid", theaterId) });
                lblTShows.Text = (showCount ?? 0).ToString();

                pnlTheaterInfo.Visible = true;
            }

            // ---- Movies & Showtimes ----
            var schedule = DatabaseHelper.ExecuteQuery(
                "SELECT m.MovieTitle, m.Genre, m.Rating, " +
                "       h.HallName, h.HallType, h.HallCapacity, " +
                "       s.ShowDate, s.ShowTime, s.ShowType, s.Language " +
                "FROM Show s " +
                "JOIN Movie m   ON s.MovieID   = m.MovieID " +
                "JOIN Hall h    ON s.HallID    = h.HallID " +
                "JOIN Theater t ON h.TheaterID = t.TheaterID " +
                "WHERE t.TheaterID = :tid " +
                "ORDER BY s.ShowDate, s.ShowTime, m.MovieTitle",
                new[] { DatabaseHelper.ParamInt("tid", theaterId) });

            gvSchedule.DataSource = schedule;
            gvSchedule.DataBind();
            lblScheduleCount.Text = $"{schedule.Rows.Count} showtime(s) scheduled";

            pnlResults.Visible = true;
            pnlEmpty.Visible   = false;
        }
    }
}
