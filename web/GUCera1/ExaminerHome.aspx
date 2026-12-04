<%@ Page Title="Examiner dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ExaminerHome.aspx.cs" Inherits="GUCera1.ExaminerHome" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="tiles">
        <div class="tile"><div class="tile-label">Defenses attended</div><div class="tile-value"><asp:Literal ID="DefenseCount" runat="server" /></div></div>
        <div class="tile"><div class="tile-label">Defenses without a grade</div><div class="tile-value"><asp:Literal ID="UngradedCount" runat="server" /></div></div>
    </div>
    <ul class="links">
        <li><a href="ExaminerUpdateData.aspx"><strong>Profile</strong><span>Your name, email and field of work</span></a></li>
        <li><a href="ViewAllThesisIattended.aspx"><strong>Defenses attended</strong><span>Theses whose defense you attended, with grade and comment</span></a></li>
        <li><a href="AddGrade.aspx"><strong>Grade a defense</strong><span>Give a defense its grade</span></a></li>
        <li><a href="AddComment.aspx"><strong>Comment on a defense</strong><span>Leave your comment on a defense</span></a></li>
        <li><a href="SearchThesis.aspx"><strong>Search theses</strong><span>Find theses by a word in the title</span></a></li>
    </ul>
</asp:Content>
