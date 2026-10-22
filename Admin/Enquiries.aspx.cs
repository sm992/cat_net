// =========================================================================
// WHAT THIS FILE DOES: Shows messages sent from Contact page. Mark as read / delete.
// Tip: explain files top-to-bottom - the comments inside explain each step.
// Full project flow: see PROJECT_GUIDE.md in the project root.
// =========================================================================

using System;
using System.Data;
using System.Web.UI.WebControls;

public partial class AdminEnquiries : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindEnquiries();
    }

    private void BindEnquiries()
    {
        DataTable dt = DbHelper.GetAllEnquiries();

        int read   = 0, unread = 0;
        foreach (DataRow r in dt.Rows)
        {
            if (Convert.ToBoolean(r["IsRead"])) read++;
            else unread++;
        }
        litReadCount.Text   = read.ToString();
        litUnreadCount.Text = unread.ToString();

        rptEnquiries.DataSource = dt;
        rptEnquiries.DataBind();
    }

    protected void rptEnquiries_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int id;
        if (!int.TryParse(e.CommandArgument.ToString(), out id)) return;

        if (e.CommandName == "MarkRead")
        {
            DbHelper.MarkEnquiryRead(id);
            litMsg.Text    = "Enquiry ENQ-" + id.ToString("D3") + " marked as Read.";
            pnlMsg.Visible = true;
        }
        else if (e.CommandName == "DeleteEnq")
        {
            DbHelper.DeleteEnquiry(id);
            litMsg.Text    = "Enquiry ENQ-" + id.ToString("D3") + " deleted.";
            pnlMsg.Visible = true;
        }
        BindEnquiries();
    }

    protected string TruncateMessage(string msg)
    {
        if (string.IsNullOrEmpty(msg)) return "";
        return msg.Length > 30 ? msg.Substring(0, 30) + "…" : msg;
    }
}
