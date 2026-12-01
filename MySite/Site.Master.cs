using System;
using System.Configuration;
using System.Web.UI.WebControls;

/// <summary>
/// Code-behind for the site Master Page.
/// Provides the shared header (name / e-mail), the theme switcher and the footer year.
/// </summary>
public partial class SiteMaster : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // --- Header identity comes from Web.config <appSettings> ---
            litOwnerName.Text  = ConfigurationManager.AppSettings["OwnerName"]  ?? "abc";
            litOwnerEmail.Text = ConfigurationManager.AppSettings["OwnerEmail"] ?? "abc@gmail.com";

            // --- Footer shows the current year ---
            litYear.Text = DateTime.Now.Year.ToString();

            BindThemeList();
        }
    }

    /// <summary>
    /// Fills the theme drop-down and selects the theme currently in use.
    /// </summary>
    private void BindThemeList()
    {
        ddlTheme.Items.Clear();
        ddlTheme.Items.Add(new ListItem("Light", "Blue"));
        ddlTheme.Items.Add(new ListItem("Dark", "Dark"));

        string current = Page.Theme;
        if (string.IsNullOrEmpty(current))
        {
            current = "Blue";
        }

        ListItem item = ddlTheme.Items.FindByValue(current);
        if (item != null)
        {
            item.Selected = true;
        }
    }

    /// <summary>
    /// Saves the chosen theme in Session and reloads the page so that
    /// Global.asax (PreRequestHandlerExecute) can apply it on the next request.
    /// </summary>
    protected void ddlTheme_SelectedIndexChanged(object sender, EventArgs e)
    {
        Session["SiteTheme"] = ddlTheme.SelectedValue;
        Response.Redirect(Request.RawUrl);
    }
}
