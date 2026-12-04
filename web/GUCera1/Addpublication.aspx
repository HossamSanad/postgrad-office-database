<%@ Page Title="Add a publication" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Addpublication.aspx.cs" Inherits="GUCera1.Addpublication" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <asp:Panel ID="FormPanel" runat="server" DefaultButton="AddButton" CssClass="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="PubTitle" Text="Title" />
                <asp:TextBox ID="PubTitle" runat="server" MaxLength="100" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="PubTitle" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the title." />
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="PubDate" Text="Date of publication" />
                <asp:TextBox ID="PubDate" runat="server" TextMode="Date" type="date" MaxLength="10" placeholder="YYYY-MM-DD" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="PubDate" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the date of publication." />
                <asp:RegularExpressionValidator runat="server" ControlToValidate="PubDate" Display="Dynamic" CssClass="field-error" ValidationExpression="^\d{4}-\d{2}-\d{2}$" ErrorMessage="Use the form YYYY-MM-DD." />
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Host" Text="Host" />
                <asp:TextBox ID="Host" runat="server" MaxLength="100" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Host" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the host." />
                <span class="hint">The journal or conference.</span>
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Place" Text="Place" />
                <asp:TextBox ID="Place" runat="server" MaxLength="100" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Place" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the place." />
            </div>
            <div class="field">
                <span class="choice"><asp:CheckBox ID="Accepted" runat="server" Text="The publication was accepted" /></span>
            </div>
            <div class="actions">
                <asp:Button ID="AddButton" runat="server" Text="Add publication" CssClass="btn" OnClick="Add_Click" />
                <a href="addlinkpublication.aspx">Cancel</a>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
