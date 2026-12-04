using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Shows the examiner's details (ViewExaminerProfile) and saves changes (editExaminerProfile).</summary>
    public partial class ExaminerUpdateData : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Examiner; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            DataRow row = FirstRow(Fetch("ViewExaminerProfile", Db.In("@examID", SqlDbType.Int, UserId)));
            if (row == null) return;

            // The table holds one name column. The procedure takes first and last name.
            string name = Text(row["name"]);
            int space = name.IndexOf(' ');
            FirstName.Text = space < 0 ? name : name.Substring(0, space);
            LastName.Text = space < 0 ? "" : name.Substring(space + 1).Trim();
            Email.Text = Text(row["email"]);
            FieldOfWork.Text = Text(row["fieldOfWork"]);
            National.SelectedValue = row["isNational"] != DBNull.Value && Convert.ToBoolean(row["isNational"]) ? "1" : "0";
        }

        protected void Save_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;
            if (NewPassword.Text != ConfirmPassword.Text)
            {
                ShowError("The two passwords are not the same.");
                return;
            }

            bool saved = Try(delegate
            {
                // editExaminerProfile always writes the password column. When no new
                // password was typed, the stored hash is written back unchanged.
                string hash = NewPassword.Text.Length > 0
                    ? PasswordHasher.Hash(NewPassword.Text)
                    : Text(FirstRow(Db.Query("userCredentials", Db.In("@id", SqlDbType.Int, UserId)))["password"]);

                Db.Execute("editExaminerProfile",
                    Db.In("@examID", SqlDbType.Int, UserId),
                    Db.In("@isNational", SqlDbType.Bit, National.SelectedValue == "1"),
                    Db.In("@firstName", SqlDbType.VarChar, FirstName.Text.Trim()),
                    Db.In("@lastName", SqlDbType.VarChar, LastName.Text.Trim()),
                    Db.In("@password", SqlDbType.VarChar, hash),
                    Db.In("@fieldOfWork", SqlDbType.VarChar, FieldOfWork.Text.Trim()),
                    Db.In("@email", SqlDbType.VarChar, Email.Text.Trim()));
            }, "Another account already uses this email.");

            if (saved)
            {
                string name = FirstName.Text.Trim() + " " + LastName.Text.Trim();
                SetUserName(name.Length > 20 ? name.Substring(0, 20) : name);
                ShowSuccess("Your profile was saved.");
            }
        }
    }
}
