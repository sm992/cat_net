using System;
using System.Web.UI;

/// <summary>
/// Base page for the site. It applies the theme the visitor picked (saved in
/// Session by the Master Page drop-down) during the PreInit stage - the correct
/// place to set Page.Theme, where it overrides the default theme from Web.config.
/// All content pages inherit from this class instead of System.Web.UI.Page.
/// </summary>
public class BasePage : Page
{
    protected override void OnPreInit(EventArgs e)
    {
        string theme = null;
        if (Session != null)
        {
            theme = Session["SiteTheme"] as string;
        }

        if (!string.IsNullOrEmpty(theme))
        {
            Theme = theme; // "Blue" or "Dark"
        }

        base.OnPreInit(e);
    }
}
