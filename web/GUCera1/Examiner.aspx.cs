using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Registers an examiner (examinerRegister).</summary>
    public partial class Examiner : PortalPage
    {
        protected override bool AllowAnonymous { get { return true; } }

        protected void Register_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            bool created = Try(delegate
            {
                Db.Execute("examinerRegister",
                    Db.In("@isNational", SqlDbType.Bit, National.SelectedValue == "1"),
                    Db.In("@first_name", SqlDbType.VarChar, FirstName.Text.Trim()),
                    Db.In("@last_name", SqlDbType.VarChar, LastName.Text.Trim()),
                    Db.In("@password", SqlDbType.VarChar, PasswordHasher.Hash(Password.Text)),
                    Db.In("@fieldOfWork", SqlDbType.VarChar, FieldOfWork.Text.Trim()),
                    Db.In("@email", SqlDbType.VarChar, Email.Text.Trim()));
            }, "An account with this email already exists.");

            if (created)
                Response.Redirect("~/Login.aspx?registered=1");
        }
    }
}
