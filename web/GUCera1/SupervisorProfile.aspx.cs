using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Shows the supervisor's profile (SupViewProfile) and updates name and faculty (UpdateSupProfile).</summary>
    public partial class SupervisorProfile : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Supervisor; } }

        protected void Save_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            bool saved = Try(delegate
            {
                Db.Execute("UpdateSupProfile",
                    Db.In("@supervisorID", SqlDbType.Int, UserId),
                    Db.In("@name", SqlDbType.VarChar, FullName.Text.Trim()),
                    Db.In("@faculty", SqlDbType.VarChar, Faculty.Text.Trim()));
            });

            if (saved)
            {
                SetUserName(FullName.Text.Trim());
                ShowSuccess("Your profile was saved.");
            }
        }

        protected override void OnPreRender(EventArgs e)
        {
            base.OnPreRender(e);

            DataRow row = FirstRow(Fetch("SupViewProfile", Db.In("@supervisorID", SqlDbType.Int, UserId)));
            if (row == null) return;
            IdText.Text = Text(row["id"]);
            NameText.Text = Text(row["name"]);
            EmailText.Text = Text(row["email"]);
            FacultyText.Text = Text(row["faculty"]);
            if (!IsPostBack)
            {
                FullName.Text = Text(row["name"]);
                Faculty.Text = Text(row["faculty"]);
            }
        }
    }
}
