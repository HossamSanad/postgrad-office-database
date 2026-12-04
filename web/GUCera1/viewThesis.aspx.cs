using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Lists all theses (AdminViewAllTheses) and shows how many are ongoing (AdminViewOnGoingTheses).</summary>
    public partial class viewThesis : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Admin; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            DataTable theses = Fetch("AdminViewAllTheses");
            Grid.DataSource = theses;
            Grid.DataBind();

            Try(delegate
            {
                var ongoing = Db.Out("@thesesCount", SqlDbType.Int);
                Db.Execute("AdminViewOnGoingTheses", ongoing);
                int count = Convert.ToInt32(ongoing.Value);
                OngoingText.Text = count + " of " + theses.Rows.Count + (theses.Rows.Count == 1 ? " thesis is" : " theses are")
                    + " ongoing. A thesis is ongoing until its end date.";
            });
        }
    }
}
