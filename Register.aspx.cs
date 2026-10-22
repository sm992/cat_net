// =========================================================================
// WHAT THIS FILE DOES: New user signup. Inserts row into Users table (all inserts use parameters - no SQL injection).
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Web.UI;

public partial class RegisterPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // If already logged in, redirect away
        if (Session["UserID"] != null)
        {
            Response.Redirect("Default.aspx");
        }
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        string fullName = txtFullName.Text.Trim();
        string email = txtEmail.Text.Trim();
        string phone = txtPhone.Text.Trim();
        string password = txtPassword.Text;
        string confirmPassword = txtConfirmPassword.Text;
        
        if (string.IsNullOrWhiteSpace(fullName) || string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(password))
        {
            ShowError("Please fill in all required fields.");
            return;
        }

        if (password != confirmPassword)
        {
            ShowError("Passwords do not match.");
            return;
        }
        
        if (!chkTerms.Checked)
        {
            ShowError("You must agree to the Terms of Service.");
            return;
        }

        try
        {
            int userId = DbHelper.RegisterUser(fullName, email, phone, password);
            if (userId > 0)
            {
                // Registration successful, log them in automatically
                Session["UserID"] = userId;
                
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
            else
            {
                ShowError("Registration failed. Email might already be in use.");
            }
        }
        catch (Exception ex)
        {
            // Usually duplicate email throws a SQL exception
            if (ex.Message.Contains("UNIQUE KEY") || ex.Message.Contains("duplicate"))
            {
                ShowError("An account with this email already exists.");
            }
            else
            {
                ShowError("An error occurred during registration. Please try again.");
                System.Diagnostics.Debug.WriteLine(ex.Message);
            }
        }
    }

    private void ShowError(string msg)
    {
        litError.Text = msg;
        pnlError.Visible = true;
    }
}
