using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Gives a grade to a defense the examiner attended (AddDefenseGrade).</summary>
    public partial class AddGrade : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Examiner; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            Try(delegate
            {
                ExaminerDefenses.Fill(Defense, ExaminerDefenses.Load(UserId));
                Select(Defense, Request.QueryString["thesis"] + "|" + Request.QueryString["date"]);
            });
        }

        protected void Save_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            int serial;
            DateTime date;
            decimal grade;
            if (!ExaminerDefenses.Parse(Defense.SelectedValue, out serial, out date) || !ParseDecimal(Grade.Text, out grade))
            {
                ShowError("Choose a defense and enter a grade.");
                return;
            }

            int changed = 0;
            bool ok = Try(delegate
            {
                changed = Db.Execute("AddDefenseGrade",
                    Db.In("@ThesisSerialNo", SqlDbType.Int, serial),
                    Db.In("@DefenseDate", SqlDbType.DateTime, date),
                    Db.InDecimal("@grade", grade, 4, 2));
            });
            if (!ok) return;

            if (changed > 0)
            {
                ShowSuccess("The defense of thesis no. " + serial + " was graded " + grade.ToString("0.##") + ".");
                Grade.Text = "";
            }
            else
            {
                ShowError("The defense was not found.");
            }
        }
    }
}
