using System;

namespace MiniWebApp
{
    public partial class Default : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Application state (set in Global.asax) + database count.
                int totalVisitors = (int)(Application["TotalVisitors"] ?? 0);
                int studentCount = 0;
                string dbStatus = "";

                try
                {
                    studentCount = StudentDAL.GetCount();
                    dbStatus = "✅ Connected to LocalDB (StudentDB)";
                }
                catch (Exception ex)
                {
                    dbStatus = "❌ Database error: " + ex.Message;
                }

                litStats.Text =
                    "<ul class='stats-list'>" +
                    "<li><b>Total visitors (Application state):</b> " + totalVisitors + "</li>" +
                    "<li><b>Students in database:</b> " + studentCount + "</li>" +
                    "<li><b>Server time:</b> " + DateTime.Now.ToString("dd-MMM-yyyy hh:mm tt") + "</li>" +
                    "<li>" + dbStatus + "</li>" +
                    "</ul>";

                // Show greeting if the name was saved in a previous postback.
                if (Session["User"] != null && Session["User"].ToString() != "Guest")
                {
                    lblGreeting.Text = "Hello " + Session["User"] + " 👋 (saved in Session state)";
                }
            }
        }

        protected void btnGreet_Click(object sender, EventArgs e)
        {
            string name = txtVisitorName.Text.Trim();

            if (name.Length == 0)
            {
                lblGreeting.Text = "Please enter your name first.";
                lblGreeting.CssClass = "msg msg-error";
                return;
            }

            // Session state: remember the visitor for the whole session.
            Session["User"] = name;

            // Post/Redirect/Get: re-request so the master page shows the new name.
            Response.Redirect(Request.RawUrl);
        }
    }
}
