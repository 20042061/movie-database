using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace MovieDatabase
{
    public partial class ShowtimesPage : System.Web.UI.Page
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
                LoadShowtimes();
            }
        }

        private void LoadDropdowns()
        {
            var movies = DatabaseHelper.ExecuteQuery("SELECT MovieId, Title FROM Movies ORDER BY Title");
            ddlMovie.DataSource     = movies;
            ddlMovie.DataTextField  = "Title";
            ddlMovie.DataValueField = "MovieId";
            ddlMovie.DataBind();
            ddlMovie.Items.Insert(0, new ListItem("-- Select Movie --", "0"));

            ddlEditMovie.DataSource     = movies;
            ddlEditMovie.DataTextField  = "Title";
            ddlEditMovie.DataValueField = "MovieId";
            ddlEditMovie.DataBind();

            var theaters = DatabaseHelper.ExecuteQuery("SELECT TheaterId, TheaterName + ' - ' + City + ' (' + Hall + ')' AS Label FROM Theaters ORDER BY TheaterName");
            ddlTheater.DataSource     = theaters;
            ddlTheater.DataTextField  = "Label";
            ddlTheater.DataValueField = "TheaterId";
            ddlTheater.DataBind();
            ddlTheater.Items.Insert(0, new ListItem("-- Select Theater --", "0"));

            ddlEditTheater.DataSource     = theaters;
            ddlEditTheater.DataTextField  = "Label";
            ddlEditTheater.DataValueField = "TheaterId";
            ddlEditTheater.DataBind();
        }

        private void LoadShowtimes(string search = "")
        {
            string sql = @"SELECT s.ShowtimeId, m.Title AS MovieTitle, t.TheaterName, t.City, t.Hall,
                                  s.ShowDate, s.ShowTime, s.AvailableSeats, s.Price
                           FROM Showtimes s
                           JOIN Movies m   ON s.MovieId   = m.MovieId
                           JOIN Theaters t ON s.TheaterId = t.TheaterId
                           WHERE 1=1 ";
            SqlParameter[] p = null;
            if (!string.IsNullOrWhiteSpace(search))
            {
                sql += " AND (m.Title LIKE @s OR t.TheaterName LIKE @s OR t.City LIKE @s)";
                p = new[] { new SqlParameter("@s", "%" + search + "%") };
            }
            sql += " ORDER BY s.ShowDate DESC, s.ShowTime";
            gvShowtimes.DataSource = DatabaseHelper.ExecuteQuery(sql, p);
            gvShowtimes.DataBind();
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e) => LoadShowtimes(txtSearch.Text);

        protected void gvShowtimes_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteShow")
            {
                int ticketCount = Convert.ToInt32(DatabaseHelper.ExecuteScalar(
                    "SELECT COUNT(*) FROM Tickets WHERE ShowtimeId=@id",
                    new[] { new SqlParameter("@id", id) }));
                if (ticketCount > 0)
                {
                    ShowMessage("Cannot delete showtime with booked tickets.", false);
                    return;
                }
                DatabaseHelper.ExecuteNonQuery("DELETE FROM Showtimes WHERE ShowtimeId=@id",
                    new[] { new SqlParameter("@id", id) });
                ShowMessage("Showtime deleted successfully.", true);
                LoadShowtimes();
            }
            else if (e.CommandName == "EditShow")
            {
                if (!IsPostBack) LoadDropdowns();
                var dt = DatabaseHelper.ExecuteQuery("SELECT * FROM Showtimes WHERE ShowtimeId=@id",
                    new[] { new SqlParameter("@id", id) });
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfEditId.Value                 = id.ToString();
                    ddlEditMovie.SelectedValue     = r["MovieId"].ToString();
                    ddlEditTheater.SelectedValue   = r["TheaterId"].ToString();
                    txtEditShowDate.Text           = Convert.ToDateTime(r["ShowDate"]).ToString("yyyy-MM-dd");
                    txtEditShowTime.Text           = r["ShowTime"].ToString().Substring(0, 5);
                    txtEditSeats.Text              = r["AvailableSeats"].ToString();
                    txtEditPrice.Text              = r["Price"].ToString();
                    editModalClass                 = "show";
                }
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (ddlMovie.SelectedValue == "0" || ddlTheater.SelectedValue == "0" ||
                string.IsNullOrWhiteSpace(txtShowDate.Text) || string.IsNullOrWhiteSpace(txtShowTime.Text) ||
                string.IsNullOrWhiteSpace(txtSeats.Text) || string.IsNullOrWhiteSpace(txtPrice.Text))
            {
                ShowMessage("Please fill all required fields.", false);
                addModalClass = "show";
                return;
            }
            string sql = @"INSERT INTO Showtimes (MovieId, TheaterId, ShowDate, ShowTime, AvailableSeats, Price)
                           VALUES (@mi, @ti, @sd, @st, @se, @pr)";
            DatabaseHelper.ExecuteNonQuery(sql, new[]
            {
                new SqlParameter("@mi", Convert.ToInt32(ddlMovie.SelectedValue)),
                new SqlParameter("@ti", Convert.ToInt32(ddlTheater.SelectedValue)),
                new SqlParameter("@sd", Convert.ToDateTime(txtShowDate.Text)),
                new SqlParameter("@st", txtShowTime.Text),
                new SqlParameter("@se", Convert.ToInt32(txtSeats.Text)),
                new SqlParameter("@pr", Convert.ToDecimal(txtPrice.Text))
            });
            txtShowDate.Text = txtShowTime.Text = txtSeats.Text = txtPrice.Text = "";
            ShowMessage("Showtime added successfully!", true);
            LoadShowtimes();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfEditId.Value);
            string sql = @"UPDATE Showtimes SET MovieId=@mi, TheaterId=@ti, ShowDate=@sd,
                           ShowTime=@st, AvailableSeats=@se, Price=@pr WHERE ShowtimeId=@id";
            DatabaseHelper.ExecuteNonQuery(sql, new[]
            {
                new SqlParameter("@mi", Convert.ToInt32(ddlEditMovie.SelectedValue)),
                new SqlParameter("@ti", Convert.ToInt32(ddlEditTheater.SelectedValue)),
                new SqlParameter("@sd", Convert.ToDateTime(txtEditShowDate.Text)),
                new SqlParameter("@st", txtEditShowTime.Text),
                new SqlParameter("@se", Convert.ToInt32(txtEditSeats.Text)),
                new SqlParameter("@pr", Convert.ToDecimal(txtEditPrice.Text)),
                new SqlParameter("@id", id)
            });
            ShowMessage("Showtime updated successfully!", true);
            LoadShowtimes();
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
