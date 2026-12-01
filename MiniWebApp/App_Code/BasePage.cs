using System;
using System.Web.UI;

namespace MiniWebApp
{
    /// <summary>
    /// Base Page class - every page inherits from this so the user-selected
    /// theme (stored in Session) is applied during PreInit, which is the only
    /// lifecycle stage where the Page.Theme property can be set.
    /// </summary>
    public class BasePage : Page
    {
        protected override void OnPreInit(EventArgs e)
        {
            string theme = Session["Theme"] as string;
            if (!string.IsNullOrEmpty(theme))
            {
                Page.Theme = theme;
            }
            base.OnPreInit(e);
        }
    }
}
