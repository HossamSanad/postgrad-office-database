<%@ Page Title="Edit profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="EditStudentProfile.aspx.cs" Inherits="GUCera1.EditStudentProfile" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <asp:Panel ID="ProfilePanel" runat="server" DefaultButton="SaveButton" CssClass="form-wide">
            <div class="field-row">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="FirstName" Text="First name" />
                    <asp:TextBox ID="FirstName" runat="server" MaxLength="20" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="FirstName" ValidationGroup="Profile" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your first name." />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="LastName" Text="Last name" />
                    <asp:TextBox ID="LastName" runat="server" MaxLength="20" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="LastName" ValidationGroup="Profile" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your last name." />
                </div>
            </div>
            <div class="field-row">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="Email" Text="Email" />
                    <asp:TextBox ID="Email" runat="server" MaxLength="50" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="Email" ValidationGroup="Profile" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your email." />
                    <asp:RegularExpressionValidator runat="server" ControlToValidate="Email" ValidationGroup="Profile" Display="Dynamic" CssClass="field-error"
                        ValidationExpression="^\s*[^@\s]+@[^@\s]+\.[^@\s]+\s*$" ErrorMessage="Enter a valid email address." />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="Degree" Text="Degree" />
                    <asp:DropDownList ID="Degree" runat="server">
                        <asp:ListItem Value="" Text="Not set" />
                        <asp:ListItem Value="MSc" Text="Master (MSc)" />
                        <asp:ListItem Value="PhD" Text="Doctorate (PhD)" />
                    </asp:DropDownList>
                </div>
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Address" Text="Address" />
                <asp:TextBox ID="Address" runat="server" MaxLength="50" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Address" ValidationGroup="Profile" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your address." />
            </div>
            <div class="field-row">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="NewPassword" Text="New password" />
                    <asp:TextBox ID="NewPassword" runat="server" TextMode="Password" MaxLength="100" autocomplete="new-password" />
                    <asp:RegularExpressionValidator runat="server" ControlToValidate="NewPassword" ValidationGroup="Profile" Display="Dynamic" CssClass="field-error"
                        ValidationExpression="^[\s\S]{8,100}$" ErrorMessage="Use at least 8 characters." />
                    <span class="hint">Leave empty to keep your current password.</span>
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="ConfirmPassword" Text="Repeat new password" />
                    <asp:TextBox ID="ConfirmPassword" runat="server" TextMode="Password" MaxLength="100" autocomplete="new-password" />
                    <asp:CompareValidator runat="server" ControlToValidate="ConfirmPassword" ControlToCompare="NewPassword" ValidationGroup="Profile" Display="Dynamic" CssClass="field-error" ErrorMessage="The two passwords are not the same." />
                </div>
            </div>
            <div class="actions">
                <asp:Button ID="SaveButton" runat="server" Text="Save profile" CssClass="btn" OnClick="Save_Click" ValidationGroup="Profile" />
                <a href="ViewStudentProfile.aspx">Cancel</a>
            </div>
        </asp:Panel>
    </div>
    <asp:Panel ID="UndergradPanel" runat="server" CssClass="card" DefaultButton="SaveUndergradButton">
        <h2>Undergraduate ID</h2>
        <div class="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="UndergradId" Text="Your GUC undergraduate ID" />
                <asp:TextBox ID="UndergradId" runat="server" MaxLength="9" inputmode="numeric" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="UndergradId" ValidationGroup="Undergrad" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter your undergraduate ID." />
                <asp:RangeValidator runat="server" ControlToValidate="UndergradId" ValidationGroup="Undergrad" Type="Integer" MinimumValue="1" MaximumValue="999999999" Display="Dynamic" CssClass="field-error" ErrorMessage="Use digits only." />
            </div>
            <div class="actions">
                <asp:Button ID="SaveUndergradButton" runat="server" Text="Save undergraduate ID" CssClass="btn btn-secondary" OnClick="SaveUndergrad_Click" ValidationGroup="Undergrad" />
            </div>
        </div>
    </asp:Panel>
</asp:Content>
