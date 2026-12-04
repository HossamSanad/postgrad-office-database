using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Fills in the state and description of one of the student's progress reports (FillProgressReport).</summary>
    public partial class FillProgressReport : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Student; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            DataTable reports = Fetch("StudentViewProgressReports", Db.In("@studentID", SqlDbType.Int, UserId));
            Fill(Report, reports,
                delegate(DataRow r) { return Text(r["thesisSerialNumber"]) + "|" + Text(r["no"]); },
                delegate(DataRow r) { return "Report " + Text(r["no"]) + " of thesis no. " + Text(r["thesisSerialNumber"]) + ": " + Text(r["title"]); },
                reports.Rows.Count == 0 ? "You have no reports yet" : "Choose a report");
        }

        protected void Fill_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            string[] key = Report.SelectedValue.Split('|');
            int changed = 0;
            bool ok = Try(delegate
            {
                changed = Db.Execute("FillProgressReport",
                    Db.In("@thesisSerialNo", SqlDbType.Int, int.Parse(key[0])),
                    Db.In("@progressReportNo", SqlDbType.Int, int.Parse(key[1])),
                    Db.In("@state", SqlDbType.Int, int.Parse(State.Text.Trim())),
                    Db.In("@description", SqlDbType.VarChar, Description.Text.Trim()),
                    Db.In("@studentID", SqlDbType.Int, UserId));
            });
            if (!ok) return;

            if (changed > 0)
                Response.Redirect("~/ProgressReport.aspx?filled=1");
            else
                ShowError("The report was not found. It may have been removed.");
        }
    }
}
