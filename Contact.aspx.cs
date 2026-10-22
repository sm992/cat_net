// =========================================================================
// WHAT THIS FILE DOES: Contact form. Message saved into ContactMessages table; admin reads it in Admin > Enquiries.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Web.UI;

public partial class ContactPage : Page
{
    protected void Page_Load(object sender, EventArgs e) { }

    protected void btnSend_Click(object sender, EventArgs e)
    {
        string name    = txtName.Text.Trim();
        string email   = txtEmail.Text.Trim();
        string subject = txtSubject.Text.Trim();
        string message = txtMessage.Text.Trim();

        if (string.IsNullOrWhiteSpace(name) || string.IsNullOrWhiteSpace(email) ||
            string.IsNullOrWhiteSpace(subject) || string.IsNullOrWhiteSpace(message))
        {
            litError.Text    = "Please fill in all fields.";
            pnlError.Visible = true;
            return;
        }

        try
        {
            DbHelper.SaveContactMessage(name, email, subject, message);
            pnlSuccess.Visible = true;
            pnlError.Visible   = false;
            // Clear form
            txtName.Text = txtEmail.Text = txtSubject.Text = txtMessage.Text = "";
        }
        catch (Exception ex)
        {
            litError.Text    = "Could not send message. Please try again.";
            pnlError.Visible = true;
            System.Diagnostics.Debug.WriteLine(ex.Message);
        }
    }
}
