using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MiniWebApp
{
    public partial class Students : BasePage
    {
        // ViewState keeps the current sort expression across postbacks.
        private string SortExpression
        {
            get { return ViewState["SortExpr"] as string ?? "StudentId"; }
            set { ViewState["SortExpr"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Message shown after a redirect from the Add/Edit form.
                string saved = Request.QueryString["saved"];
                if (saved == "added")
                {
                    lblStatus.Text = "✅ New student added successfully!";
                    lblStatus.CssClass = "msg msg-ok";
                }
                else if (saved == "updated")
                {
                    lblStatus.Text = "✅ Student updated successfully!";
                    lblStatus.CssClass = "msg msg-ok";
                }

                BindGrid();
            }
        }

        // ---------- READ ----------
        private void BindGrid()
        {
            try
            {
                string filterBy = ddlFilterBy.SelectedValue;
                string searchText = txtSearch.Text.Trim();

                List<Student> list = StudentDAL.GetAll(filterBy, searchText);

                gvStudents.DataSource = list;
                gvStudents.DataBind();

                litCount.Text = "&nbsp;|&nbsp; <b>" + list.Count + "</b> record(s) found.";
            }
            catch (Exception ex)
            {
                lblStatus.Text = "Database error: " + ex.Message;
                lblStatus.CssClass = "msg msg-error";
            }
        }

        // ---------- Sorting (SqlDataAdapter/DataReader style in-memory sort) ----------
        protected void gvStudents_Sorting(object sender, GridViewSortEventArgs e)
        {
            if (SortExpression == e.SortExpression)
            {
                // Toggle direction on repeated clicks of the same header.
                SortExpression = e.SortExpression + " DESC";
            }
            else
            {
                SortExpression = e.SortExpression;
            }

            try
            {
                List<Student> list = StudentDAL.GetAll(ddlFilterBy.SelectedValue, txtSearch.Text.Trim());

                // LINQ-to-Objects style sort of the fetched list.
                string col = SortExpression.EndsWith(" DESC")
                    ? SortExpression.Replace(" DESC", "")
                    : SortExpression;
                bool desc = SortExpression.EndsWith(" DESC");

                list.Sort((a, b) =>
                {
                    int result = System.Collections.Comparer.Default.Compare(GetComparable(a, col), GetComparable(b, col));
                    return desc ? -result : result;
                });

                gvStudents.DataSource = list;
                gvStudents.DataBind();
            }
            catch (Exception ex)
            {
                lblStatus.Text = "Sorting failed: " + ex.Message;
            }
        }

        private static object GetComparable(Student s, string col)
        {
            switch (col)
            {
                case "FullName": return s.FullName;
                case "Email": return s.Email;
                case "Course": return s.Course;
                case "Marks": return s.Marks;
                default: return s.StudentId;
            }
        }

        // ---------- Paging ----------
        protected void gvStudents_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvStudents.PageIndex = e.NewPageIndex;
            BindGrid();
        }

        // ---------- DELETE ----------
        protected void gvStudents_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvStudents.DataKeys[e.RowIndex].Value);

            try
            {
                bool ok = StudentDAL.Delete(id);
                lblStatus.Text = ok
                    ? "Student #" + id + " deleted successfully."
                    : "Record #" + id + " not found.";
                lblStatus.CssClass = "msg msg-ok";
                BindGrid();     // refresh after delete
            }
            catch (Exception ex)
            {
                lblStatus.Text = "Delete failed: " + ex.Message;
                lblStatus.CssClass = "msg msg-error";
            }
        }

        // Client-side confirmation before deleting (JavaScript + server control).
        protected void gvStudents_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                LinkButton del = e.Row.FindControl("DeleteLinkButton") as LinkButton;
                if (del != null)
                {
                    del.OnClientClick = "return confirm('Are you sure you want to delete this student?');";
                }
            }
        }

        // ---------- Search ----------
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            gvStudents.PageIndex = 0;
            BindGrid();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            gvStudents.PageIndex = 0;
            BindGrid();
        }
    }
}
