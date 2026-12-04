using System;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GUCera1
{
    /// <summary>User types, numbered as userLogin and userCredentials return them.</summary>
    public enum Role
    {
        Student = 0,
        Admin = 1,
        Supervisor = 2,
        Examiner = 3
    }

    /// <summary>
    /// Base class of every page. It checks that a user is signed in and has
    /// the role the page asks for, before any page code runs. It also holds
    /// the session keys, so no page spells them out, and the helpers that
    /// show a result message.
    /// </summary>
    public class PortalPage : Page
    {
        // The only session keys the portal uses.
        private const string KeyUserId = "userId";
        private const string KeyRole = "role";
        private const string KeyName = "name";
        private const string KeyGucian = "gucian";

        /// <summary>The role a page requires. Null means any signed-in user.</summary>
        protected virtual Role? RequiredRole { get { return null; } }

        /// <summary>True for pages that work without signing in (sign-in and registration).</summary>
        protected virtual bool AllowAnonymous { get { return false; } }

        public bool IsSignedIn { get { return Session[KeyUserId] != null; } }
        public int UserId { get { return (int)Session[KeyUserId]; } }
        public Role UserRole { get { return (Role)Session[KeyRole]; } }
        public string UserName { get { return (string)Session[KeyName] ?? ""; } }
        public bool IsGucian { get { return Session[KeyGucian] != null && (bool)Session[KeyGucian]; } }

        protected override void OnInit(EventArgs e)
        {
            if (IsSignedIn)
            {
                // Ties the view state to this session, so a form prepared in
                // another session is rejected.
                ViewStateUserKey = Session.SessionID;
            }

            if (!AllowAnonymous)
            {
                if (!IsSignedIn)
                {
                    Response.Redirect("~/Login.aspx");
                    return;
                }
                if (RequiredRole.HasValue && RequiredRole.Value != UserRole)
                {
                    Response.Redirect(HomeFor(UserRole));
                    return;
                }
            }

            // Pages show personal data, so they must not be cached.
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            base.OnInit(e);
        }

        public void SignIn(int userId, Role role, string name, bool gucian)
        {
            Session.Clear();
            Session[KeyUserId] = userId;
            Session[KeyRole] = role;
            Session[KeyName] = name;
            Session[KeyGucian] = gucian;
        }

        public void SetUserName(string name)
        {
            Session[KeyName] = name;
        }

        public void SignOut()
        {
            Session.Clear();
            Session.Abandon();
        }

        public static string HomeFor(Role role)
        {
            switch (role)
            {
                case Role.Admin: return "~/Admin.aspx";
                case Role.Supervisor: return "~/supervisor.aspx";
                case Role.Examiner: return "~/ExaminerHome.aspx";
                default: return "~/Student.aspx";
            }
        }

        public void ShowSuccess(string message)
        {
            SiteMaster master = Master as SiteMaster;
            if (master != null) master.ShowMessage(message, false);
        }

        public void ShowError(string message)
        {
            SiteMaster master = Master as SiteMaster;
            if (master != null) master.ShowMessage(message, true);
        }

        /// <summary>
        /// Turns a SQL Server error into a sentence for the user. The raw
        /// error text is not shown.
        /// </summary>
        public static string Describe(SqlException ex, string duplicateMessage)
        {
            switch (ex.Number)
            {
                case 2601:
                case 2627:
                    return duplicateMessage ?? "This record already exists.";
                case 547:
                    return "The request refers to a record that does not exist.";
                case 8115:
                case 8152:
                case 2628:
                    return "One of the values is too large or too long.";
                default:
                    return "The database could not complete the request (error " + ex.Number + ").";
            }
        }

        /// <summary>
        /// Runs a database action. A SQL Server error is shown as a message
        /// and the method returns false.
        /// </summary>
        protected bool Try(Action action, string duplicateMessage)
        {
            try
            {
                action();
                return true;
            }
            catch (SqlException ex)
            {
                ShowError(Describe(ex, duplicateMessage));
                return false;
            }
        }

        protected bool Try(Action action)
        {
            return Try(action, null);
        }

        /// <summary>Runs a query procedure. On a SQL Server error it shows a message and returns an empty table.</summary>
        protected DataTable Fetch(string procedure, params SqlParameter[] parameters)
        {
            try
            {
                return Db.Query(procedure, parameters);
            }
            catch (SqlException ex)
            {
                ShowError(Describe(ex, null));
                return new DataTable();
            }
        }

        /// <summary>Fills a list with one item per row, after an empty "choose" item.</summary>
        protected static void Fill(ListControl list, DataTable table, Func<DataRow, string> value, Func<DataRow, string> text, string chooseText)
        {
            list.Items.Clear();
            list.Items.Add(new ListItem(chooseText, ""));
            foreach (DataRow row in table.Rows)
            {
                string v = value(row);
                if (list.Items.FindByValue(v) == null)
                    list.Items.Add(new ListItem(text(row), v));
            }
        }

        /// <summary>Selects the item with this value, if the list has it.</summary>
        protected static void Select(ListControl list, string value)
        {
            if (value != null && list.Items.FindByValue(value) != null)
                list.SelectedValue = value;
        }

        /// <summary>Adds a text column computed from each row, for display in a grid.</summary>
        protected static void AddColumn(DataTable table, string name, Func<DataRow, string> text)
        {
            table.Columns.Add(name, typeof(string));
            foreach (DataRow row in table.Rows)
                row[name] = text(row);
        }

        /// <summary>Reads a date typed as YYYY-MM-DD (what a date field sends).</summary>
        public static bool ParseDate(string text, out DateTime value)
        {
            return DateTime.TryParseExact((text ?? "").Trim(), "yyyy-MM-dd", CultureInfo.InvariantCulture,
                DateTimeStyles.None, out value);
        }

        /// <summary>Reads a time typed as HH:mm.</summary>
        public static bool ParseTime(string text, out TimeSpan value)
        {
            DateTime parsed;
            bool ok = DateTime.TryParseExact((text ?? "").Trim(), "HH:mm", CultureInfo.InvariantCulture,
                DateTimeStyles.None, out parsed);
            value = ok ? parsed.TimeOfDay : TimeSpan.Zero;
            return ok;
        }

        public static bool ParseDecimal(string text, out decimal value)
        {
            return decimal.TryParse((text ?? "").Trim(), NumberStyles.AllowDecimalPoint, CultureInfo.InvariantCulture, out value);
        }

        public static string DateText(object value)
        {
            if (value == null || value == DBNull.Value) return "";
            return Convert.ToDateTime(value).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
        }

        public static string DateTimeText(object value)
        {
            if (value == null || value == DBNull.Value) return "";
            return Convert.ToDateTime(value).ToString("yyyy-MM-dd HH:mm", CultureInfo.InvariantCulture);
        }

        /// <summary>A date and time as a query string value, exact to the second.</summary>
        public static string DateKey(object value)
        {
            return Convert.ToDateTime(value).ToString("yyyyMMddHHmmss", CultureInfo.InvariantCulture);
        }

        public static bool ParseDateKey(string text, out DateTime value)
        {
            return DateTime.TryParseExact(text ?? "", "yyyyMMddHHmmss", CultureInfo.InvariantCulture,
                DateTimeStyles.None, out value);
        }

        public static string YesNo(object value)
        {
            if (value == null || value == DBNull.Value) return "";
            return Convert.ToBoolean(value) ? "Yes" : "No";
        }

        // Small formatting helpers used by the pages.

        public static string Text(object value)
        {
            return value == null || value == DBNull.Value ? "" : Convert.ToString(value).Trim();
        }

        public static string Encode(object value)
        {
            return HttpUtility.HtmlEncode(Text(value));
        }

        public static string EvaluationText(object value)
        {
            if (value == null || value == DBNull.Value) return "Not evaluated";
            return Convert.ToString(value) + " of 3";
        }

        /// <summary>The first row of a result, or null if it is empty.</summary>
        public static DataRow FirstRow(DataTable table)
        {
            return table.Rows.Count > 0 ? table.Rows[0] : null;
        }
    }
}
