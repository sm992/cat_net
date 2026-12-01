using System;
using System.Web;

namespace MiniWebApp
{
    /// <summary>
    /// Global.asax - demonstrates Application and Session state events.
    /// </summary>
    public class Global : HttpApplication
    {
        protected void Application_Start(object sender, EventArgs e)
        {
            // Application state: shared by every user of the site.
            Application["TotalVisitors"] = 0;
            Application["StartTime"] = DateTime.Now;
            Application["LastError"] = null;
        }

        protected void Session_Start(object sender, EventArgs e)
        {
            // Called once per new user session (Session state concept).
            Application["TotalVisitors"] = (int)Application["TotalVisitors"] + 1;

            if (Session["User"] == null)
            {
                Session["User"] = "Guest";
            }
        }

        protected void Application_BeginRequest(object sender, EventArgs e)
        {
        }

        protected void Application_Error(object sender, EventArgs e)
        {
            // Store the last unhandled error so the About page can display it.
            Exception ex = Server.GetLastError();
            if (ex != null)
            {
                Application["LastError"] = ex.Message;
            }
        }

        protected void Session_End(object sender, EventArgs e)
        {
            // Session timeout cleanup.
        }

        protected void Application_End(object sender, EventArgs e)
        {
        }
    }
}
