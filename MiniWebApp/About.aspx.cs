using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MiniWebApp
{
    public partial class About : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Literal with raw HTML markup (renders as-is).
                litHtml.Text =
                    "<p>This <b>Student Records</b> application is built with <b>ASP.NET Web Forms</b> and demonstrates:</p>" +
                    "<ul>" +
                    "<li>Server controls (GridView, DetailsView, DropDownList, validators, Menu, Calendar, MultiView...)</li>" +
                    "<li>ADO.NET database connectivity with <b>SQL Server LocalDB</b></li>" +
                    "<li>Full <b>CRUD</b> operations with parameterized queries</li>" +
                    "<li>Master Page, Themes (Light/Dark), Session &amp; Application state</li>" +
                    "<li>Client + server validation and the Page lifecycle</li>" +
                    "</ul>" +
                    "<p><b>Last application error:</b> " +
                    Server.HtmlEncode((Application["LastError"] as string) ?? "None 🎉") + "</p>";

                BindInfoTable();
                calToday.TodaysDate = DateTime.Today;
            }
        }

        // Demonstrates creating server controls (Table rows) programmatically.
        private void BindInfoTable()
        {
            AddRow("Layer", "Technology", true);
            AddRow("UI", "ASP.NET Web Forms (.aspx) + Master Page + Themes", false);
            AddRow("Controls", "GridView, DetailsView, Menu, Calendar, MultiView, Validators", false);
            AddRow("Data access", "ADO.NET (SqlConnection, SqlCommand, SqlDataReader)", false);
            AddRow("Database", "SQL Server LocalDB - StudentDB", false);
            AddRow("Language", "C# (.NET Framework 4.7.2)", false);
        }

        private void AddRow(string col1, string col2, bool isHeader)
        {
            TableRow row = new TableRow();

            TableCell c1 = new TableCell();
            c1.Text = col1;
            TableCell c2 = new TableCell();
            c2.Text = col2;

            if (isHeader)
            {
                c1.Font.Bold = true;
                c2.Font.Bold = true;
            }

            row.Cells.Add(c1);
            row.Cells.Add(c2);
            tblInfo.Rows.Add(row);
        }

        // MultiView tab switching on postback (LinkButton click events).
        protected void tab_Click(object sender, EventArgs e)
        {
            LinkButton tab = (LinkButton)sender;
            tabOverview.CssClass = "tab";
            tabTech.CssClass = "tab";
            tabContact.CssClass = "tab";
            tab.CssClass = "tab active";

            if (tab.ID == "tabOverview") mvAbout.ActiveViewIndex = 0;
            else if (tab.ID == "tabTech") mvAbout.ActiveViewIndex = 1;
            else mvAbout.ActiveViewIndex = 2;
        }
    }
}
