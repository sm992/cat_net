// =========================================================================
// WHAT THIS FILE DOES: User login. Checks email+password in Users table, then saves UserID in Session (login = session has UserID).
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Web;
using System.Web.UI;

public partial class LoginPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // If already logged in, redirect away
        if (Session["UserID"] != null)
        {
            RedirectToReturnUrl();
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text.Trim();
        string password = txtPassword.Text; // Plain text for now
        
        if (string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(password))
        {
            ShowError("Please enter both email and password.");
            return;
        }

        try
        {
            int userId = DbHelper.ValidateUser(email, password);
            if (userId > 0)
            {
                // Login successful
                Session["UserID"] = userId;
                
                // TODO: Handle remember me with persistent cookies if needed
                // For now, session auth is sufficient.
                
                RedirectToReturnUrl();
            }
            else
            {
                ShowError("Invalid email or password.");
            }
        }
        catch (Exception ex)
        {
            ShowError("An error occurred during login. Please try again.");
            System.Diagnostics.Debug.WriteLine(ex.Message);
        }
    }

    private void ShowError(string msg)
    {
        litError.Text = msg;
        pnlError.Visible = true;
    }

    private void RedirectToReturnUrl()
    {
        string returnUrl = Request.QueryString["ReturnUrl"];
        if (!string.IsNullOrEmpty(returnUrl))
        {
            Response.Redirect(returnUrl);
        }
        else
        {
            Response.Redirect("Default.aspx");
        }
    }
}
