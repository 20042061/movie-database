using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace MovieDatabase
{
    public partial class UsersPage : System.Web.UI.Page
    {
        protected string msgClass = "alert-success";
        protected string msgIcon  = "✅";
        protected string addModalClass  = "";
        protected string editModalClass = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadUsers();
        }

        private void LoadUsers(string search = "")
        {
            string sql = @"SELECT UserId, FullName, Email, Phone, Username, Role 
                           FROM Users WHERE 1=1 ";
            SqlParameter[] p = null;
            if (!string.IsNullOrWhiteSpace(search))
            {
                sql += " AND (FullName LIKE @s OR Email LIKE @s OR Username LIKE @s OR Role LIKE @s)";
                p = new[] { new SqlParameter("@s", "%" + search + "%") };
            }
            sql += " ORDER BY UserId DESC";
            gvUsers.DataSource = DatabaseHelper.ExecuteQuery(sql, p);
            gvUsers.DataBind();
        }

        protected string GetRoleBadge(string role)
        {
            if (role == "Admin")    return "badge-danger";
            if (role == "Staff")    return "badge-warning";
            return "badge-primary";
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadUsers(txtSearch.Text);
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteUser")
            {
                // Check if user has tickets first
                int ticketCount = Convert.ToInt32(
                    DatabaseHelper.ExecuteScalar("SELECT COUNT(*) FROM Tickets WHERE UserId=@id",
                    new[] { new SqlParameter("@id", id) }));
                if (ticketCount > 0)
                {
                    ShowMessage("Cannot delete user with existing tickets. Remove tickets first.", false);
                    return;
                }
                DatabaseHelper.ExecuteNonQuery("DELETE FROM Users WHERE UserId=@id",
                    new[] { new SqlParameter("@id", id) });
                ShowMessage("User deleted successfully.", true);
                LoadUsers();
            }
            else if (e.CommandName == "EditUser")
            {
                var dt = DatabaseHelper.ExecuteQuery("SELECT * FROM Users WHERE UserId=@id",
                    new[] { new SqlParameter("@id", id) });
                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    hfEditUserId.Value             = id.ToString();
                    txtEditFullName.Text           = r["FullName"].ToString();
                    txtEditEmail.Text              = r["Email"].ToString();
                    txtEditPhone.Text              = r["Phone"].ToString();
                    txtEditUsername.Text           = r["Username"].ToString();
                    ddlEditRole.Value              = r["Role"].ToString();
                    editModalClass                 = "show";
                }
            }
        }

        protected void btnAddUser_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtFullName.Text) ||
                string.IsNullOrWhiteSpace(txtEmail.Text) ||
                string.IsNullOrWhiteSpace(txtUsername.Text) ||
                string.IsNullOrWhiteSpace(txtPassword.Text))
            {
                ShowMessage("Please fill all required fields.", false);
                addModalClass = "show";
                return;
            }

            try
            {
                string sql = @"INSERT INTO Users (FullName, Email, Phone, Username, Password, Role)
                               VALUES (@fn, @em, @ph, @un, @pw, @ro)";
                DatabaseHelper.ExecuteNonQuery(sql, new[]
                {
                    new SqlParameter("@fn", txtFullName.Text.Trim()),
                    new SqlParameter("@em", txtEmail.Text.Trim()),
                    new SqlParameter("@ph", txtPhone.Text.Trim()),
                    new SqlParameter("@un", txtUsername.Text.Trim()),
                    new SqlParameter("@pw", txtPassword.Text),
                    new SqlParameter("@ro", ddlRole.Value)
                });
                ClearAddForm();
                ShowMessage("User added successfully!", true);
                LoadUsers();
            }
            catch (SqlException ex) when (ex.Number == 2627)
            {
                ShowMessage("Email or username already exists.", false);
                addModalClass = "show";
            }
        }

        protected void btnUpdateUser_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfEditUserId.Value);

            if (string.IsNullOrWhiteSpace(txtEditFullName.Text) ||
                string.IsNullOrWhiteSpace(txtEditEmail.Text) ||
                string.IsNullOrWhiteSpace(txtEditUsername.Text))
            {
                ShowMessage("Please fill all required fields.", false);
                editModalClass = "show";
                return;
            }

            string sql;
            SqlParameter[] p;

            if (!string.IsNullOrWhiteSpace(txtEditPassword.Text))
            {
                sql = @"UPDATE Users SET FullName=@fn, Email=@em, Phone=@ph, Username=@un, Password=@pw, Role=@ro
                        WHERE UserId=@id";
                p = new[]
                {
                    new SqlParameter("@fn", txtEditFullName.Text.Trim()),
                    new SqlParameter("@em", txtEditEmail.Text.Trim()),
                    new SqlParameter("@ph", txtEditPhone.Text.Trim()),
                    new SqlParameter("@un", txtEditUsername.Text.Trim()),
                    new SqlParameter("@pw", txtEditPassword.Text),
                    new SqlParameter("@ro", ddlEditRole.Value),
                    new SqlParameter("@id", id)
                };
            }
            else
            {
                sql = @"UPDATE Users SET FullName=@fn, Email=@em, Phone=@ph, Username=@un, Role=@ro
                        WHERE UserId=@id";
                p = new[]
                {
                    new SqlParameter("@fn", txtEditFullName.Text.Trim()),
                    new SqlParameter("@em", txtEditEmail.Text.Trim()),
                    new SqlParameter("@ph", txtEditPhone.Text.Trim()),
                    new SqlParameter("@un", txtEditUsername.Text.Trim()),
                    new SqlParameter("@ro", ddlEditRole.Value),
                    new SqlParameter("@id", id)
                };
            }

            DatabaseHelper.ExecuteNonQuery(sql, p);
            ShowMessage("User updated successfully!", true);
            LoadUsers();
        }

        private void ClearAddForm()
        {
            txtFullName.Text = txtEmail.Text = txtPhone.Text =
            txtUsername.Text = txtPassword.Text = "";
            ddlRole.Value = "Customer";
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
