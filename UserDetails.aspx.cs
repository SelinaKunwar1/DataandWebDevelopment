using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace CinemaBookingSystem
{
    public partial class UserDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            (Master as SiteMaster)?.SetPageTitle("Users");
            if (!IsPostBack)
                BindGrid();
        }

        private void BindGrid()
        {
            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT UserID, UserName, Phone, Email, Age FROM \"User\" ORDER BY UserID");
            gvUsers.DataSource = dt;
            gvUsers.DataBind();
            lblCount.Text = dt.Rows.Count.ToString();
        }

        // ---- Show / Hide form -----------------------------------------------

        protected void btnShowForm_Click(object sender, EventArgs e)
        {
            hfUserID.Value = "0";
            txtUserName.Text = "";
            txtPhone.Text    = "";
            txtEmail.Text    = "";
            txtAge.Text      = "";
            lblFormTitle.Text = "Add New User";
            pnlForm.Visible    = true;
            pnlMessage.Visible = false;
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            pnlForm.Visible = false;
        }

        // ---- Save (Insert or Update) ----------------------------------------

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                int id = Convert.ToInt32(hfUserID.Value);

                if (id == 0)
                {
                    // INSERT
                    long newId = DatabaseHelper.NextSequenceValue("user_seq");
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO \"User\" (UserID, UserName, Phone, Email, Age) " +
                        "VALUES (:id, :name, :phone, :email, :age)",
                        new[]
                        {
                            DatabaseHelper.ParamInt    ("id",    newId),
                            DatabaseHelper.ParamVarchar("name",  txtUserName.Text.Trim(), 100),
                            DatabaseHelper.ParamVarchar("phone", txtPhone.Text.Trim(),     20),
                            DatabaseHelper.ParamVarchar("email", txtEmail.Text.Trim(),    150),
                            DatabaseHelper.ParamInt    ("age",   string.IsNullOrWhiteSpace(txtAge.Text) ? (object)DBNull.Value : txtAge.Text.Trim())
                        });
                    ShowMessage("User added successfully.", "alert-success");
                }
                else
                {
                    // UPDATE
                    DatabaseHelper.ExecuteNonQuery(
                        "UPDATE \"User\" SET UserName=:name, Phone=:phone, Email=:email, Age=:age " +
                        "WHERE UserID=:id",
                        new[]
                        {
                            DatabaseHelper.ParamVarchar("name",  txtUserName.Text.Trim(), 100),
                            DatabaseHelper.ParamVarchar("phone", txtPhone.Text.Trim(),     20),
                            DatabaseHelper.ParamVarchar("email", txtEmail.Text.Trim(),    150),
                            DatabaseHelper.ParamInt    ("age",   string.IsNullOrWhiteSpace(txtAge.Text) ? (object)DBNull.Value : txtAge.Text.Trim()),
                            DatabaseHelper.ParamInt    ("id",    id)
                        });
                    ShowMessage("User updated successfully.", "alert-success");
                }

                pnlForm.Visible = false;
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "alert-danger");
            }
        }

        // ---- GridView events ------------------------------------------------

        protected void gvUsers_RowEditing(object sender, GridViewEditEventArgs e)
        {
            int userId = Convert.ToInt32(gvUsers.DataKeys[e.NewEditIndex].Value);
            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT UserID, UserName, Phone, Email, Age FROM \"User\" WHERE UserID = :id",
                new[] { DatabaseHelper.ParamInt("id", userId) });

            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                hfUserID.Value    = row["USERID"].ToString();
                txtUserName.Text  = row["USERNAME"].ToString();
                txtPhone.Text     = row["PHONE"].ToString();
                txtEmail.Text     = row["EMAIL"].ToString();
                txtAge.Text       = row["AGE"].ToString();
                lblFormTitle.Text = "Edit User";
                pnlForm.Visible   = true;
                pnlMessage.Visible = false;
            }

            gvUsers.EditIndex = -1;
            BindGrid();
        }

        protected void gvUsers_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int userId = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);
            try
            {
                DatabaseHelper.ExecuteNonQuery(
                    "DELETE FROM \"User\" WHERE UserID = :id",
                    new[] { DatabaseHelper.ParamInt("id", userId) });
                ShowMessage("User deleted successfully.", "alert-success");
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Cannot delete: " + ex.Message, "alert-danger");
            }
        }

        protected void gvUsers_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvUsers.EditIndex = -1;
            BindGrid();
        }

        // ---- Helper ---------------------------------------------------------
        private void ShowMessage(string msg, string cssClass)
        {
            lblMessage.Text      = msg;
            lblMessage.CssClass  = "alert " + cssClass;
            pnlMessage.Visible   = true;
        }
    }
}
