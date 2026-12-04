<%@ Page Title="Comment on a defense" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AddComment.aspx.cs" Inherits="GUCera1.AddComment" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <asp:Panel ID="FormPanel" runat="server" CssClass="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Defense" Text="Defense" />
                <asp:DropDownList ID="Defense" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Defense" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a defense." />
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Comment" Text="Comment" />
                <asp:TextBox ID="Comment" runat="server" TextMode="MultiLine" Rows="5" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Comment" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a comment." />
                <asp:RegularExpressionValidator runat="server" ControlToValidate="Comment" Display="Dynamic" CssClass="field-error" ValidationExpression="^[\s\S]{1,300}$" ErrorMessage="Use 300 characters or fewer." />
                <span class="hint">Up to 300 characters. The course procedure keeps one comment per defense, shared by all its examiners.</span>
            </div>
            <div class="actions">
                <asp:Button ID="SaveButton" runat="server" Text="Save comment" CssClass="btn" OnClick="Save_Click" />
                <a href="ViewAllThesisIattended.aspx">Cancel</a>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
