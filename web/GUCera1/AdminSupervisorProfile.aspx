<%@ Page Title="Supervisor profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminSupervisorProfile.aspx.cs" Inherits="GUCera1.AdminSupervisorProfile" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="ProfilePanel" runat="server" CssClass="card">
        <dl class="details">
            <dt>Supervisor number</dt><dd><asp:Literal ID="IdText" runat="server" Mode="Encode" /></dd>
            <dt>Name</dt><dd><asp:Literal ID="NameText" runat="server" Mode="Encode" /></dd>
            <dt>Email</dt><dd><asp:Literal ID="EmailText" runat="server" Mode="Encode" /></dd>
            <dt>Faculty</dt><dd><asp:Literal ID="FacultyText" runat="server" Mode="Encode" /></dd>
        </dl>
    </asp:Panel>
    <p class="actions"><a href="viewSupervisors.aspx">Back to supervisors</a></p>
</asp:Content>
