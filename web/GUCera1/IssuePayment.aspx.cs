using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Issues the payment of a thesis (AdminIssueThesisPayment).</summary>
    public partial class IssuePayment : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Admin; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            DataTable theses = Fetch("AdminViewAllTheses");
            Fill(Thesis, theses,
                delegate(DataRow r) { return Text(r["serialNumber"]); },
                delegate(DataRow r)
                {
                    return "No. " + Text(r["serialNumber"]) + ": " + Text(r["title"])
                        + (r["payment_id"] == DBNull.Value ? "" : " (has payment " + Text(r["payment_id"]) + ")");
                },
                theses.Rows.Count == 0 ? "There are no theses yet" : "Choose a thesis");
            Select(Thesis, Request.QueryString["thesis"]);
        }

        protected void Issue_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            int serial = int.Parse(Thesis.SelectedValue);
            bool success = false;
            bool ok = Try(delegate
            {
                var result = Db.Out("@Success", SqlDbType.Bit);
                Db.Execute("AdminIssueThesisPayment",
                    Db.In("@ThesisSerialNo", SqlDbType.Int, serial),
                    Db.InDecimal("@amount", decimal.Parse(Amount.Text.Trim()), 18, 0),
                    Db.In("@noOfInstallments", SqlDbType.Int, int.Parse(Installments.Text.Trim())),
                    Db.InDecimal("@fundPercentage", decimal.Parse(Fund.Text.Trim()), 18, 0),
                    result);
                success = result.Value != DBNull.Value && Convert.ToBoolean(result.Value);
            });
            if (!ok) return;

            if (!success)
            {
                ShowError("The payment was not issued. The thesis no longer exists.");
                return;
            }

            // The procedure does not return the new payment number. It is read back from the thesis.
            string payment = "";
            foreach (DataRow row in Fetch("AdminViewAllTheses").Rows)
                if (Convert.ToInt32(row["serialNumber"]) == serial) payment = Text(row["payment_id"]);
            Response.Redirect("~/IssueInstallments.aspx?issued=1&payment=" + payment);
        }
    }
}
