using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Adds a comment to a defense the examiner attended (AddCommentsGrade).</summary>
    public partial class AddComment : PortalPage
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
            if (!ExaminerDefenses.Parse(Defense.SelectedValue, out serial, out date))
            {
                ShowError("Choose a defense.");
                return;
            }

            int changed = 0;
            bool ok = Try(delegate
            {
                changed = Db.Execute("AddCommentsGrade",
                    Db.In("@ThesisSerialNo", SqlDbType.Int, serial),
                    Db.In("@DefenseDate", SqlDbType.DateTime, date),
                    Db.In("@comments", SqlDbType.VarChar, Comment.Text.Trim()));
            });
            if (!ok) return;

            if (changed > 0)
            {
                ShowSuccess("Your comment on the defense of thesis no. " + serial + " was saved.");
                Comment.Text = "";
            }
            else
            {
                ShowError("The defense was not found.");
            }
        }
    }
}
