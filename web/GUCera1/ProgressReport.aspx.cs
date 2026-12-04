using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Lists the student's progress reports (StudentViewProgressReports) and links to the add and fill pages.</summary>
    public partial class ProgressReport : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Student; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Request.QueryString["added"] == "1")
                ShowSuccess("The progress report was added. Fill it in when you are ready.");
            if (!IsPostBack && Request.QueryString["filled"] == "1")
                ShowSuccess("The progress report was filled in.");

            DataTable reports = Fetch("StudentViewProgressReports", Db.In("@studentID", SqlDbType.Int, UserId));
            AddColumn(reports, "thesisText", delegate(DataRow r) { return "No. " + Text(r["thesisSerialNumber"]) + ": " + Text(r["title"]); });
            AddColumn(reports, "evalText", delegate(DataRow r) { return EvaluationText(r["eval"]); });
            Grid.DataSource = reports;
            Grid.DataBind();
        }
    }
}
