using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Shows one supervisor to an admin (AdminViewSupervisorProfile).</summary>
    public partial class AdminSupervisorProfile : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Admin; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            int id;
            DataRow row = null;
            if (int.TryParse(Request.QueryString["id"], out id))
                row = FirstRow(Fetch("AdminViewSupervisorProfile", Db.In("@supId", SqlDbType.Int, id)));

            ProfilePanel.Visible = row != null;
            if (row == null)
            {
                ShowError("There is no supervisor with this number.");
                return;
            }
            IdText.Text = Text(row["id"]);
            NameText.Text = Text(row["name"]);
            EmailText.Text = Text(row["email"]);
            FacultyText.Text = Text(row["faculty"]);
        }
    }
}
