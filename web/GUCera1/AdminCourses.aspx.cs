using System;
using System.Data;
using System.Web.UI.WebControls;

namespace GUCera1
{
    /// <summary>
    /// Admin course page. Lists courses (availableCourses), adds a course
    /// (AddCourse), enrols a non-GUC student (linkCourseStudent), records a
    /// grade (addStudentCourseGrade) and lists the students of a course
    /// (AdminListNonGucianCourse).
    /// </summary>
    public partial class AdminCourses : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Admin; } }

        protected void AddCourse_Click(object sender, EventArgs e)
        {
            Validate("AddCourse");
            if (!IsValid) return;

            string code = Code.Text.Trim();
            bool ok = Try(delegate
            {
                Db.Execute("AddCourse",
                    Db.In("@courseCode", SqlDbType.VarChar, code),
                    Db.In("@creditHrs", SqlDbType.Int, int.Parse(CreditHours.Text.Trim())),
                    Db.InDecimal("@fees", decimal.Parse(Fees.Text.Trim()), 18, 0));
            });
            if (!ok) return;

            ShowSuccess("Course " + code + " was added.");
            Code.Text = "";
            CreditHours.Text = "";
            Fees.Text = "";
        }

        protected void Enrol_Click(object sender, EventArgs e)
        {
            Validate("Enrol");
            if (!IsValid) return;

            int student = int.Parse(EnrolStudent.Text.Trim());
            int changed = 0;
            bool ok = Try(delegate
            {
                changed = Db.Execute("linkCourseStudent",
                    Db.In("@courseID", SqlDbType.Int, int.Parse(EnrolCourse.SelectedValue)),
                    Db.In("@studentID", SqlDbType.Int, student));
            }, "This student is already enrolled in the course.");
            if (!ok) return;

            if (changed > 0)
            {
                ShowSuccess("Student no. " + student + " was enrolled in " + EnrolCourse.SelectedItem.Text + ".");
                EnrolStudent.Text = "";
            }
            else
            {
                ShowError("The student was not enrolled. There is no non-GUC student with this number.");
            }
        }

        protected void Grade_Click(object sender, EventArgs e)
        {
            Validate("Grade");
            if (!IsValid) return;

            int student = int.Parse(GradeStudent.Text.Trim());
            int changed = 0;
            bool ok = Try(delegate
            {
                changed = Db.Execute("addStudentCourseGrade",
                    Db.In("@courseID", SqlDbType.Int, int.Parse(GradeCourse.SelectedValue)),
                    Db.In("@studentID", SqlDbType.Int, student),
                    Db.InDecimal("@grade", decimal.Parse(Grade.Text.Trim()), 18, 0));
            });
            if (!ok) return;

            if (changed > 0)
            {
                ShowSuccess("The grade of student no. " + student + " in " + GradeCourse.SelectedItem.Text + " was saved.");
                GradeStudent.Text = "";
                Grade.Text = "";
            }
            else
            {
                ShowError("The grade was not saved. This student is not enrolled in the course.");
            }
        }

        private bool showStudents;

        protected void List_Click(object sender, EventArgs e)
        {
            Validate("List");
            if (!IsValid) return;
            showStudents = true;
        }

        protected override void OnPreRender(EventArgs e)
        {
            base.OnPreRender(e);

            DataTable courses = Fetch("availableCourses");
            Courses.DataSource = courses;
            Courses.DataBind();

            foreach (DropDownList list in new DropDownList[] { EnrolCourse, GradeCourse, ListCourse })
            {
                string selected = list.SelectedValue;
                Fill(list, courses,
                    delegate(DataRow r) { return Text(r["id"]); },
                    delegate(DataRow r) { return Text(r["code"]) + " (no. " + Text(r["id"]) + ")"; },
                    courses.Rows.Count == 0 ? "There are no courses yet" : "Choose a course");
                Select(list, selected);
            }

            // Bound here, after the click handlers, so a grade saved in this request is included.
            StudentsPanel.Visible = showStudents || (IsPostBack && ViewState["listCourse"] != null && ListCourse.SelectedValue == (string)ViewState["listCourse"]);
            if (showStudents) ViewState["listCourse"] = ListCourse.SelectedValue;
            if (StudentsPanel.Visible)
            {
                Students.DataSource = Fetch("AdminListNonGucianCourse", Db.In("@courseID", SqlDbType.Int, int.Parse(ListCourse.SelectedValue)));
                Students.DataBind();
            }
        }
    }
}
