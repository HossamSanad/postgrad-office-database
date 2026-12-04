using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Lists a non-GUC student's courses and grades (ViewCoursesGrades) and the courses on offer (availableCourses).</summary>
    public partial class ViewCoursesGrades : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Student; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            // Only non-GUC students take courses.
            if (IsGucian)
            {
                Response.Redirect(HomeFor(UserRole));
                return;
            }

            Grades.DataSource = Fetch("ViewCoursesGrades", Db.In("@studentID", SqlDbType.Int, UserId));
            Grades.DataBind();
            Courses.DataSource = Fetch("availableCourses");
            Courses.DataBind();
        }
    }
}
