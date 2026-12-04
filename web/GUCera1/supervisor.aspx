<%@ Page Title="Supervisor dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="supervisor.aspx.cs" Inherits="GUCera1.supervisor" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="tiles">
        <div class="tile"><div class="tile-label">Students</div><div class="tile-value"><asp:Literal ID="StudentCount" runat="server" /></div></div>
        <div class="tile"><div class="tile-label">Theses</div><div class="tile-value"><asp:Literal ID="ThesisCount" runat="server" /></div></div>
        <div class="tile"><div class="tile-label">Reports to evaluate</div><div class="tile-value"><asp:Literal ID="PendingCount" runat="server" /></div></div>
        <div class="tile"><div class="tile-label">Defenses</div><div class="tile-value"><asp:Literal ID="DefenseCount" runat="server" /></div></div>
    </div>
    <ul class="links">
        <li><a href="SupervisorProfile.aspx"><strong>Profile</strong><span>Your name and faculty</span></a></li>
        <li><a href="allNames.aspx"><strong>Students and theses</strong><span>Your students and the years spent on each thesis</span></a></li>
        <li><a href="publications.aspx"><strong>Student publications</strong><span>The publications of one of your students</span></a></li>
        <li><a href="evaluateReport.aspx"><strong>Progress reports</strong><span>Read and evaluate progress reports</span></a></li>
        <li><a href="addExandDefense.aspx"><strong>Defenses</strong><span>Add a defense, add examiners, record the grade</span></a></li>
        <li><a href="cancelThesis.aspx"><strong>Cancel a thesis</strong><span>For a thesis whose latest report is evaluated 0</span></a></li>
    </ul>
</asp:Content>
