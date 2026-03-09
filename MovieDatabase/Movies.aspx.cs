using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace MovieDatabase
{
    public partial class MoviesPage : System.Web.UI.Page
    {
        protected string msgClass = "alert-success";
        protected string msgIcon  = "✅";
        protected string addModalClass  = "";
        protected string editModalClass = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadMovies();
        }

        private void LoadMovies(string search = "")
        {
            string sql = "SELECT * FROM Movies WHERE 1=1 ";
            SqlParameter[] p = null;
            if (!string.IsNullOrWhiteSpace(search))
            {
                sql += " AND (Title LIKE @s OR Genre LIKE @s OR Director LIKE @s OR Language LIKE @s)";
                p = new[] { new SqlParameter("@s", "%" + search + "%") };
            }
            sql += " ORDER BY MovieId DESC";
            gvMovies.DataSource = DatabaseHelper.ExecuteQuery(sql, p);
            gvMovies.DataBind();
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e) => LoadMovies(txtSearch.Text);

        protected void gvMovies_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteMovie")
            {
                DatabaseHelper.ExecuteNonQuery("DELETE FROM Movies WHERE MovieId=@id",
                    new[] { new SqlParameter("@id", id) });
                ShowMessage("Movie deleted successfully.", true);
                LoadMovies();
            }
            else if (e.CommandName == "EditMovie")
            {
                var dt = DatabaseHelper.ExecuteQuery("SELECT * FROM Movies WHERE MovieId=@id",
                    new[] { new SqlParameter("@id", id) });
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfEditId.Value          = id.ToString();
                    txtEditTitle.Text       = r["Title"].ToString();
                    ddlEditGenre.Value      = r["Genre"].ToString();
                    txtEditDirector.Text    = r["Director"].ToString();
                    txtEditDuration.Text    = r["Duration"].ToString();
                    ddlEditRating.Value     = r["Rating"].ToString();
                    txtEditLanguage.Text    = r["Language"].ToString();
                    txtEditDescription.Text = r["Description"].ToString();
                    if (r["ReleaseDate"] != DBNull.Value)
                        txtEditReleaseDate.Text = Convert.ToDateTime(r["ReleaseDate"]).ToString("yyyy-MM-dd");
                    editModalClass = "show";
                }
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtTitle.Text))
            {
                ShowMessage("Movie title is required.", false);
                addModalClass = "show";
                return;
            }
            string sql = @"INSERT INTO Movies (Title, Genre, Director, Duration, Rating, ReleaseDate, Language, Description)
                           VALUES (@ti, @ge, @di, @du, @ra, @rd, @la, @de)";
            DatabaseHelper.ExecuteNonQuery(sql, new[]
            {
                new SqlParameter("@ti", txtTitle.Text.Trim()),
                new SqlParameter("@ge", ddlGenre.Value),
                new SqlParameter("@di", txtDirector.Text.Trim()),
                new SqlParameter("@du", string.IsNullOrWhiteSpace(txtDuration.Text) ? (object)DBNull.Value : Convert.ToInt32(txtDuration.Text)),
                new SqlParameter("@ra", ddlRating.Value),
                new SqlParameter("@rd", string.IsNullOrWhiteSpace(txtReleaseDate.Text) ? (object)DBNull.Value : Convert.ToDateTime(txtReleaseDate.Text)),
                new SqlParameter("@la", string.IsNullOrWhiteSpace(txtLanguage.Text) ? "English" : txtLanguage.Text.Trim()),
                new SqlParameter("@de", txtDescription.Text.Trim())
            });
            ClearAdd();
            ShowMessage("Movie added successfully!", true);
            LoadMovies();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfEditId.Value);
            string sql = @"UPDATE Movies SET Title=@ti, Genre=@ge, Director=@di, Duration=@du,
                           Rating=@ra, ReleaseDate=@rd, Language=@la, Description=@de
                           WHERE MovieId=@id";
            DatabaseHelper.ExecuteNonQuery(sql, new[]
            {
                new SqlParameter("@ti", txtEditTitle.Text.Trim()),
                new SqlParameter("@ge", ddlEditGenre.Value),
                new SqlParameter("@di", txtEditDirector.Text.Trim()),
                new SqlParameter("@du", string.IsNullOrWhiteSpace(txtEditDuration.Text) ? (object)DBNull.Value : Convert.ToInt32(txtEditDuration.Text)),
                new SqlParameter("@ra", ddlEditRating.Value),
                new SqlParameter("@rd", string.IsNullOrWhiteSpace(txtEditReleaseDate.Text) ? (object)DBNull.Value : Convert.ToDateTime(txtEditReleaseDate.Text)),
                new SqlParameter("@la", string.IsNullOrWhiteSpace(txtEditLanguage.Text) ? "English" : txtEditLanguage.Text.Trim()),
                new SqlParameter("@de", txtEditDescription.Text.Trim()),
                new SqlParameter("@id", id)
            });
            ShowMessage("Movie updated successfully!", true);
            LoadMovies();
        }

        private void ClearAdd()
        {
            txtTitle.Text = txtDirector.Text = txtDuration.Text =
            txtReleaseDate.Text = txtLanguage.Text = txtDescription.Text = "";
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
