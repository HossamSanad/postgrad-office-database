using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Adds a publication (addPublication), then offers to link it to a thesis.</summary>
    public partial class Addpublication : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Student; } }

        protected void Add_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            DateTime date;
            if (!ParseDate(PubDate.Text, out date))
            {
                ShowError("The date of publication is not a valid date.");
                return;
            }

            DataRow created = null;
            bool ok = Try(delegate
            {
                created = FirstRow(Db.Query("addPublication",
                    Db.In("@title", SqlDbType.VarChar, PubTitle.Text.Trim()),
                    Db.In("@pubDate", SqlDbType.DateTime, date),
                    Db.In("@host", SqlDbType.VarChar, Host.Text.Trim()),
                    Db.In("@place", SqlDbType.VarChar, Place.Text.Trim()),
                    Db.In("@accepted", SqlDbType.Bit, Accepted.Checked)));
            });
            if (!ok || created == null) return;

            Response.Redirect("~/Linkpublication.aspx?added=1&pub=" + Convert.ToInt32(created["id"]));
        }
    }
}
