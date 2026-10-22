// =========================================================================
// WHAT THIS FILE DOES: Admin car management. Lists all cars, search by fuel/status, mark available/not available, delete.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;
using System.Web.UI.WebControls;

public partial class AdminManageCars : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindCars();
    }

    private void BindCars()
    {
        string fuel   = ddlFuelFilter.SelectedValue;
        string status = ddlStatusFilter.SelectedValue;
        DataTable dt  = DbHelper.GetAllVehiclesAdmin(fuel, status);
        rptCars.DataSource = dt;
        rptCars.DataBind();
    }

    protected void ddlFuelFilter_Changed(object sender, EventArgs e)   { BindCars(); }
    protected void ddlStatusFilter_Changed(object sender, EventArgs e) { BindCars(); }

    protected void rptCars_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "DeleteCar")
        {
            int id;
            if (int.TryParse(e.CommandArgument.ToString(), out id))
            {
                DbHelper.DeleteVehicle(id);
                litMsg.Text    = "Vehicle deleted successfully.";
                pnlMsg.Visible = true;
                BindCars();
            }
        }
    }

    protected string GetImageSrc(object path)
    {
        string p = path as string;
        if (string.IsNullOrWhiteSpace(p))
            return "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='52' height='36' viewBox='0 0 52 36'%3E%3Crect width='52' height='36' fill='%23F1F5F9'/%3E%3C/svg%3E";
        return p;
    }
}
