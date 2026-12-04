using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Lists the publications of one of the supervisor's students (ViewAStudentPublications).</summary>
    public partial class publications : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Supervisor; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            DataTable students = Fetch("ViewSupStudentsYears", Db.In("@supervisorID", SqlDbType.Int, UserId));
            Fill(StudentList, students,
                delegate(DataRow r) { return Text(r["studentId"]); },
                delegate(DataRow r) { return Text(r["firstName"]) + " " + Text(r["lastName"]) + " (no. " + Text(r["studentId"]) + ")"; },
                students.Rows.Count == 0 ? "You have no students yet" : "Choose a student");
        }

        protected void Show_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            DataTable result = Fetch("ViewAStudentPublications", Db.In("@StudentID", SqlDbType.Int, int.Parse(StudentList.SelectedValue)));
            AddColumn(result, "acceptedText", delegate(DataRow r) { return YesNo(r["accepted"]); });
            ResultHeading.Text = "Publications of " + StudentList.SelectedItem.Text;
            Grid.DataSource = result;
            Grid.DataBind();
            ResultPanel.Visible = true;
        }
    }
}
