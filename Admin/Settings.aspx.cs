// =========================================================================
// WHAT THIS FILE DOES: Admin settings. Update admin profile (name/email/phone/address) and change password.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Web.UI;

public partial class AdminSettings : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadSettings();
    }

    private void LoadSettings()
    {
        // Load from Session cache (persisted for this admin session)
        txtSiteName.Text = Session["cfg_SiteName"] as string ?? "Indian Car Rental System Admin Panel";
        txtEmail.Text = Session["cfg_Email"] as string ?? "support@indiancarrentals.co.in";
        txtPhone.Text = Session["cfg_Phone"] as string ?? "+91 22 8976 5432";
        txtAddress.Text = Session["cfg_Address"] as string ?? "402, Signature Towers, Bandra Kurla Complex (BKC), Mumbai, Maharashtra - 400051";
        txtBio.Text = Session["cfg_Bio"] as string ?? "Indian Car Rental System (ICRS) is the nation's premier self-drive and luxury car hire dashboard. Powering flexible terms, 24/7 client coordination, and reliable maintenance audits.";
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        Session["cfg_SiteName"] = txtSiteName.Text.Trim();
        Session["cfg_Email"] = txtEmail.Text.Trim();
        Session["cfg_Phone"] = txtPhone.Text.Trim();
        Session["cfg_Address"] = txtAddress.Text.Trim();
        Session["cfg_Bio"] = txtBio.Text.Trim();

        litMsg.Text = "Settings saved successfully.";
        pnlMsg.Visible = true;
    }

    protected void btnReset_Click(object sender, EventArgs e)
    {
        Session.Remove("cfg_SiteName");
        Session.Remove("cfg_Email");
        Session.Remove("cfg_Phone");
        Session.Remove("cfg_Address");
        Session.Remove("cfg_Bio");
        LoadSettings();
    }
}
