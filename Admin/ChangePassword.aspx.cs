// =========================================================================
// WHAT THIS FILE DOES: Admin change password page.
// Checks: new password = confirm password -> then UPDATE Users SET PasswordHash (WHERE IsAdmin=1 + current password match).
// =========================================================================

using System;
using System.Web.UI;

public partial class AdminChangePassword : Page
{
    protected void Page_Load(object sender, EventArgs e) { }

    // UPDATE button: validate 3 fields -> DbHelper.ChangeAdminPassword
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        string current = txtCurrent.Text;
        string newPass = txtNew.Text;
        string confirm = txtConfirm.Text;

        pnlError.Visible   = false;
        pnlSuccess.Visible = false;

        if (string.IsNullOrWhiteSpace(current) || string.IsNullOrWhiteSpace(newPass) || string.IsNullOrWhiteSpace(confirm))
        { ShowError("Please fill in all fields."); return; }

        if (newPass != confirm)
        { ShowError("New Password and Confirm Password do not match."); return; }

        if (newPass.Length < 6)
        { ShowError("New password must be at least 6 characters."); return; }

        int adminID = Convert.ToInt32(Session["AdminID"]);
        bool ok = DbHelper.ChangeAdminPassword(adminID, current, newPass);

        if (ok) { pnlSuccess.Visible = true; txtCurrent.Text = txtNew.Text = txtConfirm.Text = ""; }
        else    { ShowError("Current password is incorrect."); }
    }

    private void ShowError(string msg) { litError.Text = msg; pnlError.Visible = true; }
}
