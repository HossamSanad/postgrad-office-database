using System;
using System.Collections.Generic;
using System.Data;

namespace GUCera1
{
    /// <summary>Supervisor home page: a few counts and links to the supervisor pages.</summary>
    public partial class supervisor : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Supervisor; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            DataTable students = Fetch("ViewSupStudentsYears", Db.In("@supervisorID", SqlDbType.Int, UserId));
            HashSet<string> studentIds = new HashSet<string>();
            HashSet<string> thesisIds = new HashSet<string>();
            foreach (DataRow row in students.Rows)
            {
                studentIds.Add(Text(row["studentId"]));
                thesisIds.Add(Text(row["serialNumber"]));
            }
            StudentCount.Text = studentIds.Count.ToString();
            ThesisCount.Text = thesisIds.Count.ToString();

            int pending = 0;
            foreach (DataRow row in Fetch("SupViewProgressReports", Db.In("@supervisorID", SqlDbType.Int, UserId)).Rows)
                if (row["eval"] == DBNull.Value) pending++;
            PendingCount.Text = pending.ToString();

            DefenseCount.Text = Fetch("SupViewDefenses", Db.In("@supervisorID", SqlDbType.Int, UserId)).Rows.Count.ToString();
        }
    }
}
