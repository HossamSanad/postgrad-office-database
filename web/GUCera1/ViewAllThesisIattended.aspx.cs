using System;
using System.Data;
using System.Data.SqlClient;

namespace GUCera1
{
    /// <summary>Lists the theses whose defense the examiner attended (listThesisAttendedExaminer).</summary>
    public partial class ViewAllThesisIattended : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Examiner; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            Try(delegate
            {
                Grid.DataSource = ExaminerDefenses.Load(UserId);
                Grid.DataBind();
            });
        }
    }
}
