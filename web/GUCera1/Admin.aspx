<%@ Page Title="Admin dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="GUCera1.Admin" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="tiles">
        <div class="tile"><div class="tile-label">Ongoing theses</div><div class="tile-value"><asp:Literal ID="OngoingCount" runat="server" /></div></div>
        <div class="tile"><div class="tile-label">All theses</div><div class="tile-value"><asp:Literal ID="ThesisCount" runat="server" /></div></div>
        <div class="tile"><div class="tile-label">Supervisors</div><div class="tile-value"><asp:Literal ID="SupervisorCount" runat="server" /></div></div>
        <div class="tile"><div class="tile-label">Courses</div><div class="tile-value"><asp:Literal ID="CourseCount" runat="server" /></div></div>
    </div>
    <ul class="links">
        <li><a href="viewSupervisors.aspx"><strong>Supervisors</strong><span>All supervisors and their profiles</span></a></li>
        <li><a href="viewThesis.aspx"><strong>Theses</strong><span>All theses, the ongoing count, extensions</span></a></li>
        <li><a href="AdminStudents.aspx"><strong>Students</strong><span>Students with an ongoing thesis, by supervisor</span></a></li>
        <li><a href="IssuePayment.aspx"><strong>Issue a thesis payment</strong><span>Create the payment of a thesis</span></a></li>
        <li><a href="IssueInstallments.aspx"><strong>Issue installments</strong><span>Split a payment into installments</span></a></li>
        <li><a href="AdminCourses.aspx"><strong>Courses</strong><span>Add courses, enrol non-GUC students, record grades</span></a></li>
        <li><a href="AdminReports.aspx"><strong>Reports</strong><span>Accepted publications, defenses and examiners</span></a></li>
    </ul>
</asp:Content>
