using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Edits the student's profile (editMyProfile) and, for GUC students, the undergraduate ID (addUndergradID).</summary>
    public partial class EditStudentProfile : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Student; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            UndergradPanel.Visible = IsGucian;
            if (IsPostBack) return;

            DataRow row = FirstRow(Fetch("viewMyProfile", Db.In("@studentId", SqlDbType.Int, UserId)));
            if (row == null) return;
            FirstName.Text = Text(row["firstName"]);
            LastName.Text = Text(row["lastName"]);
            Email.Text = Text(row["email"]);
            Address.Text = Text(row["address"]);
            Select(Degree, Text(row["type"]));
            if (IsGucian)
                UndergradId.Text = Text(row["undergradID"]);
        }

        protected void Save_Click(object sender, EventArgs e)
        {
            Validate("Profile");
            if (!IsValid) return;

            bool saved = Try(delegate
            {
                // editMyProfile always writes the password column. When no new
                // password was typed, the stored hash is written back unchanged.
                string hash = NewPassword.Text.Length > 0
                    ? PasswordHasher.Hash(NewPassword.Text)
                    : Text(FirstRow(Db.Query("userCredentials", Db.In("@id", SqlDbType.Int, UserId)))["password"]);

                Db.Execute("editMyProfile",
                    Db.In("@studentID", SqlDbType.Int, UserId),
                    Db.In("@firstName", SqlDbType.VarChar, FirstName.Text.Trim()),
                    Db.In("@lastName", SqlDbType.VarChar, LastName.Text.Trim()),
                    Db.In("@password", SqlDbType.VarChar, hash),
                    Db.In("@email", SqlDbType.VarChar, Email.Text.Trim()),
                    Db.In("@address", SqlDbType.VarChar, Address.Text.Trim()),
                    Db.In("@type", SqlDbType.VarChar, Degree.SelectedValue.Length > 0 ? Degree.SelectedValue : null));
            }, "Another account already uses this email.");

            if (saved)
            {
                SetUserName(FirstName.Text.Trim() + " " + LastName.Text.Trim());
                Response.Redirect("~/ViewStudentProfile.aspx?saved=1");
            }
        }

        protected void SaveUndergrad_Click(object sender, EventArgs e)
        {
            Validate("Undergrad");
            if (!IsValid || !IsGucian) return;

            bool saved = Try(delegate
            {
                Db.Execute("addUndergradID",
                    Db.In("@studentID", SqlDbType.Int, UserId),
                    Db.In("@undergradID", SqlDbType.VarChar, UndergradId.Text.Trim()));
            });

            if (saved)
                ShowSuccess("Your undergraduate ID was saved.");
        }
    }
}
