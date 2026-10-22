// =========================================================================
// WHAT THIS FILE DOES: Shows all bookings of the logged-in user from Bookings2 table.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;
using System.Web.UI;

public partial class MyBookingsPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserID"] == null)
        {
            Response.Redirect("Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.Url.PathAndQuery));
            return;
        }

        if (!IsPostBack)
            BindBookings();
    }

    private void BindBookings()
    {
        int userID = Convert.ToInt32(Session["UserID"]);
        DataTable dt = DbHelper.GetUserBookings(userID);

        if (dt.Rows.Count == 0)
        {
            rptBookings.Visible = false;
            pnlNone.Visible     = true;
        }
        else
        {
            rptBookings.DataSource = dt;
            rptBookings.DataBind();
        }
    }

    protected string GetImageSrc(object imagePath)
    {
        string path = imagePath as string;
        if (string.IsNullOrWhiteSpace(path))
            return "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='150' height='90' viewBox='0 0 150 90'%3E%3Crect width='150' height='90' fill='%231C2541'/%3E%3C/svg%3E";
        if (!path.StartsWith("http", StringComparison.OrdinalIgnoreCase))
            return ResolveUrl("~/" + path.TrimStart('/'));
        return path;
    }

    protected string FormatDate(object dt)
    {
        if (dt == null || dt == DBNull.Value) return "";
        DateTime d;
        if (DateTime.TryParse(dt.ToString(), out d))
            return d.ToString("dd MMM yyyy");
        return dt.ToString();
    }

    protected string GetStatusClass(string status)
    {
        switch ((status ?? "").ToLower())
        {
            case "confirmed": return "booking-status confirmed";
            case "completed": return "booking-status completed";
            case "cancelled": return "booking-status cancelled";
            default:          return "booking-status pending";
        }
    }
}
