using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Lists the progress reports of the supervisor's students (SupViewProgressReports) and evaluates one (EvaluateProgressReport).</summary>
    public partial class evaluateReport : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Supervisor; } }

        protected void Evaluate_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            string[] key = Report.SelectedValue.Split('|');
            int changed = 0;
            bool ok = Try(delegate
            {
                changed = Db.Execute("EvaluateProgressReport",
                    Db.In("@supervisorID", SqlDbType.Int, UserId),
                    Db.In("@thesisSerialNo", SqlDbType.Int, int.Parse(key[0])),
                    Db.In("@progressReportNo", SqlDbType.Int, int.Parse(key[1])),
                    Db.In("@evaluation", SqlDbType.Int, int.Parse(Evaluation.SelectedValue)));
            });
            if (!ok) return;

            if (changed > 0)
            {
                ShowSuccess("Report " + key[1] + " of thesis no. " + key[0] + " was evaluated " + Evaluation.SelectedValue + ".");
                Evaluation.SelectedValue = "";
            }
            else
            {
                ShowError("The report was not evaluated. It may have been removed.");
            }
        }

        protected override void OnPreRender(EventArgs e)
        {
            base.OnPreRender(e);

            DataTable reports = Fetch("SupViewProgressReports", Db.In("@supervisorID", SqlDbType.Int, UserId));
            AddColumn(reports, "thesisText", delegate(DataRow r) { return "No. " + Text(r["thesisSerialNumber"]) + ": " + Text(r["title"]); });
            AddColumn(reports, "student", delegate(DataRow r) { return Text(r["firstName"]) + " " + Text(r["lastName"]); });
            AddColumn(reports, "evalText", delegate(DataRow r) { return EvaluationText(r["eval"]); });
            Grid.DataSource = reports;
            Grid.DataBind();

            string selected = Report.SelectedValue;
            Fill(Report, reports,
                delegate(DataRow r) { return Text(r["thesisSerialNumber"]) + "|" + Text(r["no"]); },
                delegate(DataRow r) { return "Report " + Text(r["no"]) + " of thesis no. " + Text(r["thesisSerialNumber"]) + " (" + Text(r["firstName"]) + " " + Text(r["lastName"]) + ")"; },
                reports.Rows.Count == 0 ? "There are no reports yet" : "Choose a report");
            Select(Report, selected);
        }
    }
}
