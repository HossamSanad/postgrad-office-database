using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Splits a thesis payment into installments (AdminIssueInstallPayment).</summary>
    public partial class IssueInstallments : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Admin; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            // Thesis payments are the only payments the portal can list.
            DataTable theses = Fetch("AdminViewAllTheses");
            DataTable withPayment = theses.Clone();
            foreach (DataRow row in theses.Rows)
                if (row["payment_id"] != DBNull.Value) withPayment.ImportRow(row);
            Fill(Payment, withPayment,
                delegate(DataRow r) { return Text(r["payment_id"]); },
                delegate(DataRow r) { return "Payment " + Text(r["payment_id"]) + " of thesis no. " + Text(r["serialNumber"]) + ": " + Text(r["title"]); },
                withPayment.Rows.Count == 0 ? "No thesis has a payment yet" : "Choose a payment");

            string payment = Request.QueryString["payment"];
            Select(Payment, payment);
            if (Request.QueryString["issued"] == "1" && Payment.SelectedValue.Length > 0)
                ShowSuccess("Payment " + Payment.SelectedValue + " was issued. Choose the date of its first installment.");
        }

        protected void Issue_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            DateTime start;
            if (!ParseDate(StartDate.Text, out start))
            {
                ShowError("The date is not a valid date.");
                return;
            }

            int payment = int.Parse(Payment.SelectedValue);
            int changed = 0;
            bool ok = Try(delegate
            {
                changed = Db.Execute("AdminIssueInstallPayment",
                    Db.In("@paymentID", SqlDbType.Int, payment),
                    Db.In("@InstallStartDate", SqlDbType.Date, start));
            }, "This payment already has an installment on one of these dates. Installments can only be issued once from a given date.");
            if (!ok) return;

            if (changed > 0)
                ShowSuccess("Payment " + payment + " was split into " + changed + (changed == 1 ? " installment" : " installments") + ", starting " + DateText(start) + ".");
            else
                ShowError("The installments were not issued. The payment no longer exists.");
        }
    }
}
