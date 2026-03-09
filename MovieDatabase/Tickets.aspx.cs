using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace MovieDatabase
{
    public partial class TicketsPage : System.Web.UI.Page
    {
        protected string msgClass = "alert-success";
        protected string msgIcon  = "✅";
        protected string addModalClass  = "";
        protected string editModalClass = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDropdowns();
                LoadTickets();
            }
        }

        private void LoadDropdowns()
        {
            var users = DatabaseHelper.ExecuteQuery("SELECT UserId, FullName + ' (' + Username + ')' AS Label FROM Users ORDER BY FullName");
            ddlUser.DataSource     = users;
            ddlUser.DataTextField  = "Label";
            ddlUser.DataValueField = "UserId";
            ddlUser.DataBind();
            ddlUser.Items.Insert(0, new ListItem("-- Select Customer --", "0"));

            ddlEditUser.DataSource     = users;
            ddlEditUser.DataTextField  = "Label";
            ddlEditUser.DataValueField = "UserId";
            ddlEditUser.DataBind();

            string showSql = @"SELECT s.ShowtimeId,
                                      m.Title + ' | ' + t.TheaterName + ' ' + t.Hall + 
                                      ' | ' + CONVERT(VARCHAR,s.ShowDate,23) + ' ' + CONVERT(VARCHAR,s.ShowTime,8) AS Label
                               FROM Showtimes s
                               JOIN Movies m   ON s.MovieId   = m.MovieId
                               JOIN Theaters t ON s.TheaterId = t.TheaterId
                               WHERE s.AvailableSeats > 0
                               ORDER BY s.ShowDate DESC";
            var shows = DatabaseHelper.ExecuteQuery(showSql);
            ddlShowtime.DataSource     = shows;
            ddlShowtime.DataTextField  = "Label";
            ddlShowtime.DataValueField = "ShowtimeId";
            ddlShowtime.DataBind();
            ddlShowtime.Items.Insert(0, new ListItem("-- Select Showtime --", "0"));

            // Edit dropdown — all showtimes
            string allShowSql = @"SELECT s.ShowtimeId,
                                      m.Title + ' | ' + t.TheaterName + ' ' + t.Hall + 
                                      ' | ' + CONVERT(VARCHAR,s.ShowDate,23) + ' ' + CONVERT(VARCHAR,s.ShowTime,8) AS Label
                               FROM Showtimes s
                               JOIN Movies m   ON s.MovieId   = m.MovieId
                               JOIN Theaters t ON s.TheaterId = t.TheaterId
                               ORDER BY s.ShowDate DESC";
            ddlEditShowtime.DataSource     = DatabaseHelper.ExecuteQuery(allShowSql);
            ddlEditShowtime.DataTextField  = "Label";
            ddlEditShowtime.DataValueField = "ShowtimeId";
            ddlEditShowtime.DataBind();
        }

        private void LoadTickets(string search = "")
        {
            string sql = @"SELECT t.TicketId, u.FullName AS Customer,
                                  m.Title AS Movie, th.TheaterName AS Theater,
                                  s.ShowDate, s.ShowTime, t.SeatNumber,
                                  t.TotalPrice, t.Status, t.BookingDate
                           FROM Tickets t
                           JOIN Users u     ON t.UserId     = u.UserId
                           JOIN Showtimes s ON t.ShowtimeId = s.ShowtimeId
                           JOIN Movies m    ON s.MovieId    = m.MovieId
                           JOIN Theaters th ON s.TheaterId  = th.TheaterId
                           WHERE 1=1 ";
            SqlParameter[] p = null;
            if (!string.IsNullOrWhiteSpace(search))
            {
                sql += " AND (u.FullName LIKE @s OR m.Title LIKE @s OR t.SeatNumber LIKE @s OR t.Status LIKE @s)";
                p = new[] { new SqlParameter("@s", "%" + search + "%") };
            }
            sql += " ORDER BY t.BookingDate DESC";
            gvTickets.DataSource = DatabaseHelper.ExecuteQuery(sql, p);
            gvTickets.DataBind();
        }

        protected string GetStatusBadge(string status)
        {
            if (status == "Confirmed") return "badge-success";
            if (status == "Cancelled") return "badge-danger";
            return "badge-warning";
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e) => LoadTickets(txtSearch.Text);

        protected void gvTickets_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteTicket")
            {
                DatabaseHelper.ExecuteNonQuery("DELETE FROM Tickets WHERE TicketId=@id",
                    new[] { new SqlParameter("@id", id) });
                ShowMessage("Ticket deleted successfully.", true);
                LoadTickets();
            }
            else if (e.CommandName == "EditTicket")
            {
                if (!IsPostBack) LoadDropdowns();
                var dt = DatabaseHelper.ExecuteQuery("SELECT * FROM Tickets WHERE TicketId=@id",
                    new[] { new SqlParameter("@id", id) });
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfEditId.Value                  = id.ToString();
                    ddlEditUser.SelectedValue       = r["UserId"].ToString();
                    ddlEditShowtime.SelectedValue   = r["ShowtimeId"].ToString();
                    txtEditSeat.Text                = r["SeatNumber"].ToString();
                    txtEditTotalPrice.Text          = r["TotalPrice"].ToString();
                    ddlEditStatus.Value             = r["Status"].ToString();
                    editModalClass                  = "show";
                }
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (ddlUser.SelectedValue == "0" || ddlShowtime.SelectedValue == "0" ||
                string.IsNullOrWhiteSpace(txtSeat.Text))
            {
                ShowMessage("Please select customer, showtime, and seat number.", false);
                addModalClass = "show";
                return;
            }

            int showtimeId = Convert.ToInt32(ddlShowtime.SelectedValue);

            // Auto-fetch price if not provided
            decimal price;
            if (!decimal.TryParse(txtTotalPrice.Text, out price))
            {
                var priceResult = DatabaseHelper.ExecuteScalar(
                    "SELECT Price FROM Showtimes WHERE ShowtimeId=@id",
                    new[] { new SqlParameter("@id", showtimeId) });
                price = priceResult != null ? Convert.ToDecimal(priceResult) : 0;
            }

            string sql = @"INSERT INTO Tickets (UserId, ShowtimeId, SeatNumber, TotalPrice, Status)
                           VALUES (@ui, @si, @se, @pr, @st)";
            DatabaseHelper.ExecuteNonQuery(sql, new[]
            {
                new SqlParameter("@ui", Convert.ToInt32(ddlUser.SelectedValue)),
                new SqlParameter("@si", showtimeId),
                new SqlParameter("@se", txtSeat.Text.Trim()),
                new SqlParameter("@pr", price),
                new SqlParameter("@st", ddlStatus.Value)
            });

            // Decrement available seats
            DatabaseHelper.ExecuteNonQuery(
                "UPDATE Showtimes SET AvailableSeats = AvailableSeats - 1 WHERE ShowtimeId=@id",
                new[] { new SqlParameter("@id", showtimeId) });

            txtSeat.Text = txtTotalPrice.Text = "";
            ShowMessage("Ticket booked successfully!", true);
            LoadTickets();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfEditId.Value);
            decimal price;
            decimal.TryParse(txtEditTotalPrice.Text, out price);

            string sql = @"UPDATE Tickets SET UserId=@ui, ShowtimeId=@si, SeatNumber=@se,
                           TotalPrice=@pr, Status=@st WHERE TicketId=@id";
            DatabaseHelper.ExecuteNonQuery(sql, new[]
            {
                new SqlParameter("@ui", Convert.ToInt32(ddlEditUser.SelectedValue)),
                new SqlParameter("@si", Convert.ToInt32(ddlEditShowtime.SelectedValue)),
                new SqlParameter("@se", txtEditSeat.Text.Trim()),
                new SqlParameter("@pr", price),
                new SqlParameter("@st", ddlEditStatus.Value),
                new SqlParameter("@id", id)
            });
            ShowMessage("Ticket updated successfully!", true);
            LoadTickets();
        }

        private void ShowMessage(string msg, bool success)
        {
            pnlMsg.Visible = true;
            lblMsg.Text    = msg;
            msgClass       = success ? "alert-success" : "alert-danger";
            msgIcon        = success ? "✅" : "❌";
        }
    }
}
