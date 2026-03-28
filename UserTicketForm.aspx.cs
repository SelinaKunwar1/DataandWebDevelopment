using System;
using System.Data;
using System.Web.UI;

namespace CinemaBookingSystem
{
    public partial class UserTicketForm : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            (Master as SiteMaster)?.SetPageTitle("User Ticket History");
            if (!IsPostBack)
                LoadUsers();
        }

        private void LoadUsers()
        {
            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT UserID, UserName || ' (ID: ' || UserID || ')' AS DisplayName " +
                "FROM \"User\" ORDER BY UserName");
            ddlUser.DataSource     = dt;
            ddlUser.DataTextField  = "DISPLAYNAME";
            ddlUser.DataValueField = "USERID";
            ddlUser.DataBind();
        }

        protected void ddlUser_SelectedIndexChanged(object sender, EventArgs e)
        {
            RunSearch();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            RunSearch();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlUser.SelectedIndex = 0;
            pnlUserInfo.Visible = false;
            pnlResults.Visible  = false;
            pnlSummary.Visible  = false;
            pnlEmpty.Visible    = true;
        }

        private void RunSearch()
        {
            if (string.IsNullOrEmpty(ddlUser.SelectedValue))
            {
                pnlUserInfo.Visible = false;
                pnlResults.Visible  = false;
                pnlEmpty.Visible    = true;
                return;
            }

            int userId = Convert.ToInt32(ddlUser.SelectedValue);

            // ---- Load user details ----
            var user = DatabaseHelper.ExecuteQuery(
                "SELECT UserID, UserName, Phone, Email, Age " +
                "FROM \"User\" WHERE UserID = :p_user_id",
                new[] { DatabaseHelper.ParamInt("p_user_id", userId) });

            if (user.Rows.Count > 0)
            {
                var r = user.Rows[0];
                lblUID.Text    = r["USERID"].ToString();
                lblUName.Text  = r["USERNAME"].ToString();
                lblUEmail.Text = r["EMAIL"].ToString();
                lblUPhone.Text = r["PHONE"].ToString();
                lblUAge.Text   = r["AGE"].ToString();
                pnlUserInfo.Visible = true;
            }

            // ---- Load ticket history (last 6 months) ----
            var tickets = DatabaseHelper.ExecuteQuery(
                "SELECT t.TicketNumber, " +
                "       m.MovieTitle, " +
                "       th.TheaterName, " +
                "       h.HallName, " +
                "       s.ShowDate, " +
                "       s.ShowTime, " +
                "       se.SeatRow || se.SeatNumber AS SeatInfo, " +
                "       p.BasePrice, " +
                "       ub.BookingTime, " +
                "       ub.PaymentStatus, " +
                "       t.TicketStatus " +
                "FROM User_Booking ub " +
                "JOIN Ticket t     ON ub.BookingID  = t.BookingID " +
                "JOIN Seat se      ON t.SeatID      = se.SeatID " +
                "JOIN Pricing p    ON t.PriceID     = p.PriceID " +
                "JOIN Show s       ON ub.ShowID     = s.ShowID " +
                "JOIN Movie m      ON s.MovieID     = m.MovieID " +
                "JOIN Hall h       ON s.HallID      = h.HallID " +
                "JOIN Theater th   ON h.TheaterID   = th.TheaterID " +
                "WHERE ub.UserID = :p_user_id " +
                "  AND ub.BookingTime >= ADD_MONTHS(SYSDATE, -6) " +
                "ORDER BY ub.BookingTime DESC",
                new[] { DatabaseHelper.ParamInt("p_user_id", userId) });

            gvTickets.DataSource = tickets;
            gvTickets.DataBind();
            lblTicketCount.Text = $"{tickets.Rows.Count} ticket(s) found";

            // Summary calculations
            decimal totalSpent = 0;
            int paidCount = 0, cancelledCount = 0;
            foreach (DataRow row in tickets.Rows)
            {
                string pay = row["PAYMENTSTATUS"]?.ToString().ToUpper();
                string tkt = row["TICKETSTATUS"]?.ToString().ToUpper();
                if (pay == "PAID")
                {
                    totalSpent += Convert.ToDecimal(row["BASEPRICE"] == DBNull.Value ? 0 : row["BASEPRICE"]);
                    paidCount++;
                }
                if (tkt == "CANCELLED") cancelledCount++;
            }

            lblTotalSpent.Text      = totalSpent.ToString("N2");
            lblPaidCount.Text       = paidCount.ToString();
            lblCancelledCount.Text  = cancelledCount.ToString();
            pnlSummary.Visible      = (tickets.Rows.Count > 0);
            pnlResults.Visible      = true;
            pnlEmpty.Visible        = false;
        }

        // ---- Badge helpers used from ASPX ----
        protected string GetPaymentBadge(string status)
        {
            if (string.IsNullOrEmpty(status)) return "";
            string css = status.ToUpper() switch
            {
                "PAID"     => "badge-success",
                "PENDING"  => "badge-warning",
                "FAILED"   => "badge-danger",
                "REFUNDED" => "badge-info",
                _          => "badge-secondary"
            };
            return $"<span class='badge {css}'>{status}</span>";
        }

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
    }
}
