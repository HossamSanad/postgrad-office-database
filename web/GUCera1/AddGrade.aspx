<%@ Page Title="Grade a defense" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AddGrade.aspx.cs" Inherits="GUCera1.AddGrade" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <asp:Panel ID="FormPanel" runat="server" DefaultButton="SaveButton" CssClass="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Defense" Text="Defense" />
                <asp:DropDownList ID="Defense" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Defense" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a defense." />
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Grade" Text="Grade" />
                <asp:TextBox ID="Grade" runat="server" MaxLength="5" inputmode="decimal" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Grade" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a grade." />
                <asp:RegularExpressionValidator runat="server" ControlToValidate="Grade" Display="Dynamic" CssClass="field-error" ValidationExpression="^\s*\d{1,2}(\.\d{1,2})?\s*$" ErrorMessage="Enter a number from 0 to 99.99, for example 87.5." />
                <span class="hint">From 0 to 99.99. The course schema has no room for 100.</span>
            </div>
            <div class="actions">
                <asp:Button ID="SaveButton" runat="server" Text="Save grade" CssClass="btn" OnClick="Save_Click" />
                <a href="ViewAllThesisIattended.aspx">Cancel</a>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
