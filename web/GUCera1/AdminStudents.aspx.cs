using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Lists students with an ongoing thesis and their supervisors (AdminViewStudentThesisBySupervisor).</summary>
    public partial class AdminStudents : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Admin; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            DataTable students = Fetch("AdminViewStudentThesisBySupervisor");
            if (students.Columns.Count > 0)
                students.DefaultView.Sort = "name, firstName";
            Grid.DataSource = students.Columns.Count > 0 ? (object)students.DefaultView : students;
            Grid.DataBind();
        }
    }
}
