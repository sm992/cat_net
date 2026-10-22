// =========================================================================
// WHAT THIS FILE DOES: Layout of the admin panel. SECURITY: every admin page loads this master, which redirects to AdminLogin if not logged in.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;
using System.Web.UI;

public partial class AdminMaster : MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Guard: admin only
        if (Session["AdminID"] == null)
        {
            Response.Redirect("~/Admin/AdminLogin.aspx");
            return;
        }

        if (!IsPostBack)
        {
            try
            {
                int adminId    = Convert.ToInt32(Session["AdminID"]);
                DataRow admin  = DbHelper.GetUserByID(adminId);
                if (admin != null)
                {
                    string name    = admin["FullName"].ToString();
                    litAdminName.Text    = name;
                    litAdminInitial.Text = name.Length > 0 ? name[0].ToString().ToUpper() : "A";
                }
            }
            catch { /* use defaults */ }
        }
    }

    protected void btnAdminLogout_Click(object sender, EventArgs e)
    {
        Session.Remove("AdminID");
        Response.Redirect("~/Admin/AdminLogin.aspx");
    }
}
