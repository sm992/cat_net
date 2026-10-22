// =========================================================================
// WHAT THIS FILE DOES: Add or edit a car (same page: AddCar.aspx = new, AddCar.aspx?edit=ID = edit). Image upload saved to Images folder.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;
using System.IO;
using System.Web.UI;

public partial class AdminAddCar : Page
{
    private int _editID = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        int.TryParse(Request.QueryString["edit"], out _editID);

        if (!IsPostBack)
        {
            if (_editID > 0)
                PreFillForEdit(_editID);
        }
    }

    private void PreFillForEdit(int vehicleID)
    {
        DataRow row = DbHelper.GetVehicleByID(vehicleID);
        if (row == null) { Response.Redirect("ManageCars.aspx"); return; }

        txtBrand.Text        = row["Brand"].ToString();
        txtModel.Text        = row["Model"].ToString();
        txtPrice.Text        = row["PricePerDay"].ToString();
        txtSeats.Text        = row["Seats"].ToString();
        txtDescription.Text  = row["Description"].ToString();
        txtImageUrl.Text     = row["ImagePath"].ToString();
        txtCity.Text         = row["City"].ToString();
        SetDropdown(ddlVehicleType,   row["VehicleType"].ToString());
        SetDropdown(ddlFuelType,      row["FuelType"].ToString());
        SetDropdown(ddlTransmission,  row["Transmission"].ToString());
        btnSave.Text         = "Update Vehicle";
    }

    private void SetDropdown(System.Web.UI.WebControls.DropDownList ddl, string val)
    {
        var item = ddl.Items.FindByValue(val);
        if (item != null) item.Selected = true;
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        string brand       = txtBrand.Text.Trim();
        string model       = txtModel.Text.Trim();
        string vehicleType = ddlVehicleType.SelectedValue;
        string fuelType    = ddlFuelType.SelectedValue;
        string transmission= ddlTransmission.SelectedValue;
        string city        = txtCity.Text.Trim();
        string description = txtDescription.Text.Trim();
        string imageUrl    = txtImageUrl.Text.Trim();
        int seats; decimal price;

        // Validation
        if (string.IsNullOrWhiteSpace(brand) || string.IsNullOrWhiteSpace(model) ||
            string.IsNullOrWhiteSpace(vehicleType) || string.IsNullOrWhiteSpace(fuelType) ||
            string.IsNullOrWhiteSpace(city))
        {
            ShowError("Please fill in all required fields.");
            return;
        }
        if (!int.TryParse(txtSeats.Text, out seats) || seats < 1)
        { ShowError("Enter a valid seat capacity."); return; }
        if (!decimal.TryParse(txtPrice.Text, out price) || price < 1)
        { ShowError("Enter a valid price per day."); return; }

        // Handle file upload (save to Images folder)
        if (fuVehicle.HasFile)
        {
            try
            {
                string ext = Path.GetExtension(fuVehicle.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".webp")
                {
                    string dir = Server.MapPath("~/Images/");
                    if (!Directory.Exists(dir)) Directory.CreateDirectory(dir);
                    string fname = Guid.NewGuid().ToString("N") + ext;
                    fuVehicle.SaveAs(Path.Combine(dir, fname));
                    imageUrl = "Images/" + fname;
                }
            }
            catch { /* ignore upload error, use URL */ }
        }

        int.TryParse(Request.QueryString["edit"], out _editID);

        try
        {
            if (_editID > 0)
            {
                DbHelper.UpdateVehicle(_editID, brand, model, vehicleType, fuelType,
                    transmission, seats, price, imageUrl, description);
                ShowSuccess("Vehicle updated successfully!");
            }
            else
            {
                int newID = DbHelper.InsertVehicle(brand, model, vehicleType, null,
                    fuelType, transmission, seats, city, price, imageUrl, description);
                ShowSuccess("Vehicle added successfully! ID: " + newID);
                ClearForm();
            }
        }
        catch (Exception ex)
        {
            ShowError("Error saving vehicle: " + ex.Message);
        }
    }

    private void ClearForm()
    {
        txtBrand.Text = txtModel.Text = txtPrice.Text = txtSeats.Text =
        txtDescription.Text = txtImageUrl.Text = txtCity.Text = "";
        ddlVehicleType.SelectedIndex = ddlFuelType.SelectedIndex =
        ddlTransmission.SelectedIndex = 0;
    }

    private void ShowError(string msg)   { litError.Text = msg;   pnlError.Visible = true;   pnlSuccess.Visible = false; }
    private void ShowSuccess(string msg) { litSuccess.Text = msg; pnlSuccess.Visible = true; pnlError.Visible = false; }
}
