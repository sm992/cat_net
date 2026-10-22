// =========================================================================
// WHAT THIS FILE DOES: Lists all registered users with their booking counts. Admin can delete a user.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;
using System.Web.UI.WebControls;

public partial class AdminManageUsers : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindUsers();
    }

    private void BindUsers()
    {
        DataTable dt = DbHelper.GetAllUsersAdmin();
        rptUsers.DataSource = dt;
        rptUsers.DataBind();
    }

    protected void rptUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "DeleteUser")
        {
            int userID;
            if (int.TryParse(e.CommandArgument.ToString(), out userID))
            {
                DbHelper.DeleteUser(userID);
                litMsg.Text    = "User UID-" + userID + " has been deleted.";
                pnlMsg.Visible = true;
                BindUsers();
            }
        }
    }
}
