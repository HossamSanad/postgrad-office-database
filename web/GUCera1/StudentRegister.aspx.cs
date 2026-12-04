using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Registers a GUC or non-GUC student (studentRegister).</summary>
    public partial class StudentRegister : PortalPage
    {
        protected override bool AllowAnonymous { get { return true; } }

        protected void Register_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            bool created = Try(delegate
            {
                Db.Execute("studentRegister",
                    Db.In("@first_name", SqlDbType.VarChar, FirstName.Text.Trim()),
                    Db.In("@last_name", SqlDbType.VarChar, LastName.Text.Trim()),
                    Db.In("@password", SqlDbType.VarChar, PasswordHasher.Hash(Password.Text)),
                    Db.In("@faculty", SqlDbType.VarChar, Faculty.Text.Trim()),
                    Db.In("@Gucian", SqlDbType.Bit, StudentType.SelectedValue == "1"),
                    Db.In("@email", SqlDbType.VarChar, Email.Text.Trim()),
                    Db.In("@address", SqlDbType.VarChar, Address.Text.Trim()));
            }, "An account with this email already exists.");

            if (created)
                Response.Redirect("~/Login.aspx?registered=1");
        }
    }
}
