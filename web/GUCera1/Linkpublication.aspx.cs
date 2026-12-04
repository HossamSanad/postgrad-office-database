using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Links a publication to one of the student's theses (linkPubThesis).</summary>
    public partial class Linkpublication : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Student; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            DataTable theses = Fetch("StudentViewAllTheses", Db.In("@studentID", SqlDbType.Int, UserId));
            Fill(Thesis, theses,
                delegate(DataRow r) { return Text(r["serialNumber"]); },
                delegate(DataRow r) { return "No. " + Text(r["serialNumber"]) + ": " + Text(r["title"]); },
                theses.Rows.Count == 0 ? "You have no thesis yet" : "Choose a thesis");

            int publication;
            if (int.TryParse(Request.QueryString["pub"], out publication) && publication > 0)
            {
                PublicationNo.Text = publication.ToString();
                if (Request.QueryString["added"] == "1")
                    ShowSuccess("Publication number " + publication + " was added. Link it to a thesis now, or keep the number for later.");
            }
        }

        protected void Link_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            bool linked = Try(delegate
            {
                Db.Execute("linkPubThesis",
                    Db.In("@PubID", SqlDbType.Int, int.Parse(PublicationNo.Text.Trim())),
                    Db.In("@thesisSerialNo", SqlDbType.Int, int.Parse(Thesis.SelectedValue)));
            }, "This publication is already linked to that thesis.");

            if (linked)
                Response.Redirect("~/addlinkpublication.aspx?linked=1");
        }
    }
}
