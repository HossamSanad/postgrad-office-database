<%@ Page Title="Register as a student" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="StudentRegister.aspx.cs" Inherits="GUCera1.StudentRegister" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <div class="field">
            <span class="label">Student type</span>
            <asp:RadioButtonList ID="StudentType" runat="server" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="choice">
                <asp:ListItem Value="1" Text="GUC student" Selected="True" />
                <asp:ListItem Value="0" Text="Non-GUC student" />
            </asp:RadioButtonList>
            <span class="hint">GUC students studied at the university before. Non-GUC students also take courses.</span>
        </div>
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
        <div class="field-row">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Faculty" Text="Faculty" />
                <asp:TextBox ID="Faculty" runat="server" MaxLength="20" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Faculty" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your faculty." />
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Address" Text="Address" />
                <asp:TextBox ID="Address" runat="server" MaxLength="50" autocomplete="street-address" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Address" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your address." />
            </div>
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
