using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CinemaBookingSystem
{
    public partial class ShowtimeDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            (Master as SiteMaster)?.SetPageTitle("Showtimes");
            if (!IsPostBack)
            {
                LoadDropDowns();
                BindGrid();
            }
        }

        private void LoadDropDowns()
        {
            // Movies
            var movies = DatabaseHelper.ExecuteQuery(
                "SELECT MovieID, MovieTitle FROM Movie ORDER BY MovieTitle");
            ddlMovie.DataSource     = movies;
            ddlMovie.DataTextField  = "MOVIETITLE";
            ddlMovie.DataValueField = "MOVIEID";
            ddlMovie.DataBind();

            // Halls (include theater name for clarity)
            var halls = DatabaseHelper.ExecuteQuery(
                "SELECT h.HallID, h.HallName || ' — ' || t.TheaterName AS HallDisplay " +
                "FROM Hall h JOIN Theater t ON h.TheaterID = t.TheaterID " +
                "ORDER BY t.TheaterName, h.HallName");
            ddlHall.DataSource     = halls;
            ddlHall.DataTextField  = "HALLDISPLAY";
            ddlHall.DataValueField = "HALLID";
            ddlHall.DataBind();
        }

        private void BindGrid()
        {
            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT s.ShowID, m.MovieTitle, t.TheaterName, h.HallName, " +
                "       s.ShowDate, s.ShowTime, s.ShowType, s.Language " +
                "FROM Show s " +
                "JOIN Movie m   ON s.MovieID = m.MovieID " +
                "JOIN Hall h    ON s.HallID  = h.HallID " +
                "JOIN Theater t ON h.TheaterID = t.TheaterID " +
                "ORDER BY s.ShowDate DESC, s.ShowTime");
            gvShowtimes.DataSource = dt;
            gvShowtimes.DataBind();
            lblCount.Text = dt.Rows.Count.ToString();
        }

        protected void btnShowForm_Click(object sender, EventArgs e)
        {
            hfShowID.Value = "0";
            txtShowDate.Text = "";
            txtShowTime.Text = "";
            ddlShowType.SelectedValue = "";
            ddlLanguage.SelectedValue = "";
            if (ddlMovie.Items.Count > 0) ddlMovie.SelectedIndex = 0;
            if (ddlHall.Items.Count > 0)  ddlHall.SelectedIndex  = 0;
            lblFormTitle.Text  = "Add New Showtime";
            pnlForm.Visible    = true;
            pnlMessage.Visible = false;
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            pnlForm.Visible = false;
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                int id = Convert.ToInt32(hfShowID.Value);

                if (id == 0)
                {
                    long newId = DatabaseHelper.NextSequenceValue("show_seq");
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO Show (ShowID, ShowTime, ShowDate, ShowType, Language, MovieID, HallID) " +
                        "VALUES (:p_id, :p_show_time, :p_show_date, :p_show_type, :p_language, :p_movie_id, :p_hall_id)",
                        new[]
                        {
                            DatabaseHelper.ParamInt    ("p_id",        newId),
                            DatabaseHelper.ParamVarchar("p_show_time", txtShowTime.Text.Trim(), 10),
                            DatabaseHelper.ParamDate   ("p_show_date", txtShowDate.Text),
                            DatabaseHelper.ParamVarchar("p_show_type", ddlShowType.SelectedValue, 50),
                            DatabaseHelper.ParamVarchar("p_language",  ddlLanguage.SelectedValue, 50),
                            DatabaseHelper.ParamInt    ("p_movie_id",  ddlMovie.SelectedValue),
                            DatabaseHelper.ParamInt    ("p_hall_id",   ddlHall.SelectedValue)
                        });
                    ShowMessage("Showtime added successfully.", "alert-success");
                }
                else
                {
                    DatabaseHelper.ExecuteNonQuery(
                        "UPDATE Show SET ShowTime=:p_show_time, ShowDate=:p_show_date, ShowType=:p_show_type, " +
                        "Language=:p_language, MovieID=:p_movie_id, HallID=:p_hall_id WHERE ShowID=:p_id",
                        new[]
                        {
                            DatabaseHelper.ParamVarchar("p_show_time", txtShowTime.Text.Trim(), 10),
                            DatabaseHelper.ParamDate   ("p_show_date", txtShowDate.Text),
                            DatabaseHelper.ParamVarchar("p_show_type", ddlShowType.SelectedValue, 50),
                            DatabaseHelper.ParamVarchar("p_language",  ddlLanguage.SelectedValue, 50),
                            DatabaseHelper.ParamInt    ("p_movie_id",  ddlMovie.SelectedValue),
                            DatabaseHelper.ParamInt    ("p_hall_id",   ddlHall.SelectedValue),
                            DatabaseHelper.ParamInt    ("p_id",        id)
                        });
                    ShowMessage("Showtime updated successfully.", "alert-success");
                }

                pnlForm.Visible = false;
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "alert-danger");
            }
        }

        protected void gvShowtimes_RowEditing(object sender, GridViewEditEventArgs e)
        {
            int showId = Convert.ToInt32(gvShowtimes.DataKeys[e.NewEditIndex].Value);
            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT ShowID, ShowTime, ShowDate, ShowType, Language, MovieID, HallID " +
                "FROM Show WHERE ShowID = :id",
                new[] { DatabaseHelper.ParamInt("id", showId) });

            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                hfShowID.Value = row["SHOWID"].ToString();
                txtShowTime.Text = row["SHOWTIME"].ToString();
                if (row["SHOWDATE"] != DBNull.Value)
                    txtShowDate.Text = Convert.ToDateTime(row["SHOWDATE"]).ToString("yyyy-MM-dd");

                SetDropDown(ddlShowType, row["SHOWTYPE"]?.ToString());
                SetDropDown(ddlLanguage, row["LANGUAGE"]?.ToString());
                SetDropDown(ddlMovie, row["MOVIEID"]?.ToString());
                SetDropDown(ddlHall,  row["HALLID"]?.ToString());

                lblFormTitle.Text  = "Edit Showtime";
                pnlForm.Visible    = true;
                pnlMessage.Visible = false;
            }

            gvShowtimes.EditIndex = -1;
            BindGrid();
        }

        protected void gvShowtimes_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int showId = Convert.ToInt32(gvShowtimes.DataKeys[e.RowIndex].Value);
            try
            {
                DatabaseHelper.ExecuteNonQuery(
                    "DELETE FROM Show WHERE ShowID = :id",
                    new[] { DatabaseHelper.ParamInt("id", showId) });
                ShowMessage("Showtime deleted.", "alert-success");
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Cannot delete: " + ex.Message, "alert-danger");
            }
        }

        protected void gvShowtimes_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvShowtimes.EditIndex = -1;
            BindGrid();
        }

        // ---- Helpers --------------------------------------------------------
        private void SetDropDown(System.Web.UI.WebControls.DropDownList ddl, string value)
        {
            if (string.IsNullOrEmpty(value)) return;
            var item = ddl.Items.FindByValue(value);
            if (item != null) ddl.SelectedValue = value;
        }

        private void ShowMessage(string msg, string cssClass)
        {
            lblMessage.Text     = msg;
            lblMessage.CssClass = "alert " + cssClass;
            pnlMessage.Visible  = true;
        }
    }
}
