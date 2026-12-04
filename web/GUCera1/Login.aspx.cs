using System;
using System.Data;
using System.Data.SqlClient;

namespace GUCera1
{
    /// <summary>Sign-in by email and password. Sends the user to the home page of their role.</summary>
    public partial class Login : PortalPage
    {
        protected override bool AllowAnonymous { get { return true; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && IsSignedIn)
                Response.Redirect(HomeFor(UserRole));
            if (!IsPostBack && Request.QueryString["registered"] == "1")
                ShowSuccess("Your account was created. Sign in with your email and password.");
        }

        protected void SignIn_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            DataRow user;
            try
            {
                user = FirstRow(Db.Query("userCredentials",
                    Db.In("@email", SqlDbType.VarChar, Email.Text.Trim())));
            }
            catch (SqlException ex)
            {
                ShowError(Describe(ex, null));
                return;
            }

            // The same message for an unknown email and a wrong password.
            if (user == null || user["type"] == DBNull.Value
                || !PasswordHasher.Verify(Password.Text, Text(user["password"])))
            {
                ShowError("The email or password is not correct.");
                return;
            }

            Role role = (Role)Convert.ToInt32(user["type"]);
            SignIn(Convert.ToInt32(user["id"]), role, Text(user["name"]), Convert.ToBoolean(user["gucian"]));
            Response.Redirect(HomeFor(role));
        }
    }
}
