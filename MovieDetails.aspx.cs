using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CinemaBookingSystem
{
    public partial class MovieDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            (Master as SiteMaster)?.SetPageTitle("Movies");
            if (!IsPostBack)
                BindGrid();
        }

        private void BindGrid()
        {
            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT MovieID, MovieTitle, Genre, ReleaseDate, Rating FROM Movie ORDER BY MovieID");
            gvMovies.DataSource = dt;
            gvMovies.DataBind();
            lblCount.Text = dt.Rows.Count.ToString();
        }

        protected void btnShowForm_Click(object sender, EventArgs e)
        {
            hfMovieID.Value       = "0";
            txtMovieTitle.Text    = "";
            ddlGenre.SelectedValue  = "";
            ddlRating.SelectedValue = "";
            txtReleaseDate.Text   = "";
            lblFormTitle.Text     = "Add New Movie";
            pnlForm.Visible       = true;
            pnlMessage.Visible    = false;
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
                int id = Convert.ToInt32(hfMovieID.Value);

                if (id == 0)
                {
                    long newId = DatabaseHelper.NextSequenceValue("movie_seq");
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO Movie (MovieID, MovieTitle, Genre, ReleaseDate, Rating) " +
                        "VALUES (:id, :title, :genre, :reldate, :rating)",
                        new[]
                        {
                            DatabaseHelper.ParamInt    ("id",     newId),
                            DatabaseHelper.ParamVarchar("title",  txtMovieTitle.Text.Trim(), 200),
                            DatabaseHelper.ParamVarchar("genre",  ddlGenre.SelectedValue,    100),
                            DatabaseHelper.ParamDate   ("reldate",string.IsNullOrWhiteSpace(txtReleaseDate.Text) ? null : txtReleaseDate.Text),
                            DatabaseHelper.ParamVarchar("rating", ddlRating.SelectedValue,    10)
                        });
                    ShowMessage("Movie added successfully.", "alert-success");
                }
                else
                {
                    DatabaseHelper.ExecuteNonQuery(
                        "UPDATE Movie SET MovieTitle=:title, Genre=:genre, ReleaseDate=:reldate, Rating=:rating " +
                        "WHERE MovieID=:id",
                        new[]
                        {
                            DatabaseHelper.ParamVarchar("title",  txtMovieTitle.Text.Trim(), 200),
                            DatabaseHelper.ParamVarchar("genre",  ddlGenre.SelectedValue,    100),
                            DatabaseHelper.ParamDate   ("reldate",string.IsNullOrWhiteSpace(txtReleaseDate.Text) ? null : txtReleaseDate.Text),
                            DatabaseHelper.ParamVarchar("rating", ddlRating.SelectedValue,    10),
                            DatabaseHelper.ParamInt    ("id",     id)
                        });
                    ShowMessage("Movie updated successfully.", "alert-success");
                }

                pnlForm.Visible = false;
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "alert-danger");
            }
        }

        protected void gvMovies_RowEditing(object sender, GridViewEditEventArgs e)
        {
            int movieId = Convert.ToInt32(gvMovies.DataKeys[e.NewEditIndex].Value);
            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT MovieID, MovieTitle, Genre, ReleaseDate, Rating FROM Movie WHERE MovieID = :id",
                new[] { DatabaseHelper.ParamInt("id", movieId) });

            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                hfMovieID.Value = row["MOVIEID"].ToString();
                txtMovieTitle.Text = row["MOVIETITLE"].ToString();

                // Genre dropdown
                var genre = row["GENRE"]?.ToString() ?? "";
                if (ddlGenre.Items.FindByValue(genre) != null)
                    ddlGenre.SelectedValue = genre;

                // Rating dropdown
                var rating = row["RATING"]?.ToString() ?? "";
                if (ddlRating.Items.FindByValue(rating) != null)
                    ddlRating.SelectedValue = rating;

                // Release date
                if (row["RELEASEDATE"] != DBNull.Value)
                    txtReleaseDate.Text = Convert.ToDateTime(row["RELEASEDATE"]).ToString("yyyy-MM-dd");
                else
                    txtReleaseDate.Text = "";

                lblFormTitle.Text  = "Edit Movie";
                pnlForm.Visible    = true;
                pnlMessage.Visible = false;
            }

            gvMovies.EditIndex = -1;
            BindGrid();
        }

        protected void gvMovies_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int movieId = Convert.ToInt32(gvMovies.DataKeys[e.RowIndex].Value);
            try
            {
                DatabaseHelper.ExecuteNonQuery(
                    "DELETE FROM Movie WHERE MovieID = :id",
                    new[] { DatabaseHelper.ParamInt("id", movieId) });
                ShowMessage("Movie deleted successfully.", "alert-success");
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Cannot delete: " + ex.Message, "alert-danger");
            }
        }

        protected void gvMovies_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvMovies.EditIndex = -1;
            BindGrid();
        }

        private void ShowMessage(string msg, string cssClass)
        {
            lblMessage.Text     = msg;
            lblMessage.CssClass = "alert " + cssClass;
            pnlMessage.Visible  = true;
        }
    }
}
