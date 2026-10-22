using System;
using System.Data;
using System.Web.UI;

public partial class AdminProfilePage : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadProfile();
    }

    private void LoadProfile()
    {
        int adminID    = Convert.ToInt32(Session["AdminID"]);
        DataRow profile = DbHelper.GetAdminProfile(adminID);
        if (profile == null) return;

        string name    = profile["FullName"].ToString();
        string email   = profile["Email"].ToString();
        string phone   = profile["Phone"]   != DBNull.Value ? profile["Phone"].ToString()   : "";
        string address = profile["Address"] != DBNull.Value ? profile["Address"].ToString() : "";

        // Left card
        litAvatarInitial.Text  = name.Length > 0 ? name[0].ToString().ToUpper() : "A";
        litDisplayName.Text    = name;
        litDisplayEmail.Text   = email;
        litDisplayPhone.Text   = string.IsNullOrWhiteSpace(phone) ? "Not set" : phone;
        litDisplayAddress.Text = string.IsNullOrWhiteSpace(address) ? "Not set" : address;

        // Right form
        txtFullName.Text = name;
        txtEmail.Text    = email;
        txtPhone.Text    = phone;
        txtAddress.Text  = address;
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        pnlError.Visible   = false;
        pnlSuccess.Visible = false;

        string name    = txtFullName.Text.Trim();
        string email   = txtEmail.Text.Trim();
        string phone   = txtPhone.Text.Trim();
        string address = txtAddress.Text.Trim();

        if (string.IsNullOrWhiteSpace(name) || string.IsNullOrWhiteSpace(email))
        { litError.Text = "Full Name and Email are required."; pnlError.Visible = true; return; }

        try
        {
            int adminID = Convert.ToInt32(Session["AdminID"]);
            DbHelper.UpdateAdminProfile(adminID, name, email, phone, address);
            pnlSuccess.Visible = true;
            LoadProfile();            // refresh display
        }
        catch (Exception ex)
        {
            litError.Text    = "Error updating profile: " + ex.Message;
            pnlError.Visible = true;
        }
    }
}
