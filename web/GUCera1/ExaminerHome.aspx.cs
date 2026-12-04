using System;
using System.Collections.Generic;
using System.Data;

namespace GUCera1
{
    /// <summary>Examiner home page: a few counts and links to the examiner pages.</summary>
    public partial class ExaminerHome : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Examiner; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            // A thesis with two supervisors appears twice in the list, so defenses are counted by key.
            HashSet<string> all = new HashSet<string>();
            HashSet<string> ungraded = new HashSet<string>();
            foreach (DataRow row in Fetch("listThesisAttendedExaminer", Db.In("@examId", SqlDbType.Int, UserId)).Rows)
            {
                string key = Text(row["serialNumber"]) + "|" + DateKey(row["defenseDate"]);
                all.Add(key);
                if (row["grade"] == DBNull.Value) ungraded.Add(key);
            }
            DefenseCount.Text = all.Count.ToString();
            UngradedCount.Text = ungraded.Count.ToString();
        }
    }
}
