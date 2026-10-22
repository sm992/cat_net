// =========================================================================
// WHAT THIS FILE DOES: Thank-you page after booking. Shows the new Booking ID and whether confirmation email was sent.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Web.UI;

public partial class BookingSuccessPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserID"] == null)
        {
            Response.Redirect("Default.aspx");
            return;
        }

        int bookingID;
        if (int.TryParse(Request.QueryString["BookingID"], out bookingID) && bookingID > 0)
            litBookingID.Text = bookingID.ToString();
        else
            litBookingID.Text = "N/A";

        // Show if the confirmation email was sent (set by Checkout.aspx.cs)
        if (Session["BookingEmailSent"] != null)
        {
            bool sent = (bool)Session["BookingEmailSent"];
            string to = (Session["BookingEmailTo"] ?? "").ToString();

            litEmailStatus.Text = sent
                ? "A confirmation email has been sent to <b>" + to + "</b>."
                : "Note: email could not be sent (SMTP not configured) - your booking is still confirmed.";

            Session.Remove("BookingEmailSent");
            Session.Remove("BookingEmailTo");
        }
        else
        {
            litEmailStatus.Text = "A confirmation email has been sent to your registered email.";
        }
    }
}
