using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Lists the supervisor's students, their theses and the years spent on each (ViewSupStudentsYears).</summary>
    public partial class allNames : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Supervisor; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            DataTable students = Fetch("ViewSupStudentsYears", Db.In("@supervisorID", SqlDbType.Int, UserId));
            AddColumn(students, "kind", delegate(DataRow r) { return Convert.ToBoolean(r["gucian"]) ? "GUC" : "Non-GUC"; });
            Grid.DataSource = students;
            Grid.DataBind();
        }
    }
}
