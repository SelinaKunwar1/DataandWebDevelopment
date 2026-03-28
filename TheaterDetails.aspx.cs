using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CinemaBookingSystem
{
    public partial class TheaterDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            (Master as SiteMaster)?.SetPageTitle("Theaters");
            if (!IsPostBack)
                BindGrid();
        }

        private void BindGrid()
        {
            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT TheaterID, TheaterName, TheaterLocation, TheaterEmail, TotalHalls " +
                "FROM Theater ORDER BY TheaterID");
            gvTheaters.DataSource = dt;
            gvTheaters.DataBind();
            lblCount.Text = dt.Rows.Count.ToString();
        }

        protected void btnShowForm_Click(object sender, EventArgs e)
        {
            hfTheaterID.Value     = "0";
            txtTheaterName.Text   = "";
            txtLocation.Text      = "";
            txtTheaterEmail.Text  = "";
            txtTotalHalls.Text    = "";
            lblFormTitle.Text     = "Add New Theater";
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
                int id = Convert.ToInt32(hfTheaterID.Value);
                int halls = string.IsNullOrWhiteSpace(txtTotalHalls.Text) ? 0 : Convert.ToInt32(txtTotalHalls.Text);

                if (id == 0)
                {
                    long newId = DatabaseHelper.NextSequenceValue("theater_seq");
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO Theater (TheaterID, TheaterName, TheaterLocation, TheaterEmail, TotalHalls) " +
                        "VALUES (:id, :name, :loc, :email, :halls)",
                        new[]
                        {
                            DatabaseHelper.ParamInt    ("id",    newId),
                            DatabaseHelper.ParamVarchar("name",  txtTheaterName.Text.Trim(), 200),
                            DatabaseHelper.ParamVarchar("loc",   txtLocation.Text.Trim(),    500),
                            DatabaseHelper.ParamVarchar("email", txtTheaterEmail.Text.Trim(),150),
                            DatabaseHelper.ParamInt    ("halls", halls)
                        });
                    ShowMessage("Theater added successfully.", "alert-success");
                }
                else
                {
                    DatabaseHelper.ExecuteNonQuery(
                        "UPDATE Theater SET TheaterName=:name, TheaterLocation=:loc, " +
                        "TheaterEmail=:email, TotalHalls=:halls WHERE TheaterID=:id",
                        new[]
                        {
                            DatabaseHelper.ParamVarchar("name",  txtTheaterName.Text.Trim(), 200),
                            DatabaseHelper.ParamVarchar("loc",   txtLocation.Text.Trim(),    500),
                            DatabaseHelper.ParamVarchar("email", txtTheaterEmail.Text.Trim(),150),
                            DatabaseHelper.ParamInt    ("halls", halls),
                            DatabaseHelper.ParamInt    ("id",    id)
                        });
                    ShowMessage("Theater updated successfully.", "alert-success");
                }

                pnlForm.Visible = false;
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "alert-danger");
            }
        }

        protected void gvTheaters_RowEditing(object sender, GridViewEditEventArgs e)
        {
            int theaterId = Convert.ToInt32(gvTheaters.DataKeys[e.NewEditIndex].Value);
            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT TheaterID, TheaterName, TheaterLocation, TheaterEmail, TotalHalls " +
                "FROM Theater WHERE TheaterID = :id",
                new[] { DatabaseHelper.ParamInt("id", theaterId) });

            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                hfTheaterID.Value    = row["THEATERID"].ToString();
                txtTheaterName.Text  = row["THEATERNAME"].ToString();
                txtLocation.Text     = row["THEATERLOCATION"].ToString();
                txtTheaterEmail.Text = row["THEATEREMAIL"].ToString();
                txtTotalHalls.Text   = row["TOTALHALLS"].ToString();
                lblFormTitle.Text    = "Edit Theater";
                pnlForm.Visible      = true;
                pnlMessage.Visible   = false;
            }

            gvTheaters.EditIndex = -1;
            BindGrid();
        }

        protected void gvTheaters_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int theaterId = Convert.ToInt32(gvTheaters.DataKeys[e.RowIndex].Value);
            try
            {
                DatabaseHelper.ExecuteNonQuery(
                    "DELETE FROM Theater WHERE TheaterID = :id",
                    new[] { DatabaseHelper.ParamInt("id", theaterId) });
                ShowMessage("Theater deleted successfully.", "alert-success");
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Cannot delete: " + ex.Message, "alert-danger");
            }
        }

        protected void gvTheaters_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvTheaters.EditIndex = -1;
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
