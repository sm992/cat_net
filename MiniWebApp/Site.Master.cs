using System;

namespace MiniWebApp
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Session state: show who is logged in (set on the Home page).
                lblUser.Text = "Hi, " + (Session["User"] as string ?? "Guest");

                // Application state: site statistics.
                litYear.Text = DateTime.Now.Year.ToString();

                // Restore the selected theme in the drop-down.
                string theme = Session["Theme"] as string;
                if (!string.IsNullOrEmpty(theme))
                {
                    ddlTheme.SelectedValue = theme;
                }
            }
        }

        protected void ddlTheme_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Store theme in Session and re-request the page so the new
            // theme is applied in PreInit (classic Post/Redirect/Get pattern).
            Session["Theme"] = ddlTheme.SelectedValue;
            Response.Redirect(Request.RawUrl);
        }
    }
}
