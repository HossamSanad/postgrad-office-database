using System;
using System.Collections.Generic;

namespace GUCera1
{
    /// <summary>One entry of the side menu.</summary>
    public class NavItem
    {
        public string Title;
        public string Url;
        /// <summary>Other pages that belong under this entry and keep it highlighted.</summary>
        public string[] Children;

        public NavItem(string title, string url, params string[] children)
        {
            Title = title;
            Url = url;
            Children = children;
        }

        public bool Covers(string page)
        {
            if (string.Equals(Url, page, StringComparison.OrdinalIgnoreCase)) return true;
            foreach (string child in Children)
                if (string.Equals(child, page, StringComparison.OrdinalIgnoreCase)) return true;
            return false;
        }
    }

    /// <summary>The menu of each role.</summary>
    public static class Navigation
    {
        public static List<NavItem> For(Role role, bool gucian)
        {
            List<NavItem> items = new List<NavItem>();
            switch (role)
            {
                case Role.Student:
                    items.Add(new NavItem("Dashboard", "Student.aspx"));
                    items.Add(new NavItem("Profile", "ViewStudentProfile.aspx", "EditStudentProfile.aspx"));
                    items.Add(new NavItem("Theses", "Mythesis.aspx"));
                    items.Add(new NavItem("Progress reports", "ProgressReport.aspx", "AddProgressReport.aspx", "FillProgressReport.aspx"));
                    items.Add(new NavItem("Publications", "addlinkpublication.aspx", "Addpublication.aspx", "Linkpublication.aspx"));
                    items.Add(new NavItem("Payments", "StudentPayments.aspx"));
                    if (!gucian)
                        items.Add(new NavItem("Courses and grades", "ViewCoursesGrades.aspx"));
                    break;
                case Role.Supervisor:
                    items.Add(new NavItem("Dashboard", "supervisor.aspx"));
                    items.Add(new NavItem("Profile", "SupervisorProfile.aspx"));
                    items.Add(new NavItem("Students and theses", "allNames.aspx"));
                    items.Add(new NavItem("Student publications", "publications.aspx"));
                    items.Add(new NavItem("Progress reports", "evaluateReport.aspx"));
                    items.Add(new NavItem("Defenses", "addExandDefense.aspx"));
                    items.Add(new NavItem("Cancel a thesis", "cancelThesis.aspx"));
                    break;
                case Role.Examiner:
                    items.Add(new NavItem("Dashboard", "ExaminerHome.aspx"));
                    items.Add(new NavItem("Profile", "ExaminerUpdateData.aspx"));
                    items.Add(new NavItem("Defenses attended", "ViewAllThesisIattended.aspx", "AddGrade.aspx", "AddComment.aspx"));
                    items.Add(new NavItem("Search theses", "SearchThesis.aspx"));
                    break;
                case Role.Admin:
                    items.Add(new NavItem("Dashboard", "Admin.aspx"));
                    items.Add(new NavItem("Supervisors", "viewSupervisors.aspx", "AdminSupervisorProfile.aspx"));
                    items.Add(new NavItem("Theses", "viewThesis.aspx", "UpdateExt.aspx"));
                    items.Add(new NavItem("Students", "AdminStudents.aspx"));
                    items.Add(new NavItem("Payments", "IssuePayment.aspx", "IssueInstallments.aspx"));
                    items.Add(new NavItem("Courses", "AdminCourses.aspx"));
                    items.Add(new NavItem("Reports", "AdminReports.aspx"));
                    break;
            }
            return items;
        }

        public static string RoleName(Role role, bool gucian)
        {
            switch (role)
            {
                case Role.Admin: return "Admin";
                case Role.Supervisor: return "Supervisor";
                case Role.Examiner: return "Examiner";
                default: return gucian ? "GUC student" : "Non-GUC student";
            }
        }
    }
}
