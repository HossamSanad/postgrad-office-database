using System;
using System.Data;
using System.Web.UI.WebControls;

namespace GUCera1
{
    /// <summary>
    /// Shows the student's payments and installments (ViewThesisPaymentsInstall,
    /// ViewCoursePaymentsInstall, ViewUpcomingInstallments, ViewMissedInstallments).
    /// </summary>
    public partial class StudentPayments : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Student; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            BindInstallments(Upcoming, "ViewUpcomingInstallments");
            BindInstallments(Missed, "ViewMissedInstallments");
            BindPayments(ThesisPayments, "ViewThesisPaymentsInstall");

            CoursePanel.Visible = !IsGucian;
            if (!IsGucian)
                BindPayments(CoursePayments, "ViewCoursePaymentsInstall");
        }

        // The procedures name their columns with captions. They are renamed by position.
        private void BindInstallments(GridView grid, string procedure)
        {
            DataTable table = Db.Rename(Fetch(procedure, Db.In("@studentID", SqlDbType.Int, UserId)), "date", "amount");
            grid.DataSource = table;
            grid.DataBind();
        }

        private void BindPayments(GridView grid, string procedure)
        {
            DataTable table = Db.Rename(Fetch(procedure, Db.In("@studentID", SqlDbType.Int, UserId)),
                "payment", "amount", "fund", "installments", "installmentAmount", "installmentDate", "paid");
            if (table.Columns.Count > 0)
            {
                AddColumn(table, "paidText", delegate(DataRow r) { return YesNo(r["paid"]); });
                table.DefaultView.Sort = "payment, installmentDate";
            }
            grid.DataSource = table.Columns.Count > 0 ? (object)table.DefaultView : table;
            grid.DataBind();
        }
    }
}
