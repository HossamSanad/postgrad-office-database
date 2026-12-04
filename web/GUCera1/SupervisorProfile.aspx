<%@ Page Title="Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SupervisorProfile.aspx.cs" Inherits="GUCera1.SupervisorProfile" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="grid-2">
        <div class="card">
            <h2>Details</h2>
            <dl class="details">
                <dt>Supervisor number</dt><dd><asp:Literal ID="IdText" runat="server" Mode="Encode" /></dd>
                <dt>Name</dt><dd><asp:Literal ID="NameText" runat="server" Mode="Encode" /></dd>
                <dt>Email</dt><dd><asp:Literal ID="EmailText" runat="server" Mode="Encode" /></dd>
                <dt>Faculty</dt><dd><asp:Literal ID="FacultyText" runat="server" Mode="Encode" /></dd>
            </dl>
        </div>
        <div class="card">
            <h2>Edit</h2>
            <asp:Panel ID="FormPanel" runat="server" DefaultButton="SaveButton" CssClass="form">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="FullName" Text="Name" />
                    <asp:TextBox ID="FullName" runat="server" MaxLength="20" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="FullName" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your name." />
                    <span class="hint">Up to 20 characters.</span>
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="Faculty" Text="Faculty" />
                    <asp:TextBox ID="Faculty" runat="server" MaxLength="20" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="Faculty" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your faculty." />
                </div>
                <div class="actions">
                    <asp:Button ID="SaveButton" runat="server" Text="Save profile" CssClass="btn" OnClick="Save_Click" />
                </div>
            </asp:Panel>
        </div>
    </div>
</asp:Content>
