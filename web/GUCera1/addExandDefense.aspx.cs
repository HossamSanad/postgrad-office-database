using System;
using System.Data;

namespace GUCera1
{
    /// <summary>
    /// Supervisor defense page. Lists the defenses of the supervisor's theses
    /// (SupViewDefenses), adds a defense (AddDefenseGucian or
    /// AddDefenseNonGucian), adds an examiner to a defense (AddExaminer) and
    /// copies the defense grade to the thesis (AddGrade).
    /// </summary>
    public partial class addExandDefense : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Supervisor; } }

        protected void AddDefense_Click(object sender, EventArgs e)
        {
            Validate("Defense");
            if (!IsValid) return;

            DateTime date;
            TimeSpan time;
            if (!ParseDate(DefenseDate.Text, out date) || !ParseTime(DefenseTime.Text, out time))
            {
                ShowError("The date or time is not valid.");
                return;
            }
            DateTime when = date.Add(time);

            // The list value is "serial|1" for a GUC student's thesis and "serial|0" otherwise.
            string[] key = Thesis.SelectedValue.Split('|');
            int serial = int.Parse(key[0]);
            bool gucian = key[1] == "1";

            int changed = 0;
            bool ok = Try(delegate
            {
                changed = Db.Execute(gucian ? "AddDefenseGucian" : "AddDefenseNonGucian",
                    Db.In("@ThesisSerialNo", SqlDbType.Int, serial),
                    Db.In("@DefenseDate", SqlDbType.DateTime, when),
                    Db.In("@DefenseLocation", SqlDbType.VarChar, Location.Text.Trim()));
            }, "This thesis already has a defense at that date and time.");
            if (!ok) return;

            if (changed > 0)
            {
                ShowSuccess("The defense of thesis no. " + serial + " on " + DateTimeText(when) + " was added. You can add examiners to it below.");
                Location.Text = "";
                pendingDefense = serial + "|" + DateKey(when);
            }
            else
            {
                ShowError("The defense was not added. A non-GUC student needs a grade of 50 or more in every course before a defense.");
            }
        }

        protected void AddExaminer_Click(object sender, EventArgs e)
        {
            Validate("Examiner");
            if (!IsValid) return;

            string[] key = Defense.SelectedValue.Split('|');
            int serial = int.Parse(key[0]);
            DateTime when;
            if (!ParseDateKey(key[1], out when))
            {
                ShowError("Choose a defense.");
                return;
            }

            string email = ExaminerEmail.Text.Trim();
            Try(delegate
            {
                DataRow existing = FirstRow(Db.Query("userCredentials", Db.In("@email", SqlDbType.VarChar, email)));
                bool isExaminer = existing != null && existing["type"] != DBNull.Value
                    && (Role)Convert.ToInt32(existing["type"]) == Role.Examiner;

                if (existing != null && !isExaminer)
                {
                    ShowError("This email belongs to an account that is not an examiner.");
                    return;
                }
                if (!isExaminer && (ExaminerName.Text.Trim().Length == 0 || FieldOfWork.Text.Trim().Length == 0 || ExaminerPassword.Text.Length == 0))
                {
                    ShowError("No examiner is registered with this email. Enter a name, a field of work and a first password to create the account.");
                    return;
                }

                // For a registered examiner the procedure ignores name, password, field and nationality.
                Db.Execute("AddExaminer",
                    Db.In("@ThesisSerialNo", SqlDbType.Int, serial),
                    Db.In("@DefenseDate", SqlDbType.DateTime, when),
                    Db.In("@ExaminerName", SqlDbType.VarChar, isExaminer ? "" : ExaminerName.Text.Trim()),
                    Db.In("@Password", SqlDbType.VarChar, isExaminer ? "" : PasswordHasher.Hash(ExaminerPassword.Text)),
                    Db.In("@National", SqlDbType.Bit, National.SelectedValue == "1"),
                    Db.In("@fieldOfWork", SqlDbType.VarChar, isExaminer ? "" : FieldOfWork.Text.Trim()),
                    Db.In("@email", SqlDbType.VarChar, email));

                ShowSuccess(isExaminer
                    ? "The registered examiner " + Text(existing["name"]) + " was added to the defense."
                    : "An examiner account was created for " + ExaminerName.Text.Trim() + " and added to the defense.");
                ExaminerEmail.Text = "";
                ExaminerName.Text = "";
                FieldOfWork.Text = "";
            });
        }

        protected void CopyGrade_Click(object sender, EventArgs e)
        {
            Validate("Grade");
            if (!IsValid) return;

            int serial = int.Parse(GradeThesis.SelectedValue);
            bool ok = Try(delegate
            {
                Db.Execute("AddGrade", Db.In("@ThesisSerialNo", SqlDbType.Int, serial));
            });
            if (ok)
                ShowSuccess("The grade of thesis no. " + serial + " was set from its defense.");
        }

        private string pendingDefense;

        protected override void OnPreRender(EventArgs e)
        {
            base.OnPreRender(e);

            DataTable theses = Fetch("ViewSupStudentsYears", Db.In("@supervisorID", SqlDbType.Int, UserId));
            string selectedThesis = Thesis.SelectedValue;
            Fill(Thesis, theses,
                delegate(DataRow r) { return Text(r["serialNumber"]) + "|" + (Convert.ToBoolean(r["gucian"]) ? "1" : "0"); },
                delegate(DataRow r) { return "No. " + Text(r["serialNumber"]) + ": " + Text(r["title"]); },
                theses.Rows.Count == 0 ? "You have no theses yet" : "Choose a thesis");
            Select(Thesis, selectedThesis);

            DataTable defenses = Fetch("SupViewDefenses", Db.In("@supervisorID", SqlDbType.Int, UserId));
            AddColumn(defenses, "thesisText", delegate(DataRow r) { return "No. " + Text(r["serialNumber"]) + ": " + Text(r["title"]); });
            Grid.DataSource = defenses;
            Grid.DataBind();

            string selectedDefense = pendingDefense ?? Defense.SelectedValue;
            Fill(Defense, defenses,
                delegate(DataRow r) { return Text(r["serialNumber"]) + "|" + DateKey(r["date"]); },
                delegate(DataRow r) { return "Thesis no. " + Text(r["serialNumber"]) + " on " + DateTimeText(r["date"]); },
                defenses.Rows.Count == 0 ? "There are no defenses yet" : "Choose a defense");
            Select(Defense, selectedDefense);

            // Only theses that have a graded defense can take the grade over.
            string selectedGrade = GradeThesis.SelectedValue;
            DataTable graded = defenses.Clone();
            foreach (DataRow row in defenses.Rows)
                if (row["grade"] != DBNull.Value) graded.ImportRow(row);
            Fill(GradeThesis, graded,
                delegate(DataRow r) { return Text(r["serialNumber"]); },
                delegate(DataRow r) { return "No. " + Text(r["serialNumber"]) + ": " + Text(r["title"]) + " (defense grade " + Text(r["grade"]) + ")"; },
                graded.Rows.Count == 0 ? "No defense has a grade yet" : "Choose a thesis");
            Select(GradeThesis, selectedGrade);
        }
    }
}
