using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CinemaBookingSystem
{
    public partial class TicketDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            (Master as SiteMaster)?.SetPageTitle("Tickets");
            if (!IsPostBack)
            {
                LoadDropDowns();
                BindGrid();
            }
        }

        private void LoadDropDowns()
        {
            // Bookings — show booking ID + user name + movie for context
            var bookings = DatabaseHelper.ExecuteQuery(
                "SELECT ub.BookingID, " +
                "  'Booking #' || ub.BookingID || ' | ' || u.UserName || ' | ' || m.MovieTitle AS BookingDisplay " +
                "FROM User_Booking ub " +
                "JOIN \"User\" u ON ub.UserID = u.UserID " +
                "JOIN Show s    ON ub.ShowID  = s.ShowID " +
                "JOIN Movie m   ON s.MovieID  = m.MovieID " +
                "ORDER BY ub.BookingID DESC");
            ddlBooking.DataSource     = bookings;
            ddlBooking.DataTextField  = "BOOKINGDISPLAY";
            ddlBooking.DataValueField = "BOOKINGID";
            ddlBooking.DataBind();

            // Seats
            var seats = DatabaseHelper.ExecuteQuery(
                "SELECT se.SeatID, " +
                "  'Row ' || se.SeatRow || se.SeatNumber || ' (' || se.SeatType || ') — ' || h.HallName AS SeatDisplay " +
                "FROM Seat se JOIN Hall h ON se.HallID = h.HallID " +
                "ORDER BY h.HallName, se.SeatRow, se.SeatNumber");
            ddlSeat.DataSource     = seats;
            ddlSeat.DataTextField  = "SEATDISPLAY";
            ddlSeat.DataValueField = "SEATID";
            ddlSeat.DataBind();

            // Pricing
            var pricing = DatabaseHelper.ExecuteQuery(
                "SELECT PriceID, " +
                "  '$' || TO_CHAR(BasePrice,'FM990.00') || " +
                "  CASE WHEN IsHoliday=1 THEN ' (Holiday)' ELSE '' END || " +
                "  CASE WHEN IsRelease=1 THEN ' (Release)' ELSE '' END AS PriceDisplay " +
                "FROM Pricing ORDER BY BasePrice");
            ddlPricing.DataSource     = pricing;
            ddlPricing.DataTextField  = "PRICEDISPLAY";
            ddlPricing.DataValueField = "PRICEID";
            ddlPricing.DataBind();
        }

        private void BindGrid()
        {
            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT t.TicketID, t.TicketNumber, t.TicketStatus, " +
                "       u.UserName, m.MovieTitle, " +
                "       se.SeatRow || se.SeatNumber AS SeatInfo, " +
                "       p.BasePrice " +
                "FROM Ticket t " +
                "JOIN User_Booking ub ON t.BookingID = ub.BookingID " +
                "JOIN \"User\" u       ON ub.UserID   = u.UserID " +
                "JOIN Show s          ON ub.ShowID   = s.ShowID " +
                "JOIN Movie m         ON s.MovieID   = m.MovieID " +
                "JOIN Seat se         ON t.SeatID    = se.SeatID " +
                "JOIN Pricing p       ON t.PriceID   = p.PriceID " +
                "ORDER BY t.TicketID DESC");
            gvTickets.DataSource = dt;
            gvTickets.DataBind();
            lblCount.Text = dt.Rows.Count.ToString();
        }

        protected void btnShowForm_Click(object sender, EventArgs e)
        {
            hfTicketID.Value             = "0";
            txtTicketNumber.Text         = "TKT-" + DateTime.Now.ToString("yyyy") + "-" + new Random().Next(1000, 9999);
            ddlTicketStatus.SelectedValue= "ACTIVE";
            if (ddlBooking.Items.Count > 0) ddlBooking.SelectedIndex = 0;
            if (ddlSeat.Items.Count > 0)    ddlSeat.SelectedIndex    = 0;
            if (ddlPricing.Items.Count > 0) ddlPricing.SelectedIndex = 0;
            lblFormTitle.Text  = "Add New Ticket";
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
                int id = Convert.ToInt32(hfTicketID.Value);

                if (id == 0)
                {
                    long newId = DatabaseHelper.NextSequenceValue("ticket_seq");
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO Ticket (TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID) " +
                        "VALUES (:id, :tnum, :tstatus, :seatid, :priceid, :bookingid)",
                        new[]
                        {
                            DatabaseHelper.ParamInt    ("id",        newId),
                            DatabaseHelper.ParamVarchar("tnum",      txtTicketNumber.Text.Trim(), 50),
                            DatabaseHelper.ParamVarchar("tstatus",   ddlTicketStatus.SelectedValue, 50),
                            DatabaseHelper.ParamInt    ("seatid",    ddlSeat.SelectedValue),
                            DatabaseHelper.ParamInt    ("priceid",   ddlPricing.SelectedValue),
                            DatabaseHelper.ParamInt    ("bookingid", ddlBooking.SelectedValue)
                        });
                    ShowMessage("Ticket added successfully.", "alert-success");
                }
                else
                {
                    DatabaseHelper.ExecuteNonQuery(
                        "UPDATE Ticket SET TicketNumber=:tnum, TicketStatus=:tstatus, " +
                        "SeatID=:seatid, PriceID=:priceid, BookingID=:bookingid WHERE TicketID=:id",
                        new[]
                        {
                            DatabaseHelper.ParamVarchar("tnum",      txtTicketNumber.Text.Trim(), 50),
                            DatabaseHelper.ParamVarchar("tstatus",   ddlTicketStatus.SelectedValue, 50),
                            DatabaseHelper.ParamInt    ("seatid",    ddlSeat.SelectedValue),
                            DatabaseHelper.ParamInt    ("priceid",   ddlPricing.SelectedValue),
                            DatabaseHelper.ParamInt    ("bookingid", ddlBooking.SelectedValue),
                            DatabaseHelper.ParamInt    ("id",        id)
                        });
                    ShowMessage("Ticket updated successfully.", "alert-success");
                }

                pnlForm.Visible = false;
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "alert-danger");
            }
        }

        protected void gvTickets_RowEditing(object sender, GridViewEditEventArgs e)
        {
            int ticketId = Convert.ToInt32(gvTickets.DataKeys[e.NewEditIndex].Value);
            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID " +
                "FROM Ticket WHERE TicketID = :id",
                new[] { DatabaseHelper.ParamInt("id", ticketId) });

            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                hfTicketID.Value = row["TICKETID"].ToString();
                txtTicketNumber.Text = row["TICKETNUMBER"].ToString();
                SetDropDown(ddlTicketStatus, row["TICKETSTATUS"]?.ToString());
                SetDropDown(ddlSeat,    row["SEATID"]?.ToString());
                SetDropDown(ddlPricing, row["PRICEID"]?.ToString());
                SetDropDown(ddlBooking, row["BOOKINGID"]?.ToString());
                lblFormTitle.Text  = "Edit Ticket";
                pnlForm.Visible    = true;
                pnlMessage.Visible = false;
            }

            gvTickets.EditIndex = -1;
            BindGrid();
        }

        protected void gvTickets_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int ticketId = Convert.ToInt32(gvTickets.DataKeys[e.RowIndex].Value);
            try
            {
                DatabaseHelper.ExecuteNonQuery(
                    "DELETE FROM Ticket WHERE TicketID = :id",
                    new[] { DatabaseHelper.ParamInt("id", ticketId) });
                ShowMessage("Ticket deleted.", "alert-success");
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Cannot delete: " + ex.Message, "alert-danger");
            }
        }

        protected void gvTickets_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvTickets.EditIndex = -1;
            BindGrid();
        }

        // ---- Helpers --------------------------------------------------------
        protected string GetTicketBadge(string status)
        {
            if (string.IsNullOrEmpty(status)) return "";
            string css = status.ToUpper() switch
            {
                "ACTIVE"    => "badge-success",
                "USED"      => "badge-secondary",
                "CANCELLED" => "badge-danger",
                _           => "badge-info"
            };
            return $"<span class='badge {css}'>{status}</span>";
        }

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
