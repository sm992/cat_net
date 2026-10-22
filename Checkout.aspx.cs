// =========================================================================
// WHAT THIS FILE DOES: Final step. Shows bill (price x days), saves booking in Bookings2 table, sends confirmation email.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Web.UI;

public partial class CheckoutPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Must be logged in
        if (Session["UserID"] == null)
        {
            Response.Redirect("Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.Url.PathAndQuery));
            return;
        }

        // Booking data must exist from Booking.aspx
        if (Session["BookingVehicleID"] == null)
        {
            Response.Redirect("Cars.aspx");
            return;
        }

        if (!IsPostBack)
        {
            LoadSummary();
            PrefillCustomerDetails();
        }
    }

    // ---------------------------------------------------------
    // Populate booking summary on right side
    // ---------------------------------------------------------
    private void LoadSummary()
    {
        object bookingVehicleValue = Session["BookingVehicleID"];
        int vehicleID;
        if (bookingVehicleValue == null ||
            !int.TryParse(bookingVehicleValue.ToString(), out vehicleID))
        {
            Response.Redirect("Cars.aspx");
            return;
        }

        DataRow row = DbHelper.GetVehicleByID(vehicleID);
        if (row == null) { Response.Redirect("Cars.aspx"); return; }

        // Vehicle info
        litVehicleName.Text = row["Brand"].ToString() + " " + row["Model"].ToString();
        decimal dailyRate   = Convert.ToDecimal(row["PricePerDay"]);

        // Dates
        DateTime pickup = DateTime.Today, drop = DateTime.Today.AddDays(1);
        DateTime.TryParse(Session["BookingPickupDate"] as string, out pickup);
        DateTime.TryParse(Session["BookingDropDate"]   as string, out drop);
        int days = (drop - pickup).Days;
        if (days < 1) days = 1;

        litDateRange.Text     = pickup.ToString("dd MMM") + " to " + drop.ToString("dd MMM") + " (" + days + " Days)";
        litRateBreakdown.Text = string.Format("{0:N0} x {1} Days", dailyRate, days);

        decimal subtotal   = dailyRate * days;
        decimal grandTotal = subtotal;

        litSubtotal.Text   = string.Format("{0:N0}", subtotal);
        litGrandTotal.Text = string.Format("{0:N0}", grandTotal);

        // Vehicle image
        string imagePath = row["ImagePath"].ToString();
        imgVehicle.ImageUrl = string.IsNullOrWhiteSpace(imagePath)
            ? "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='120' height='70' viewBox='0 0 120 70'%3E%3Crect width='120' height='70' fill='%231C2541'/%3E%3C/svg%3E"
            : imagePath;

        // Store totals in ViewState for confirm click
        ViewState["VehicleID"]  = vehicleID;
        ViewState["DailyRate"]  = dailyRate;
        ViewState["TotalDays"]  = days;
        ViewState["Subtotal"]   = subtotal;
        ViewState["GrandTotal"] = grandTotal;
    }

    // ---------------------------------------------------------
    // Pre-fill customer details from logged-in user profile
    // ---------------------------------------------------------
    private void PrefillCustomerDetails()
    {
        try
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            DataRow user = DbHelper.GetUserByID(userId);
            if (user != null)
            {
                txtFullName.Text = user["FullName"].ToString();
                txtEmail.Text    = user["Email"].ToString();
                txtPhone.Text    = user["Phone"] != DBNull.Value ? user["Phone"].ToString() : "";
            }
        }
        catch { /* Silently ignore — user can fill manually */ }
    }

    // ---------------------------------------------------------
    // Confirm Booking button
    // ---------------------------------------------------------
    protected void btnConfirm_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtFullName.Text) ||
            string.IsNullOrWhiteSpace(txtEmail.Text)    ||
            string.IsNullOrWhiteSpace(txtPhone.Text)    ||
            string.IsNullOrWhiteSpace(txtAddress.Text))
        {
            ShowError("Please fill in all customer details.");
            LoadSummary();
            return;
        }

        try
        {
            object userValue = Session["UserID"];
            if (userValue == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!int.TryParse(userValue.ToString(), out int userID) || userID <= 0 ||
                !int.TryParse(Convert.ToString(ViewState["VehicleID"]), out int vehicleID) ||
                !decimal.TryParse(Convert.ToString(ViewState["DailyRate"]), out decimal rate) ||
                !int.TryParse(Convert.ToString(ViewState["TotalDays"]), out int days) ||
                !decimal.TryParse(Convert.ToString(ViewState["Subtotal"]), out decimal sub) ||
                !decimal.TryParse(Convert.ToString(ViewState["GrandTotal"]), out decimal grand))
            {
                ShowError("Your booking session has expired. Please select the vehicle again.");
                LoadSummary();
                return;
            }

            string pickupLoc = Session["BookingPickupLocation"] as string ?? "";
            string dropLoc   = Session["BookingDropLocation"]   as string ?? "";
            string pickupDt  = Session["BookingPickupDate"]     as string ?? DateTime.Today.ToString("yyyy-MM-dd");
            string dropDt    = Session["BookingDropDate"]       as string ?? DateTime.Today.AddDays(1).ToString("yyyy-MM-dd");
            string pickupTm  = Session["BookingPickupTime"]     as string ?? "10:00";
            string dropTm    = Session["BookingDropTime"]       as string ?? "10:00";

            string sql = @"
                INSERT INTO Bookings2
                    (UserID, VehicleID, PickupLocation, DropLocation,
                     PickupDate, DropDate, PickupTime, DropTime,
                     DailyRate, TotalDays, Subtotal, GST, GrandTotal,
                     PaymentMethod, Status)
                VALUES
                    (@UserID, @VehicleID, @PickupLoc, @DropLoc,
                     @PickupDate, @DropDate, @PickupTime, @DropTime,
                     @DailyRate, @TotalDays, @Subtotal, @GST, @GrandTotal,
                     'COD', 'Confirmed');
                SELECT SCOPE_IDENTITY();";

            DateTime pickupDate = DateTime.Parse(pickupDt);
            DateTime dropDate   = DateTime.Parse(dropDt);

            decimal gst = 0m;   // GST column kept in database, always 0 (no tax)

            var parms = new[]
            {
                new SqlParameter("@UserID",    userID),
                new SqlParameter("@VehicleID", vehicleID),
                new SqlParameter("@PickupLoc", pickupLoc),
                new SqlParameter("@DropLoc",   dropLoc),
                new SqlParameter("@PickupDate", pickupDate),
                new SqlParameter("@DropDate",   dropDate),
                new SqlParameter("@PickupTime", pickupTm),
                new SqlParameter("@DropTime",   dropTm),
                new SqlParameter("@DailyRate",  rate),
                new SqlParameter("@TotalDays",  days),
                new SqlParameter("@Subtotal",   sub),
                new SqlParameter("@GST",        gst),
                new SqlParameter("@GrandTotal", grand)
            };

            object result = DbHelper.ExecuteScalar(sql, parms);
            int bookingID = result != null ? Convert.ToInt32(result) : 0;

            // Clear booking session data
            Session.Remove("BookingVehicleID");
            Session.Remove("BookingPickupLocation");
            Session.Remove("BookingDropLocation");
            Session.Remove("BookingPickupDate");
            Session.Remove("BookingDropDate");
            Session.Remove("BookingPickupTime");
            Session.Remove("BookingDropTime");

            // Send confirmation email to the customer.
            // If SMTP is not configured the booking is NEVER affected (see method).
            bool emailSent = SendBookingConfirmationEmail(
                txtEmail.Text.Trim(), txtFullName.Text.Trim(), bookingID,
                litVehicleName.Text, litDateRange.Text, grand);
            Session["BookingEmailSent"] = emailSent;
            Session["BookingEmailTo"]   = txtEmail.Text.Trim();

            // Redirect to success
            Response.Redirect("BookingSuccess.aspx?BookingID=" + bookingID);
        }
        catch (Exception ex)
        {
            ShowError("Booking failed. Please try again. (" + ex.Message + ")");
            LoadSummary();
        }
    }

    // ---------------------------------------------------------
    // EMAIL CONFIRMATION - how it works:
    //   1. Create a MailMessage (to, from, subject, body)
    //   2. new SmtpClient() automatically reads host/port/user/password
    //      from the <system.net><mailSettings> block in Web.config
    //   3. Send() - returns true if email was sent
    // The try/catch makes sure a email problem can never break a booking.
    // ---------------------------------------------------------
    private bool SendBookingConfirmationEmail(string toEmail, string toName, int bookingID,
                                              string carName, string dateRange, decimal grandTotal)
    {
        try
        {
            // From address is taken from Web.config (single place to change)
            string fromAddress = System.Configuration.ConfigurationManager.AppSettings["SmtpFrom"];
            if (string.IsNullOrWhiteSpace(fromAddress)) fromAddress = "bookings@indiancar.com";

            MailMessage mail = new MailMessage();
            mail.From = new MailAddress(fromAddress);
            mail.To.Add(toEmail);
            mail.Subject = "Booking Confirmed - IndianCar #" + bookingID;
            mail.IsBodyHtml = false;
            mail.Body =
                "Dear " + toName + "," + Environment.NewLine + Environment.NewLine +
                "Thank you for booking with IndianCar!" + Environment.NewLine +
                "Your car booking is CONFIRMED." + Environment.NewLine + Environment.NewLine +
                "Booking ID : #" + bookingID + Environment.NewLine +
                "Car        : " + carName + Environment.NewLine +
                "Dates      : " + dateRange + Environment.NewLine +
                "Total      : Rs. " + grandTotal.ToString("N0") + Environment.NewLine + Environment.NewLine +
                "Payment is Cash on Delivery / Pay on Arrival." + Environment.NewLine +
                "Our team will call you shortly with pickup details." + Environment.NewLine + Environment.NewLine +
                "Happy Driving," + Environment.NewLine +
                "Team IndianCar";

            new SmtpClient().Send(mail);   // reads SMTP settings from Web.config
            return true;
        }
        catch
        {
            // Email failed (e.g. SMTP not configured) - but the BOOKING is already saved.
            return false;
        }
    }

    private void ShowError(string msg)
    {
        litError.Text    = msg;
        pnlError.Visible = true;
    }
}
