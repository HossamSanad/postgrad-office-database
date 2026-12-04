using System;
using System.IO;
using System.Text;
using System.Web;
using System.Web.UI;

namespace GUCera1
{
    /// <summary>
    /// The layout every page uses: header, the menu of the signed-in role,
    /// the page heading, one message area and the footer.
    /// </summary>
    public partial class SiteMaster : MasterPage
    {
        public void ShowMessage(string message, bool isError)
        {
            MessagePanel.Visible = true;
            MessagePanel.CssClass = isError ? "alert alert-error" : "alert alert-success";
            MessagePanel.Attributes["role"] = isError ? "alert" : "status";
            MessageText.Text = message;
        }

        protected void SignOut_Click(object sender, EventArgs e)
        {
            PortalPage page = Page as PortalPage;
            if (page != null) page.SignOut();
            Response.Redirect("~/Login.aspx");
        }

        protected override void OnPreRender(EventArgs e)
        {
            base.OnPreRender(e);

            PortalPage page = Page as PortalPage;
            bool signedIn = page != null && page.IsSignedIn;

            PageHeading.Text = Page.Title;
            Page.Title = Page.Title + " - Postgraduate Office";
            PageBody.Attributes["class"] = signedIn ? "app" : "public";

            UserArea.Visible = signedIn;
            NavArea.Visible = signedIn;
            if (!signedIn) return;

            UserNameText.Text = page.UserName;
            UserRoleText.Text = Navigation.RoleName(page.UserRole, page.IsGucian);

            string current = Path.GetFileName(Request.Path);
            StringBuilder html = new StringBuilder();
            foreach (NavItem item in Navigation.For(page.UserRole, page.IsGucian))
            {
                bool active = item.Covers(current);
                html.Append("<a href=\"").Append(HttpUtility.HtmlAttributeEncode(item.Url)).Append("\"");
                if (active) html.Append(" class=\"active\" aria-current=\"page\"");
                html.Append(">").Append(HttpUtility.HtmlEncode(item.Title)).Append("</a>");
            }
            NavLinks.Text = html.ToString();
        }
    }
}
