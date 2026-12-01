using System;

/// <summary>
/// Landing page. The personal website opens on the Resume page, so this page
/// simply forwards the visitor there the first time it is requested.
/// </summary>
public partial class DefaultPage : BasePage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            Response.Redirect("Resume.aspx");
        }
    }
}
