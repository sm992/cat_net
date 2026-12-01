using System;
using System.Configuration;

/// <summary>
/// Contact Us page. The form is validated with ASP.NET validation controls;
/// a successful send simply shows a confirmation message.
/// (Extend SendMail() if you want to deliver the message with SmtpClient.)
/// </summary>
public partial class ContactUsPage : BasePage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            litEmailInfo.Text = ConfigurationManager.AppSettings["OwnerEmail"] ?? "abc@gmail.com";
        }
    }

    protected void btnSend_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid)
        {
            return;
        }

        // Show a friendly confirmation. Replace with SmtpClient / database
        // storage if you need to actually deliver the message.
        string name = Server.HtmlEncode(txtName.Text.Trim());
        litSuccess.Text = "Thank you <strong>" + name +
                          "</strong>! Your message has been received - I will reply soon.";
        pnlSuccess.Visible = true;

        ClearForm();
    }

    protected void btnClear_Click(object sender, EventArgs e)
    {
        ClearForm();
        pnlSuccess.Visible = false;
    }

    private void ClearForm()
    {
        txtName.Text = string.Empty;
        txtEmail.Text = string.Empty;
        txtSubject.Text = string.Empty;
        txtMessage.Text = string.Empty;
    }
}
