// =========================================================================
// WHAT THIS FILE DOES: Booking form. User selects pickup/drop date, time and locations. Details saved in Session, then goes to Checkout.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;
using System.Web.UI;

public partial class BookingPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Must be logged in
        if (Session["UserID"] == null)
        {
            Response.Redirect("Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.Url.PathAndQuery));
            return;
        }

        if (!IsPostBack)
        {
            LoadVehicle();
            LoadCities();
            SetDefaultDates();
            UpdateSummary();
        }
    }

    // ---------------------------------------------------------
    // Load vehicle details from query string VehicleID
    // ---------------------------------------------------------
    private void LoadVehicle()
    {
        int vehicleID;
        if (!int.TryParse(Request.QueryString["VehicleID"], out vehicleID))
        {
            Response.Redirect("Cars.aspx");
            return;
        }

        DataRow row = DbHelper.GetVehicleByID(vehicleID);
        if (row == null)
        {
            Response.Redirect("Cars.aspx");
            return;
        }

        litVehicleName.Text = row["Brand"].ToString() + " " + row["Model"].ToString();
        litVehicleType.Text = row["VehicleType"].ToString();
        litDailyRate.Text   = string.Format("{0:N0}", Convert.ToDecimal(row["PricePerDay"]));

        string imagePath = row["ImagePath"].ToString();
        imgVehicle.ImageUrl = string.IsNullOrWhiteSpace(imagePath)
            ? "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='120' height='70' viewBox='0 0 120 70'%3E%3Crect width='120' height='70' fill='%231C2541'/%3E%3C/svg%3E"
            : imagePath;

        // Persist VehicleID in ViewState for postbacks
        ViewState["VehicleID"] = vehicleID;
    }

    // ---------------------------------------------------------
    // Populate city dropdowns from DB
    // ---------------------------------------------------------
    private void LoadCities()
    {
        DataTable dt = DbHelper.GetCities();
        ddlPickupLocation.Items.Clear();
        ddlDropLocation.Items.Clear();
        foreach (DataRow r in dt.Rows)
        {
            string city = r["City"].ToString();
            ddlPickupLocation.Items.Add(city);
            ddlDropLocation.Items.Add(city);
        }
    }

    // ---------------------------------------------------------
    // Set default dates to today and today+1
    // ---------------------------------------------------------
    private void SetDefaultDates()
    {
        if (string.IsNullOrEmpty(txtPickupDate.Text))
            txtPickupDate.Text = DateTime.Today.ToString("yyyy-MM-dd");
        if (string.IsNullOrEmpty(txtDropDate.Text))
            txtDropDate.Text  = DateTime.Today.AddDays(1).ToString("yyyy-MM-dd");
    }

    // ---------------------------------------------------------
    // Calculate and show trip summary totals
    // ---------------------------------------------------------
    private void UpdateSummary()
    {
        decimal dailyRate = 0;
        DataRow row = null;
        int vehicleID;
        if (ViewState["VehicleID"] != null && int.TryParse(ViewState["VehicleID"].ToString(), out vehicleID))
            row = DbHelper.GetVehicleByID(vehicleID);
        if (row != null)
            dailyRate = Convert.ToDecimal(row["PricePerDay"]);

        DateTime pickup = DateTime.Today;
        DateTime drop   = DateTime.Today.AddDays(1);
        DateTime.TryParse(txtPickupDate.Text, out pickup);
        DateTime.TryParse(txtDropDate.Text, out drop);

        int days = (drop - pickup).Days;
        if (days < 1) days = 1;
        decimal total = dailyRate * days;

        litDailyRate.Text  = string.Format("{0:N0}", dailyRate);
        lblTotalDays.Text  = days + " Days";
        litTotalAmount.Text = string.Format("{0:N0}", total);
    }

    // ---------------------------------------------------------
    // "Continue to Checkout" button
    // ---------------------------------------------------------
    protected void btnContinue_Click(object sender, EventArgs e)
    {
        // Validate dates
        DateTime pickup, drop;
        if (!DateTime.TryParse(txtPickupDate.Text, out pickup) ||
            !DateTime.TryParse(txtDropDate.Text, out drop))
        {
            ShowError("Please select valid pickup and drop-off dates.");
            UpdateSummary();
            return;
        }
        if (drop < pickup)
        {
            ShowError("Drop-off date must be on or after pickup date.");
            UpdateSummary();
            return;
        }

        // Save booking params to session and redirect to checkout
        Session["BookingVehicleID"]      = ViewState["VehicleID"];
        Session["BookingPickupLocation"] = ddlPickupLocation.SelectedValue;
        Session["BookingDropLocation"]   = ddlDropLocation.SelectedValue;
        Session["BookingPickupDate"]     = txtPickupDate.Text;
        Session["BookingDropDate"]       = txtDropDate.Text;
        Session["BookingPickupTime"]     = txtPickupTime.Text;
        Session["BookingDropTime"]       = txtDropTime.Text;

        Response.Redirect("Checkout.aspx");
    }

    private void ShowError(string msg)
    {
        litError.Text      = msg;
        pnlError.Visible   = true;
    }
}
