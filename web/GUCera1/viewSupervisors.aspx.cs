using System;

namespace GUCera1
{
    /// <summary>Lists all supervisors (AdminListSup).</summary>
    public partial class viewSupervisors : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Admin; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            Grid.DataSource = Fetch("AdminListSup");
            Grid.DataBind();
        }
    }
}
