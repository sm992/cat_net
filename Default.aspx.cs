// =========================================================================
// WHAT THIS FILE DOES: Home page. Shows search box, city dropdown and featured cars from database.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;
using System.Web.UI;

/// <summary>
/// Default (Home) page — loads 4 featured vehicles from SQL Server via ADO.NET.
/// Falls back gracefully if DB is not yet set up.
/// </summary>
public partial class DefaultPage : Page
{
    // -------------------------------------------------------
    // Page Load
    // -------------------------------------------------------
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindVehicles();
        }
    }

    // -------------------------------------------------------
    // Load top 4 available vehicles from SQL Server
    // -------------------------------------------------------
    private void BindVehicles()
    {
        try
        {
            // Fetch 4 most recently added available vehicles for the homepage
            string sql = @"
                SELECT TOP 4
                    VehicleID, Brand, Model, VehicleType,
                    FuelType, Transmission, Seats, City,
                    PricePerDay, ImagePath, Description
                FROM  Vehicles
                WHERE IsAvailable = 1
                ORDER BY VehicleID DESC";

            DataTable dt = DbHelper.GetDataTable(sql);

            rptVehicles.DataSource = dt;
            rptVehicles.DataBind();
        }
        catch (Exception ex)
        {
            // DB not yet set up — page still renders cleanly, just no cards shown
            System.Diagnostics.Debug.WriteLine("DefaultPage.BindVehicles error: " + ex.Message);
        }
    }

    // -------------------------------------------------------
    // Helper: safe image URL with offline-friendly fallback
    // -------------------------------------------------------
    protected string GetImageSrc(object imagePath)
    {
        string path = imagePath as string;
        if (string.IsNullOrWhiteSpace(path))
            return "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='600' height='300' viewBox='0 0 600 300'%3E%3Crect width='600' height='300' fill='%231C2541'/%3E%3Ctext x='300' y='140' font-family='sans-serif' font-size='18' fill='%2364748B' text-anchor='middle'%3ENo Image%3C/text%3E%3C/svg%3E";

        // Resolve relative paths (admin-uploaded images)
        if (!path.StartsWith("http", StringComparison.OrdinalIgnoreCase))
            return ResolveUrl("~/" + path.TrimStart('/'));

        return path;
    }

    // -------------------------------------------------------
    // Search Button Click — validate & redirect to Cars.aspx
    // -------------------------------------------------------
    protected void btnSearch_Click(object sender, EventArgs e)
    {
        string city      = ddlCity.SelectedValue;
        string pickupStr = txtPickupDate.Text.Trim();
        string returnStr = txtReturnDate.Text.Trim();

        if (string.IsNullOrEmpty(pickupStr))
        {
            ShowError("Please select a Pickup Date.");
            return;
        }

        if (string.IsNullOrEmpty(returnStr))
        {
            ShowError("Please select a Return Date.");
            return;
        }

        DateTime pickupDate, returnDate;

        if (!DateTime.TryParse(pickupStr, out pickupDate))
        {
            ShowError("Invalid Pickup Date format.");
            return;
        }

        if (!DateTime.TryParse(returnStr, out returnDate))
        {
            ShowError("Invalid Return Date format.");
            return;
        }

        if (pickupDate < DateTime.Today)
        {
            ShowError("Pickup Date cannot be in the past.");
            return;
        }

        if (returnDate < pickupDate)
        {
            ShowError("Return Date must be on or after the Pickup Date.");
            return;
        }

        // All valid — redirect to Cars.aspx with filters pre-applied
        string url = string.Format(
            "Cars.aspx?city={0}&pickup={1}&return={2}",
            Server.UrlEncode(city),
            Server.UrlEncode(pickupDate.ToString("yyyy-MM-dd")),
            Server.UrlEncode(returnDate.ToString("yyyy-MM-dd"))
        );

        Response.Redirect(url);
    }

    // -------------------------------------------------------
    // Show validation error in the search panel
    // -------------------------------------------------------
    private void ShowError(string message)
    {
        lblError.Text    = "<i class=\"bi bi-exclamation-triangle-fill me-2\"></i>" + message;
        lblError.Visible = true;
        BindVehicles();
    }

    protected void ddlCity_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
}
