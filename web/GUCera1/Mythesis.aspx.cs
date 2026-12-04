using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Lists the student's theses (StudentViewAllTheses).</summary>
    public partial class Mythesis : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Student; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            Grid.DataSource = Fetch("StudentViewAllTheses", Db.In("@studentID", SqlDbType.Int, UserId));
            Grid.DataBind();
        }
    }
}
