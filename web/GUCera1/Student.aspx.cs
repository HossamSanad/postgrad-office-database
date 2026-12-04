using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Student home page: a few counts and links to the student pages.</summary>
    public partial class Student : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Student; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            ThesisCount.Text = Count("StudentViewAllTheses");
            ReportCount.Text = Count("StudentViewProgressReports");
            UpcomingCount.Text = Count("ViewUpcomingInstallments");
            MissedCount.Text = Count("ViewMissedInstallments");
            CoursesLink.Visible = !IsGucian;
        }

        private string Count(string procedure)
        {
            return Fetch(procedure, Db.In("@studentID", SqlDbType.Int, UserId)).Rows.Count.ToString();
        }
    }
}
