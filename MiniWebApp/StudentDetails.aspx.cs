using System;

namespace MiniWebApp
{
    public partial class StudentDetails : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int id;
                if (!int.TryParse(Request.QueryString["id"], out id))
                {
                    ShowNotFound("Missing student id in the URL.");
                    return;
                }

                Student s = StudentDAL.GetById(id);

                if (s == null)
                {
                    ShowNotFound("No student found with id " + id + ".");
                    return;
                }

                dvStudent.DataSource = new[] { s };   // bind an array of one student
                dvStudent.DataBind();

                hlEdit.NavigateUrl = "StudentForm.aspx?id=" + s.StudentId;
            }
        }

        private void ShowNotFound(string message)
        {
            lblNotFound.Text = message;
            lblNotFound.Visible = true;
            dvStudent.Visible = false;
            hlEdit.Visible = false;
        }
    }
}
