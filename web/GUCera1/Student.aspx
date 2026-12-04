<%@ Page Title="Student dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Student.aspx.cs" Inherits="GUCera1.Student" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="tiles">
        <div class="tile"><div class="tile-label">Theses</div><div class="tile-value"><asp:Literal ID="ThesisCount" runat="server" /></div></div>
        <div class="tile"><div class="tile-label">Progress reports</div><div class="tile-value"><asp:Literal ID="ReportCount" runat="server" /></div></div>
        <div class="tile"><div class="tile-label">Upcoming installments</div><div class="tile-value"><asp:Literal ID="UpcomingCount" runat="server" /></div></div>
        <div class="tile"><div class="tile-label">Missed installments</div><div class="tile-value"><asp:Literal ID="MissedCount" runat="server" /></div></div>
    </div>
    <ul class="links">
        <li><a href="ViewStudentProfile.aspx"><strong>Profile</strong><span>Your details and phone numbers</span></a></li>
        <li><a href="Mythesis.aspx"><strong>Theses</strong><span>The theses you are registered for</span></a></li>
        <li><a href="ProgressReport.aspx"><strong>Progress reports</strong><span>Add a report, fill it in, see its evaluation</span></a></li>
        <li><a href="addlinkpublication.aspx"><strong>Publications</strong><span>Add a publication and link it to a thesis</span></a></li>
        <li><a href="StudentPayments.aspx"><strong>Payments</strong><span>Payments and their installments</span></a></li>
        <asp:PlaceHolder ID="CoursesLink" runat="server">
            <li><a href="ViewCoursesGrades.aspx"><strong>Courses and grades</strong><span>Your courses and the grade in each</span></a></li>
        </asp:PlaceHolder>
    </ul>
</asp:Content>
