using System;
using System.Web.UI.WebControls;

namespace MiniWebApp
{
    public partial class StudentForm : BasePage
    {
        // The id from the query string means "edit", no id means "add".
        private int EditId
        {
            get
            {
                int id;
                if (int.TryParse(Request.QueryString["id"], out id))
                {
                    return id;
                }
                return -1;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCourses();

                if (EditId > 0)
                {
                    LoadStudent(EditId);        // UPDATE mode
                }
                else
                {
                    lblFormTitle.Text = "Add New Student";   // CREATE mode
                    chkActive.Checked = true;
                }
            }
        }

        private void BindCourses()
        {
            string[] defaults = { "B.Tech", "BCA", "MCA", "M.Sc", "MBA", "B.Sc" };

            ddlCourse.Items.Clear();
            ddlCourse.Items.Add(new ListItem("-- Select --", ""));

            foreach (string c in defaults)
            {
                ddlCourse.Items.Add(new ListItem(c, c));
            }
        }

        // ---------- READ (single record for editing) ----------
        private void LoadStudent(int id)
        {
            Student s = StudentDAL.GetById(id);

            if (s == null)
            {
                lblFormTitle.Text = "Student Not Found";
                lblFormStatus.Text = "No student exists with id " + id + ".";
                lblFormStatus.CssClass = "msg msg-error";
                btnSave.Enabled = false;
                return;
            }

            lblFormTitle.Text = "Edit Student #" + s.StudentId;
            txtName.Text = s.FullName;
            txtEmail.Text = s.Email;
            txtPhone.Text = s.Phone;
            ddlCourse.SelectedValue = s.Course;
            rblGender.SelectedValue = string.IsNullOrEmpty(s.Gender) ? "Other" : s.Gender;
            txtMarks.Text = s.Marks.ToString();
            chkActive.Checked = s.IsActive;
        }

        // ---------- CREATE / UPDATE ----------
        protected void btnSave_Click(object sender, EventArgs e)
        {
            // Always re-check validation on the server (client checks can be bypassed).
            if (!Page.IsValid)
            {
                lblFormStatus.Text = "Please correct the highlighted fields.";
                lblFormStatus.CssClass = "msg msg-error";
                return;
            }

            Student s = new Student();
            s.FullName = txtName.Text.Trim();
            s.Email = txtEmail.Text.Trim();
            s.Phone = txtPhone.Text.Trim();
            s.Gender = rblGender.SelectedValue;
            s.Course = ddlCourse.SelectedValue;
            s.Marks = int.Parse(txtMarks.Text);
            s.IsActive = chkActive.Checked;

            try
            {
                if (EditId > 0)
                {
                    // UPDATE
                    s.StudentId = EditId;
                    bool updated = StudentDAL.Update(s);
                    lblFormStatus.Text = updated ? "✅ Student updated successfully!" : "Update failed - record not found.";
                }
                else
                {
                    // CREATE
                    int newId = StudentDAL.Insert(s);
                    lblFormStatus.Text = "✅ Student created with ID #" + newId + "!";
                }

                lblFormStatus.CssClass = "msg msg-ok";

                // Redirect to the list (Post/Redirect/Get prevents duplicate saves on refresh).
                Response.Redirect("Students.aspx?saved=" + (EditId > 0 ? "updated" : "added"));
            }
            catch (Exception ex)
            {
                lblFormStatus.Text = "Database error: " + ex.Message;
                lblFormStatus.CssClass = "msg msg-error";
            }
        }
    }
}
