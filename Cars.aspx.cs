// =========================================================================
// WHAT THIS FILE DOES: Car listing page. Applies filters (city, price, fuel, transmission) and sorting from user selection.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

/// <summary>
/// Cars Listing page — fully database-driven via ADO.NET + SQL Server.
/// Filters and sort are applied server-side through DbHelper.GetVehicles().
/// </summary>
public partial class CarsPage : Page
{
    // -------------------------------------------------------
    // Page Load
    // -------------------------------------------------------
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadCities();     // Populate city dropdown from DB
            LoadVehicles();   // Load all available vehicles on first visit
        }
    }

    // -------------------------------------------------------
    // Populate city DropDownList dynamically from DB
    // -------------------------------------------------------
    private void LoadCities()
    {
        try
        {
            DataTable dt = DbHelper.GetCities();
            ddlCity.Items.Clear();
            ddlCity.Items.Add(new ListItem("— All Cities —", ""));
            foreach (DataRow row in dt.Rows)
            {
                string city = row["City"].ToString();
                ddlCity.Items.Add(new ListItem(city, city));
            }
        }
        catch (Exception ex)
        {
            // Gracefully degrade — cities won't populate but page still works
            System.Diagnostics.Debug.WriteLine("LoadCities error: " + ex.Message);
        }
    }

    // -------------------------------------------------------
    // Build filter parameters from sidebar controls
    // -------------------------------------------------------
    private void LoadVehicles()
    {
        // ── Vehicle Types (multi-check → comma-separated string for SQL IN logic) ──
        // We build a list and pass each one; DbHelper handles OR logic
        var vehicleTypes = new List<string>();
        if (chkSedan.Checked)     vehicleTypes.Add("Sedan");
        if (chkSUV.Checked)       vehicleTypes.Add("SUV");
        if (chkHatchback.Checked) vehicleTypes.Add("Hatchback");
        if (chkMUV.Checked)       vehicleTypes.Add("MUV");
        if (chkScooter.Checked)   vehicleTypes.Add("Scooter");
        if (chkBike.Checked)      vehicleTypes.Add("Bike");

        // ── Fuel Types ──
        var fuelTypes = new List<string>();
        if (chkPetrol.Checked)   fuelTypes.Add("Petrol");
        if (chkDiesel.Checked)   fuelTypes.Add("Diesel");
        if (chkElectric.Checked) fuelTypes.Add("Electric");
        if (chkCNG.Checked)      fuelTypes.Add("CNG");

        // ── Transmission ──
        var transmissions = new List<string>();
        if (chkManual.Checked)    transmissions.Add("Manual");
        if (chkAutomatic.Checked) transmissions.Add("Automatic");

        // ── City ──
        string city = ddlCity.SelectedValue;

        // ── Price ──
        decimal minPrice = 0m;
        decimal maxPrice = 9999999m;
        decimal temp;
        if (decimal.TryParse(txtMinPrice.Text.Trim(), out temp) && temp > 0)
            minPrice = temp;
        if (decimal.TryParse(txtMaxPrice.Text.Trim(), out temp) && temp > 0)
            maxPrice = temp;

        // ── Sort ──
        string sortBy = ddlSortBy.SelectedValue;

        // ── Query DB ──
        DataTable dt;
        try
        {
            dt = GetVehiclesFiltered(vehicleTypes, fuelTypes, transmissions,
                                     city, minPrice, maxPrice, sortBy);
        }
        catch (Exception ex)
        {
            // Show friendly error if DB not set up yet
            lblResultCount.Text = "<span style='color:#EF4444;'>Database unavailable — please run IndianCarDB.sql first.</span>";
            System.Diagnostics.Debug.WriteLine("LoadVehicles error: " + ex.Message);
            return;
        }

        // ── Bind or show no-results ──
        if (dt == null || dt.Rows.Count == 0)
        {
            rptVehicles.DataSource  = null;
            rptVehicles.DataBind();
            pnlNoResults.Visible    = true;
            lblResultCount.Text     = "<strong>0</strong> <span class='result-label'>vehicles found</span>";
        }
        else
        {
            pnlNoResults.Visible    = false;
            rptVehicles.DataSource  = dt;
            rptVehicles.DataBind();

            int count = dt.Rows.Count;
            lblResultCount.Text = string.Format(
                "<strong>{0}</strong> <span class='result-label'>{1} available</span>",
                count,
                count == 1 ? "vehicle" : "vehicles"
            );
        }

        // ── Show active filter pills ──
        BuildActivePills(vehicleTypes, fuelTypes, transmissions, city, minPrice, maxPrice);
    }

    // -------------------------------------------------------
    // ADO.NET query that supports multi-value IN filters
    // -------------------------------------------------------
    private DataTable GetVehiclesFiltered(
        List<string> vehicleTypes,
        List<string> fuelTypes,
        List<string> transmissions,
        string city,
        decimal minPrice,
        decimal maxPrice,
        string sortBy)
    {
        var whereClause = new List<string> { "IsAvailable = 1" };
        var parms       = new List<SqlParameter>();

        // Vehicle type — IN list
        if (vehicleTypes.Count > 0)
        {
            var holders = new List<string>();
            for (int i = 0; i < vehicleTypes.Count; i++)
            {
                string p = "@VType" + i;
                holders.Add(p);
                parms.Add(new SqlParameter(p, vehicleTypes[i]));
            }
            whereClause.Add("VehicleType IN (" + string.Join(",", holders) + ")");
        }

        // Fuel type — IN list
        if (fuelTypes.Count > 0)
        {
            var holders = new List<string>();
            for (int i = 0; i < fuelTypes.Count; i++)
            {
                string p = "@FType" + i;
                holders.Add(p);
                parms.Add(new SqlParameter(p, fuelTypes[i]));
            }
            whereClause.Add("FuelType IN (" + string.Join(",", holders) + ")");
        }

        // Transmission — IN list
        if (transmissions.Count > 0)
        {
            var holders = new List<string>();
            for (int i = 0; i < transmissions.Count; i++)
            {
                string p = "@Trans" + i;
                holders.Add(p);
                parms.Add(new SqlParameter(p, transmissions[i]));
            }
            whereClause.Add("Transmission IN (" + string.Join(",", holders) + ")");
        }

        // City
        if (!string.IsNullOrWhiteSpace(city))
        {
            whereClause.Add("City = @City");
            parms.Add(new SqlParameter("@City", city.Trim()));
        }

        // Price range
        if (minPrice > 0 || maxPrice < 9999999m)
        {
            whereClause.Add("PricePerDay BETWEEN @MinPrice AND @MaxPrice");
            parms.Add(new SqlParameter("@MinPrice", minPrice));
            parms.Add(new SqlParameter("@MaxPrice", maxPrice));
        }

        // Sort order
        string orderBy;
        switch ((sortBy ?? "recommended").ToLower())
        {
            case "price_asc":  orderBy = "PricePerDay ASC";       break;
            case "price_desc": orderBy = "PricePerDay DESC";       break;
            case "name_asc":   orderBy = "Brand ASC, Model ASC";   break;
            default:           orderBy = "VehicleID DESC";         break;
        }

        string sql = string.Format(@"
            SELECT VehicleID, Brand, Model, VehicleType,
                   FuelType, Transmission, Seats, City,
                   PricePerDay, ImagePath, Description,
                   IsAvailable, CreatedDate
            FROM   Vehicles
            WHERE  {0}
            ORDER  BY {1}",
            string.Join(" AND ", whereClause),
            orderBy);

        return DbHelper.GetDataTable(sql, parms.Count > 0 ? parms.ToArray() : null);
    }

    // -------------------------------------------------------
    // Build active-filter pills for the sort bar
    // -------------------------------------------------------
    private void BuildActivePills(
        List<string> vehicleTypes, List<string> fuelTypes,
        List<string> transmissions, string city,
        decimal minPrice, decimal maxPrice)
    {
        var sb = new StringBuilder();

        foreach (var vt in vehicleTypes)
            sb.Append("<span class='active-filter-pill'>" + Server.HtmlEncode(vt) + "</span> ");

        foreach (var ft in fuelTypes)
            sb.Append("<span class='active-filter-pill'>" + Server.HtmlEncode(ft) + "</span> ");

        foreach (var tr in transmissions)
            sb.Append("<span class='active-filter-pill'>" + Server.HtmlEncode(tr) + "</span> ");

        if (!string.IsNullOrWhiteSpace(city))
            sb.Append("<span class='active-filter-pill'><i class='bi bi-geo-alt me-1'></i>" + Server.HtmlEncode(city) + "</span> ");

        if (minPrice > 0 && maxPrice < 9999999m)
            sb.Append("<span class='active-filter-pill'>&#8377;" + minPrice.ToString("N0") + " &ndash; &#8377;" + maxPrice.ToString("N0") + "</span> ");
        else if (minPrice > 0)
            sb.Append("<span class='active-filter-pill'>&ge; &#8377;" + minPrice.ToString("N0") + "</span> ");
        else if (maxPrice < 9999999m)
            sb.Append("<span class='active-filter-pill'>&le; &#8377;" + maxPrice.ToString("N0") + "</span> ");

        if (sb.Length > 0)
        {
            litActivePills.Text     = sb.ToString();
            pnlActivePills.Visible  = true;
        }
        else
        {
            pnlActivePills.Visible  = false;
        }
    }

    // -------------------------------------------------------
    // Event: Apply Filters button
    // -------------------------------------------------------
    protected void btnApplyFilter_Click(object sender, EventArgs e)
    {
        LoadVehicles();
    }

    // -------------------------------------------------------
    // Event: Sort By changed (AutoPostBack)
    // -------------------------------------------------------
    protected void ddlSortBy_Changed(object sender, EventArgs e)
    {
        LoadVehicles();
    }

    // -------------------------------------------------------
    // Event: Clear All button (both sidebar link and bottom btn)
    // -------------------------------------------------------
    protected void lbtnClearAll_Click(object sender, EventArgs e)
    {
        // Reset all filter controls
        chkSedan.Checked     = false;
        chkSUV.Checked       = false;
        chkHatchback.Checked = false;
        chkMUV.Checked       = false;
        chkScooter.Checked   = false;
        chkBike.Checked      = false;

        chkPetrol.Checked    = false;
        chkDiesel.Checked    = false;
        chkElectric.Checked  = false;
        chkCNG.Checked       = false;

        chkManual.Checked    = false;
        chkAutomatic.Checked = false;

        ddlCity.SelectedIndex   = 0;
        txtMinPrice.Text        = "";
        txtMaxPrice.Text        = "";
        ddlSortBy.SelectedValue = "recommended";

        pnlActivePills.Visible  = false;

        LoadVehicles();
    }

    // -------------------------------------------------------
    // Helper: Return image URL — fallback to Unsplash if empty
    // -------------------------------------------------------
    protected string GetImageSrc(object imagePath)
    {
        string path = imagePath as string;
        if (string.IsNullOrWhiteSpace(path))
            return "https://images.unsplash.com/photo-1494976388531-d1058494cdd8?w=600&q=80&auto=format&fit=crop";

        // If it's a relative path (uploaded by admin), resolve it
        if (!path.StartsWith("http", StringComparison.OrdinalIgnoreCase))
            return ResolveUrl("~/" + path.TrimStart('/'));

        return path;
    }

    // -------------------------------------------------------
    // Helper: Truncate long descriptions to 80 characters
    // -------------------------------------------------------
    protected string TruncateDescription(object description)
    {
        string text = description as string;
        if (string.IsNullOrEmpty(text)) return "";
        return text.Length > 90 ? text.Substring(0, 90).TrimEnd() + "…" : text;
    }
}
