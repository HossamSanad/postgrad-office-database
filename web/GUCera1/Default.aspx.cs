using System;

namespace GUCera1
{
    /// <summary>Start page. Sends the visitor to the sign-in page or to the home page of their role.</summary>
    public partial class Default : PortalPage
    {
        protected override bool AllowAnonymous { get { return true; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Redirect(IsSignedIn ? HomeFor(UserRole) : "~/Login.aspx");
        }
    }
}
