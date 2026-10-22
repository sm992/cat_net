// =========================================================================
// WHAT THIS FILE DOES: Main layout of the public site (navbar, login/logout links, footer). Shows user name when logged in.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;

public partial class SiteMaster : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            SetupAuthNav();
        }
    }

    private void SetupAuthNav()
    {
        if (Session["UserID"] != null)
        {
            phLoggedOut.Visible = false;
            phLoggedIn.Visible  = true;

            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                DataRow user = DbHelper.GetUserByID(userId);
                if (user != null)
                {
                    string fullName  = user["FullName"].ToString();
                    string firstName = fullName.Split(' ')[0];
                    litUserName.Text    = firstName;
                    litUserInitial.Text = firstName.Length > 0 ? firstName[0].ToString().ToUpper() : "U";
                }
            }
            catch
            {
                litUserName.Text    = "User";
                litUserInitial.Text = "U";
            }
        }
        else
        {
            phLoggedOut.Visible = true;
            phLoggedIn.Visible  = false;
        }
    }
    
    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("Default.aspx");
    }
}
