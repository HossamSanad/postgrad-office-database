using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Adds an empty progress report to one of the student's theses (AddProgressReport).</summary>
    public partial class AddProgressReport : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Student; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            DataTable theses = Fetch("StudentViewAllTheses", Db.In("@studentID", SqlDbType.Int, UserId));
            Fill(Thesis, theses,
                delegate(DataRow r) { return Text(r["serialNumber"]); },
                delegate(DataRow r) { return "No. " + Text(r["serialNumber"]) + ": " + Text(r["title"]); },
                theses.Rows.Count == 0 ? "You have no thesis yet" : "Choose a thesis");
            ReportDate.Text = DateText(DateTime.Today);
        }

        protected void Add_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            DateTime date;
            if (!ParseDate(ReportDate.Text, out date))
            {
                ShowError("The report date is not a valid date.");
                return;
            }

            // The list only holds the student's own theses, and the view
            // state is protected, so the chosen value is one of them.
            bool added = Try(delegate
            {
                Db.Execute("AddProgressReport",
                    Db.In("@thesisSerialNo", SqlDbType.Int, int.Parse(Thesis.SelectedValue)),
                    Db.In("@progressReportDate", SqlDbType.Date, date),
                    Db.In("@studentID", SqlDbType.Int, UserId),
                    Db.In("@progressReportNo", SqlDbType.Int, int.Parse(ReportNo.Text.Trim())));
            }, "You already have a report with this number. Choose another number.");

            if (added)
                Response.Redirect("~/ProgressReport.aspx?added=1");
        }
    }
}
