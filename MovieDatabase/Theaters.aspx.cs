using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace MovieDatabase
{
    public partial class TheatersPage : System.Web.UI.Page
    {
        protected string msgClass = "alert-success";
        protected string msgIcon  = "✅";
        protected string addModalClass  = "";
        protected string editModalClass = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadTheaters();
        }

        private void LoadTheaters(string search = "")
        {
            string sql = "SELECT * FROM Theaters WHERE 1=1 ";
            SqlParameter[] p = null;
            if (!string.IsNullOrWhiteSpace(search))
            {
                sql += " AND (TheaterName LIKE @s OR City LIKE @s OR Hall LIKE @s)";
                p = new[] { new SqlParameter("@s", "%" + search + "%") };
            }
            sql += " ORDER BY TheaterId DESC";
            gvTheaters.DataSource = DatabaseHelper.ExecuteQuery(sql, p);
            gvTheaters.DataBind();
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e) => LoadTheaters(txtSearch.Text);

        protected void gvTheaters_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteTheater")
            {
                int showCount = Convert.ToInt32(DatabaseHelper.ExecuteScalar(
                    "SELECT COUNT(*) FROM Showtimes WHERE TheaterId=@id",
                    new[] { new SqlParameter("@id", id) }));
                if (showCount > 0)
                {
                    ShowMessage("Cannot delete theater with existing showtimes.", false);
                    return;
                }
                DatabaseHelper.ExecuteNonQuery("DELETE FROM Theaters WHERE TheaterId=@id",
                    new[] { new SqlParameter("@id", id) });
                ShowMessage("Theater deleted successfully.", true);
                LoadTheaters();
            }
            else if (e.CommandName == "EditTheater")
            {
                var dt = DatabaseHelper.ExecuteQuery("SELECT * FROM Theaters WHERE TheaterId=@id",
                    new[] { new SqlParameter("@id", id) });
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfEditId.Value       = id.ToString();
                    txtEditName.Text     = r["TheaterName"].ToString();
                    txtEditCity.Text     = r["City"].ToString();
                    txtEditHall.Text     = r["Hall"].ToString();
                    txtEditCapacity.Text = r["Capacity"].ToString();
                    txtEditAddress.Text  = r["Address"].ToString();
                    txtEditContact.Text  = r["ContactPhone"].ToString();
                    editModalClass       = "show";
                }
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtName.Text) || string.IsNullOrWhiteSpace(txtCity.Text) ||
                string.IsNullOrWhiteSpace(txtHall.Text) || string.IsNullOrWhiteSpace(txtCapacity.Text))
            {
                ShowMessage("Please fill all required fields.", false);
                addModalClass = "show";
                return;
            }
            string sql = @"INSERT INTO Theaters (TheaterName, City, Hall, Capacity, Address, ContactPhone)
                           VALUES (@na, @ci, @ha, @ca, @ad, @co)";
            DatabaseHelper.ExecuteNonQuery(sql, new[]
            {
                new SqlParameter("@na", txtName.Text.Trim()),
                new SqlParameter("@ci", txtCity.Text.Trim()),
                new SqlParameter("@ha", txtHall.Text.Trim()),
                new SqlParameter("@ca", Convert.ToInt32(txtCapacity.Text)),
                new SqlParameter("@ad", txtAddress.Text.Trim()),
                new SqlParameter("@co", txtContact.Text.Trim())
            });
            ClearAdd();
            ShowMessage("Theater added successfully!", true);
            LoadTheaters();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfEditId.Value);
            string sql = @"UPDATE Theaters SET TheaterName=@na, City=@ci, Hall=@ha, Capacity=@ca, Address=@ad, ContactPhone=@co
                           WHERE TheaterId=@id";
            DatabaseHelper.ExecuteNonQuery(sql, new[]
            {
                new SqlParameter("@na", txtEditName.Text.Trim()),
                new SqlParameter("@ci", txtEditCity.Text.Trim()),
                new SqlParameter("@ha", txtEditHall.Text.Trim()),
                new SqlParameter("@ca", Convert.ToInt32(txtEditCapacity.Text)),
                new SqlParameter("@ad", txtEditAddress.Text.Trim()),
                new SqlParameter("@co", txtEditContact.Text.Trim()),
                new SqlParameter("@id", id)
            });
            ShowMessage("Theater updated successfully!", true);
            LoadTheaters();
        }

        private void ClearAdd()
        {
            txtName.Text = txtCity.Text = txtHall.Text =
            txtCapacity.Text = txtAddress.Text = txtContact.Text = "";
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
