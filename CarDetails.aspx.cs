// =========================================================================
// WHAT THIS FILE DOES: Shows full details of ONE car. 'Book Now' saves the car ID in Session and goes to Booking page.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;
using System.Web.UI;

public partial class CarDetailsPage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadVehicleDetails();
        }
    }

    private void LoadVehicleDetails()
    {
        int vehicleID;
        if (int.TryParse(Request.QueryString["VehicleID"], out vehicleID))
        {
            DataRow row = DbHelper.GetVehicleByID(vehicleID);
            
            if (row != null)
            {
                string brand = row["Brand"].ToString();
                string model = row["Model"].ToString();
                string fullName = brand + " " + model;
                
                litBreadcrumbName.Text = fullName;
                litVehicleName.Text = fullName;
                
                decimal price = Convert.ToDecimal(row["PricePerDay"]);
                litPrice.Text = price.ToString("N0");
                
                litDescription.Text = row["Description"].ToString();
                litVehicleType.Text = row["VehicleType"].ToString();
                litFuelType.Text = row["FuelType"].ToString();
                litSeats.Text = row["Seats"].ToString();
                litTransmission.Text = row["Transmission"].ToString();
                
                string imagePath = row["ImagePath"].ToString();
                string imageSrc = GetImageSrc(imagePath);
                
                imgMain.ImageUrl = imageSrc;
                
                // Set thumbnails to the same image for now to match layout visually
                imgThumb1.ImageUrl = imageSrc;
                imgThumb2.ImageUrl = imageSrc;
                imgThumb3.ImageUrl = imageSrc;
                imgThumb4.ImageUrl = imageSrc;
                
                Page.Title = "IndianCar - " + fullName;
            }
            else
            {
                Response.Redirect("Cars.aspx");
            }
        }
        else
        {
            Response.Redirect("Cars.aspx");
        }
    }
    
    protected string GetImageSrc(string path)
    {
        if (string.IsNullOrWhiteSpace(path))
            return "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='600' height='300' viewBox='0 0 600 300'%3E%3Crect width='600' height='300' fill='%231C2541'/%3E%3Ctext x='300' y='140' font-family='sans-serif' font-size='18' fill='%2364748B' text-anchor='middle'%3ENo Image%3C/text%3E%3C/svg%3E";

        if (!path.StartsWith("http", StringComparison.OrdinalIgnoreCase))
            return ResolveUrl("~/" + path.TrimStart('/'));

        return path;
    }

    protected void btnBookNow_Click(object sender, EventArgs e)
    {
        int vehicleID;
        int.TryParse(Request.QueryString["VehicleID"], out vehicleID);

        if (Session["UserID"] == null)
        {
            // Redirect to Login, then back here
            string returnUrl = Server.UrlEncode(Request.Url.PathAndQuery);
            Response.Redirect("Login.aspx?ReturnUrl=" + returnUrl);
        }
        else
        {
            // Go to Booking page for this vehicle
            Response.Redirect("Booking.aspx?VehicleID=" + vehicleID);
        }
    }
}
