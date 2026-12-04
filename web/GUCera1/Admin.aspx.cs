using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Admin home page: counts (AdminViewOnGoingTheses and the list procedures) and links to the admin pages.</summary>
    public partial class Admin : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Admin; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            Try(delegate
            {
                var ongoing = Db.Out("@thesesCount", SqlDbType.Int);
                Db.Execute("AdminViewOnGoingTheses", ongoing);
                OngoingCount.Text = Text(ongoing.Value);
            });
            ThesisCount.Text = Fetch("AdminViewAllTheses").Rows.Count.ToString();
            SupervisorCount.Text = Fetch("AdminListSup").Rows.Count.ToString();
            CourseCount.Text = Fetch("availableCourses").Rows.Count.ToString();
        }
    }
}
