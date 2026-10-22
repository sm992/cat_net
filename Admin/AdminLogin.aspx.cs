// =========================================================================
// WHAT THIS FILE DOES: Admin login. Checks Users table where IsAdmin=1, then saves AdminID in Session.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;
using System.Web.UI;

public partial class AdminLoginPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["AdminID"] != null)
            Response.Redirect("Dashboard.aspx");
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string email    = txtEmail.Text.Trim();
        string password = txtPassword.Text;

        if (string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(password))
        {
            ShowError("Please enter email and password.");
            return;
        }

        try
        {
            int userId = DbHelper.ValidateAdminUser(email, password);
            if (userId > 0)
            {
                Session["AdminID"] = userId;
                Response.Redirect("Dashboard.aspx");
            }
            else
            {
                ShowError("Invalid credentials or you do not have admin access.");
            }
        }
        catch (Exception ex)
        {
            ShowError("Login error: " + ex.Message);
        }
    }

    private void ShowError(string msg)
    {
        litError.Text    = msg;
        pnlError.Visible = true;
    }
}
