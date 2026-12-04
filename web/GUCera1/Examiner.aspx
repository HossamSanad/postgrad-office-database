<%@ Page Title="Register as an examiner" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Examiner.aspx.cs" Inherits="GUCera1.Examiner" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <div class="field-row">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="FirstName" Text="First name" />
                <asp:TextBox ID="FirstName" runat="server" MaxLength="20" autocomplete="given-name" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="FirstName" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your first name." />
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="LastName" Text="Last name" />
                <asp:TextBox ID="LastName" runat="server" MaxLength="20" autocomplete="family-name" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="LastName" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your last name." />
            </div>
        </div>
        <div class="field">
            <asp:Label runat="server" AssociatedControlID="Email" Text="Email" />
            <asp:TextBox ID="Email" runat="server" MaxLength="50" autocomplete="email" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="Email" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your email." />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="Email" Display="Dynamic" CssClass="field-error"
                ValidationExpression="^\s*[^@\s]+@[^@\s]+\.[^@\s]+\s*$" ErrorMessage="Enter a valid email address." />
        </div>
        <div class="field">
            <asp:Label runat="server" AssociatedControlID="FieldOfWork" Text="Field of work" />
            <asp:TextBox ID="FieldOfWork" runat="server" MaxLength="100" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="FieldOfWork" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your field of work." />
        </div>
        <div class="field">
            <span class="label">Based in</span>
            <asp:RadioButtonList ID="National" runat="server" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="choice">
                <asp:ListItem Value="1" Text="Egypt (national examiner)" Selected="True" />
                <asp:ListItem Value="0" Text="Abroad (international examiner)" />
            </asp:RadioButtonList>
        </div>
        <div class="field-row">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Password" Text="Password" />
                <asp:TextBox ID="Password" runat="server" TextMode="Password" MaxLength="100" autocomplete="new-password" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Password" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a password." />
                <asp:RegularExpressionValidator runat="server" ControlToValidate="Password" Display="Dynamic" CssClass="field-error"
                    ValidationExpression="^[\s\S]{8,100}$" ErrorMessage="Use at least 8 characters." />
                <span class="hint">At least 8 characters.</span>
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="ConfirmPassword" Text="Repeat password" />
                <asp:TextBox ID="ConfirmPassword" runat="server" TextMode="Password" MaxLength="100" autocomplete="new-password" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="ConfirmPassword" Display="Dynamic" CssClass="field-error" ErrorMessage="Repeat the password." />
                <asp:CompareValidator runat="server" ControlToValidate="ConfirmPassword" ControlToCompare="Password" Display="Dynamic" CssClass="field-error" ErrorMessage="The two passwords are not the same." />
            </div>
        </div>
        <div class="actions">
            <asp:Button ID="RegisterButton" runat="server" Text="Create account" CssClass="btn" OnClick="Register_Click" />
            <a href="Registration.aspx">Back</a>
        </div>
    </div>
</asp:Content>
