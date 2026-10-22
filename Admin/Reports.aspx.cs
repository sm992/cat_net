// =========================================================================
// WHAT THIS FILE DOES: Reports page. Total bookings, total revenue and month-wise table from Bookings2.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;

public partial class AdminReports : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindReports();
    }

    private void BindReports()
    {
        // Stat cards
        DataRow stats = DbHelper.GetReportStats();
        if (stats != null)
        {
            litTotal.Text     = stats["TotalBookings"].ToString();
            litRevenue.Text   = string.Format("{0:N0}", Convert.ToDecimal(stats["GrossRevenue"]));
            litCompleted.Text = stats["CompletedTrips"].ToString();
            litCancelled.Text = stats["CancelledTrips"].ToString();
        }

        // Monthly table
        DataTable dt = DbHelper.GetMonthlyReport();
        if (dt.Rows.Count == 0)
        {
            rptMonthly.Visible = false;
            pnlNoData.Visible  = true;
        }
        else
        {
            rptMonthly.DataSource = dt;
            rptMonthly.DataBind();
        }
    }
}
