using System;
using System.Data;
using System.Web.UI.WebControls;

namespace GUCera1
{
    /// <summary>What the three examiner defense pages share: the list of defenses and the list box built from it.</summary>
    public static class ExaminerDefenses
    {
        /// <summary>The defenses the examiner attended (listThesisAttendedExaminer), with display columns added.</summary>
        public static DataTable Load(int examinerId)
        {
            DataTable table = Db.Query("listThesisAttendedExaminer", Db.In("@examId", SqlDbType.Int, examinerId));
            table.Columns.Add("thesisText", typeof(string));
            table.Columns.Add("student", typeof(string));
            table.Columns.Add("dateKey", typeof(string));
            foreach (DataRow row in table.Rows)
            {
                row["thesisText"] = "No. " + PortalPage.Text(row["serialNumber"]) + ": " + PortalPage.Text(row["title"]);
                row["student"] = PortalPage.Text(row["StudentFirstName"]) + " " + PortalPage.Text(row["StudentLastName"]);
                row["dateKey"] = PortalPage.DateKey(row["defenseDate"]);
            }
            return table;
        }

        /// <summary>Fills a list with the examiner's defenses. The value is "serial|dateKey".</summary>
        public static void Fill(ListControl list, DataTable defenses)
        {
            list.Items.Clear();
            list.Items.Add(new ListItem(defenses.Rows.Count == 0 ? "You have no defenses yet" : "Choose a defense", ""));
            foreach (DataRow row in defenses.Rows)
            {
                string value = PortalPage.Text(row["serialNumber"]) + "|" + PortalPage.Text(row["dateKey"]);
                if (list.Items.FindByValue(value) == null)
                    list.Items.Add(new ListItem(PortalPage.Text(row["thesisText"]) + ", " + PortalPage.DateTimeText(row["defenseDate"]), value));
            }
        }

        /// <summary>Splits a list value back into thesis serial number and defense date.</summary>
        public static bool Parse(string value, out int serial, out DateTime date)
        {
            serial = 0;
            date = DateTime.MinValue;
            string[] parts = (value ?? "").Split('|');
            return parts.Length == 2 && int.TryParse(parts[0], out serial) && PortalPage.ParseDateKey(parts[1], out date);
        }
    }
}
