using System;
using System.Data;
using System.Web.UI.WebControls;

namespace MovieDatabase
{
    public partial class DefaultPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadDashboard();
        }

        private void LoadDashboard()
        {
            lblUsers.Text     = DatabaseHelper.ExecuteScalar("SELECT COUNT(*) FROM Users")?.ToString() ?? "0";
            lblTheaters.Text  = DatabaseHelper.ExecuteScalar("SELECT COUNT(*) FROM Theaters")?.ToString() ?? "0";
            lblMovies.Text    = DatabaseHelper.ExecuteScalar("SELECT COUNT(*) FROM Movies")?.ToString() ?? "0";
            lblShowtimes.Text = DatabaseHelper.ExecuteScalar("SELECT COUNT(*) FROM Showtimes")?.ToString() ?? "0";
            lblTickets.Text   = DatabaseHelper.ExecuteScalar("SELECT COUNT(*) FROM Tickets")?.ToString() ?? "0";

            string sql = @"SELECT TOP 10 t.TicketId,
                              u.FullName AS Customer,
                              m.Title    AS Movie,
                              s.ShowDate,
                              t.SeatNumber,
                              t.TotalPrice,
                              t.Status
                           FROM Tickets t
                           JOIN Users u       ON t.UserId     = u.UserId
                           JOIN Showtimes s   ON t.ShowtimeId = s.ShowtimeId
                           JOIN Movies m      ON s.MovieId    = m.MovieId
                           ORDER BY t.BookingDate DESC";
            gvRecentTickets.DataSource = DatabaseHelper.ExecuteQuery(sql);
            gvRecentTickets.DataBind();
        }
    }
}
