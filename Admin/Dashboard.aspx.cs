// =========================================================================
// WHAT THIS FILE DOES: Admin home. Shows 4 stat cards and recent bookings table.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;
using System.Web.UI;

public partial class AdminDashboard : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindData();
    }

    private void BindData()
    {
        // Stats
        DataRow stats = DbHelper.GetAdminStats();
        if (stats != null)
        {
            litTotalCars.Text     = stats["TotalCars"].ToString();
            litTotalBookings.Text = stats["TotalBookings"].ToString();
            litTotalUsers.Text    = stats["TotalUsers"].ToString();
            decimal rev = Convert.ToDecimal(stats["TotalRevenue"]);
            litRevenue.Text = rev.ToString("N0");
        }

        // Recent bookings
        DataTable dt = DbHelper.GetRecentBookings(5);
        rptRecent.DataSource = dt;
        rptRecent.DataBind();
    }

    protected string GetStatusBadge(string status)
    {
        switch ((status ?? "").ToLower())
        {
            case "confirmed":  return "badge-confirmed";
            case "completed":  return "badge-completed";
            case "cancelled":  return "badge-cancelled";
            default:           return "badge-pending";
        }
    }
}
