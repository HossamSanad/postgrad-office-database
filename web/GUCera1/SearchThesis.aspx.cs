using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Searches theses by a word in the title (searchThesis).</summary>
    public partial class SearchThesis : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Examiner; } }

        protected void Search_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            // The procedure uses the text in a LIKE pattern. The wildcard
            // characters are escaped so they are searched for as typed.
            string keyword = Keyword.Text.Trim();
            string pattern = keyword.Replace("[", "[[]").Replace("%", "[%]").Replace("_", "[_]");

            DataTable result = Fetch("searchThesis", Db.In("@input", SqlDbType.VarChar, pattern));
            ResultHeading.Text = result.Rows.Count + (result.Rows.Count == 1 ? " thesis" : " theses") + " with \"" + keyword + "\" in the title";
            Grid.DataSource = result;
            Grid.DataBind();
            ResultPanel.Visible = true;
        }
    }
}
