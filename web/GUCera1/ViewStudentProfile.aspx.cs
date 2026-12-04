using System;
using System.Data;

namespace GUCera1
{
    /// <summary>Shows the student's profile (viewMyProfile) and phone numbers (ViewStudentMobiles, addMobile).</summary>
    public partial class ViewStudentProfile : PortalPage
    {
        protected override Role? RequiredRole { get { return Role.Student; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Request.QueryString["saved"] == "1")
                ShowSuccess("Your profile was saved.");
        }

        protected override void OnPreRender(EventArgs e)
        {
            base.OnPreRender(e);

            DataRow row = FirstRow(Fetch("viewMyProfile", Db.In("@studentId", SqlDbType.Int, UserId)));
            if (row != null)
            {
                IdText.Text = Text(row["id"]);
                NameText.Text = Text(row["firstName"]) + " " + Text(row["lastName"]);
                EmailText.Text = Text(row["email"]);
                KindText.Text = IsGucian ? "GUC student" : "Non-GUC student";
                DegreeText.Text = Dash(row["type"]);
                FacultyText.Text = Dash(row["faculty"]);
                AddressText.Text = Dash(row["address"]);
                GpaText.Text = Dash(row["GPA"]);
                if (IsGucian)
                    UndergradText.Text = Dash(row["undergradID"]);
            }
            UndergradRow.Visible = IsGucian;

            Phones.DataSource = Fetch("ViewStudentMobiles", Db.In("@studentID", SqlDbType.Int, UserId));
            Phones.DataBind();
        }

        protected void AddPhone_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            bool added = Try(delegate
            {
                Db.Execute("addMobile",
                    Db.In("@ID", SqlDbType.VarChar, UserId.ToString()),
                    Db.In("@mobile_number", SqlDbType.VarChar, Phone.Text.Trim()));
            }, "You already have this phone number.");

            if (added)
            {
                ShowSuccess("The phone number was added.");
                Phone.Text = "";
            }
        }

        private static string Dash(object value)
        {
            string text = Text(value);
            return text.Length == 0 ? "Not set" : text;
        }
    }
}
