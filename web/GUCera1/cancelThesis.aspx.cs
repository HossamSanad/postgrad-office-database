using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Cancels one of the supervisor's theses if its latest progress report is evaluated 0 (CancelThesis).</summary>
    public partial class cancelThesis : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Supervisor; } }

        protected void Cancel_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;
            if (!Confirm.Checked)
            {
                ShowError("Tick the box to confirm that the thesis should be deleted.");
                return;
            }

            int serial = int.Parse(Thesis.SelectedValue);
            string title = Thesis.SelectedItem.Text;

            // CancelThesis reports nothing back. The rows it changed tell whether the thesis was deleted.
            int changed = 0;
            bool ok = Try(delegate
            {
                changed = Db.Execute("CancelThesis", Db.In("@ThesisSerialNo", SqlDbType.Int, serial));
            });
            if (!ok) return;

            if (changed > 0)
                ShowSuccess("Thesis " + title + " was cancelled.");
            else
                ShowError("The thesis was not cancelled. Its latest progress report is not evaluated 0.");
            Confirm.Checked = false;
        }

        protected override void OnPreRender(EventArgs e)
        {
            base.OnPreRender(e);

            DataTable theses = Fetch("ViewSupStudentsYears", Db.In("@supervisorID", SqlDbType.Int, UserId));
            string selected = Thesis.SelectedValue;
            Fill(Thesis, theses,
                delegate(DataRow r) { return Text(r["serialNumber"]); },
                delegate(DataRow r) { return "No. " + Text(r["serialNumber"]) + ": " + Text(r["title"]); },
                theses.Rows.Count == 0 ? "You have no theses" : "Choose a thesis");
            Select(Thesis, selected);
        }
    }
}
