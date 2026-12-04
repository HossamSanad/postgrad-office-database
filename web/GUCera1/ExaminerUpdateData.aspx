<%@ Page Title="Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ExaminerUpdateData.aspx.cs" Inherits="GUCera1.ExaminerUpdateData" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <asp:Panel ID="FormPanel" runat="server" DefaultButton="SaveButton" CssClass="form-wide">
            <div class="field-row">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="FirstName" Text="First name" />
                    <asp:TextBox ID="FirstName" runat="server" MaxLength="20" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="FirstName" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your first name." />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="LastName" Text="Last name" />
                    <asp:TextBox ID="LastName" runat="server" MaxLength="20" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="LastName" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your last name." />
                    <span class="hint">The full name is stored in 20 characters.</span>
                </div>
            </div>
            <div class="field-row">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="Email" Text="Email" />
                    <asp:TextBox ID="Email" runat="server" MaxLength="50" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="Email" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your email." />
                    <asp:RegularExpressionValidator runat="server" ControlToValidate="Email" Display="Dynamic" CssClass="field-error"
                        ValidationExpression="^\s*[^@\s]+@[^@\s]+\.[^@\s]+\s*$" ErrorMessage="Enter a valid email address." />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="FieldOfWork" Text="Field of work" />
                    <asp:TextBox ID="FieldOfWork" runat="server" MaxLength="100" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="FieldOfWork" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your field of work." />
                </div>
            </div>
            <div class="field">
                <span class="label">Based in</span>
                <asp:RadioButtonList ID="National" runat="server" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="choice">
                    <asp:ListItem Value="1" Text="Egypt (national examiner)" />
                    <asp:ListItem Value="0" Text="Abroad (international examiner)" />
                </asp:RadioButtonList>
            </div>
            <div class="field-row">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="NewPassword" Text="New password" />
                    <asp:TextBox ID="NewPassword" runat="server" TextMode="Password" MaxLength="100" autocomplete="new-password" />
                    <asp:RegularExpressionValidator runat="server" ControlToValidate="NewPassword" Display="Dynamic" CssClass="field-error"
                        ValidationExpression="^[\s\S]{8,100}$" ErrorMessage="Use at least 8 characters." />
                    <span class="hint">Leave empty to keep your current password.</span>
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="ConfirmPassword" Text="Repeat new password" />
                    <asp:TextBox ID="ConfirmPassword" runat="server" TextMode="Password" MaxLength="100" autocomplete="new-password" />
                    <asp:CompareValidator runat="server" ControlToValidate="ConfirmPassword" ControlToCompare="NewPassword" Display="Dynamic" CssClass="field-error" ErrorMessage="The two passwords are not the same." />
                </div>
            </div>
            <div class="actions">
                <asp:Button ID="SaveButton" runat="server" Text="Save profile" CssClass="btn" OnClick="Save_Click" />
            </div>
        </asp:Panel>
    </div>
</asp:Content>
