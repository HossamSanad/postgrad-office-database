using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Adds one extension to a thesis (AdminUpdateExtension).</summary>
    public partial class UpdateExt : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Admin; } }

        protected void Extend_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            int serial = int.Parse(Thesis.SelectedValue);
            int changed = 0;
            bool ok = Try(delegate
            {
                changed = Db.Execute("AdminUpdateExtension", Db.In("@ThesisSerialNo", SqlDbType.Int, serial));
            });
            if (!ok) return;

            if (changed > 0)
                ShowSuccess("Thesis no. " + serial + " was given one more extension.");
            else
                ShowError("The thesis was not found.");
        }

        protected override void OnPreRender(EventArgs e)
        {
            base.OnPreRender(e);

            // Filled on every request so the list shows the current number of extensions.
            DataTable theses = Fetch("AdminViewAllTheses");
            string selected = IsPostBack ? Thesis.SelectedValue : Request.QueryString["thesis"];
            Fill(Thesis, theses,
                delegate(DataRow r) { return Text(r["serialNumber"]); },
                delegate(DataRow r)
                {
                    int extensions = r["noOfExtensions"] == DBNull.Value ? 0 : Convert.ToInt32(r["noOfExtensions"]);
                    return "No. " + Text(r["serialNumber"]) + ": " + Text(r["title"]) + " (" + extensions + (extensions == 1 ? " extension)" : " extensions)");
                },
                theses.Rows.Count == 0 ? "There are no theses yet" : "Choose a thesis");
            Select(Thesis, selected);
        }
    }
}
