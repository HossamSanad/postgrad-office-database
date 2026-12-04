<%@ Page Title="Sign in" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="GUCera1.Login" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">For students, supervisors, examiners and staff of the postgraduate office.</p>
    <div class="card">
        <asp:Panel ID="LoginPanel" runat="server" DefaultButton="SignInButton">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Email" Text="Email" />
                <asp:TextBox ID="Email" runat="server" MaxLength="50" autocomplete="username" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Email" Display="Dynamic"
                    CssClass="field-error" ErrorMessage="Enter your email." />
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Password" Text="Password" />
                <asp:TextBox ID="Password" runat="server" TextMode="Password" MaxLength="100" autocomplete="current-password" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Password" Display="Dynamic"
                    CssClass="field-error" ErrorMessage="Enter your password." />
            </div>
            <div class="actions">
                <asp:Button ID="SignInButton" runat="server" Text="Sign in" CssClass="btn" OnClick="SignIn_Click" />
                <a href="Registration.aspx">Create an account</a>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
