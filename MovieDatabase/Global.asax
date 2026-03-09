<%@ Application Language="C#" %>
<script runat="server">
    void Application_Start(object sender, EventArgs e)
    {
        MovieDatabase.DatabaseHelper.InitializeDatabase();
    }

    void Application_Error(object sender, EventArgs e)
    {
        Exception ex = Server.GetLastError();
        if (ex != null)
            System.Diagnostics.Debug.WriteLine("Application Error: " + ex.Message);
    }
</script>
