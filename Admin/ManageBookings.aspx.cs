// =========================================================================
// WHAT THIS FILE DOES: Admin booking management. Lists bookings, changes status (Confirm/Complete/Cancel) - status shown to user in MyBookings.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;
using System.Web.UI.WebControls;

public partial class AdminManageBookings : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindBookings();
    }

    private void BindBookings()
    {
        DataTable dt = DbHelper.GetAllBookingsAdmin(ddlStatusFilter.SelectedValue);
        rptBookings.DataSource = dt;
        rptBookings.DataBind();
    }

    protected void ddlStatusFilter_Changed(object sender, EventArgs e) { BindBookings(); }

    protected void rptBookings_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int bookingID;
        if (!int.TryParse(e.CommandArgument.ToString(), out bookingID)) return;

        switch (e.CommandName)
        {
            case "Approve":  DbHelper.UpdateBookingStatus(bookingID, "Confirmed"); break;
            case "Complete": DbHelper.UpdateBookingStatus(bookingID, "Completed"); break;
            case "Cancel":   DbHelper.UpdateBookingStatus(bookingID, "Cancelled"); break;
        }

        litMsg.Text    = "Booking #" + bookingID + " status updated to " + e.CommandName + "d.";
        pnlMsg.Visible = true;
        BindBookings();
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
