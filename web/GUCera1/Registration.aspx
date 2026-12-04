<%@ Page Title="Create an account" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="GUCera1.Registration" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">Choose the kind of account you need.</p>
    <ul class="links">
        <li><a href="StudentRegister.aspx"><strong>Student</strong><span>GUC or non-GUC postgraduate student</span></a></li>
        <li><a href="SupervisorRegister.aspx"><strong>Supervisor</strong><span>Supervises theses and evaluates progress reports</span></a></li>
        <li><a href="Examiner.aspx"><strong>Examiner</strong><span>Attends defenses and grades them</span></a></li>
    </ul>
    <p class="actions"><a href="Login.aspx">Back to sign in</a></p>
</asp:Content>
