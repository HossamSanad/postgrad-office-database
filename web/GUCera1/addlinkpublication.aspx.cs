using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Lists the publications linked to the student's theses (ViewAStudentPublications) and links to the add and link pages.</summary>
    public partial class addlinkpublication : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Student; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Request.QueryString["linked"] == "1")
                ShowSuccess("The publication was linked to the thesis.");

            DataTable publications = Fetch("ViewAStudentPublications", Db.In("@StudentID", SqlDbType.Int, UserId));
            AddColumn(publications, "acceptedText", delegate(DataRow r) { return YesNo(r["accepted"]); });
            Grid.DataSource = publications;
            Grid.DataBind();
        }
    }
}
