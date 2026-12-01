using System;
using System.Web;

/// <summary>
/// Application events for MySite.
/// The theme the visitor picks is applied by BasePage (see BasePage.cs) during
/// the PreInit stage; Global.asax only holds the standard application events.
/// </summary>
public class Global : HttpApplication
{
    protected void Application_Start(object sender, EventArgs e)
    {
    }

    protected void Application_BeginRequest(object sender, EventArgs e)
    {
    }

    protected void Application_Error(object sender, EventArgs e)
    {
    }
}
