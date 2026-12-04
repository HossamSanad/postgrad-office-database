using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Two admin lists: accepted publications (AdminListAcceptPublication) and defenses with examiner and supervisor (ViewExamSupDefense).</summary>
    public partial class AdminReports : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Admin; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            Publications.DataSource = Fetch("AdminListAcceptPublication");
            Publications.DataBind();

            // ViewExamSupDefense takes a date but does not use it. Its result has
            // two columns called "name", so the columns are renamed by position.
            Defenses.DataSource = Db.Rename(
                Fetch("ViewExamSupDefense", Db.In("@defenseDate", SqlDbType.DateTime, DateTime.Now)),
                "thesis", "date", "examiner", "supervisor");
            Defenses.DataBind();
        }
    }
}
