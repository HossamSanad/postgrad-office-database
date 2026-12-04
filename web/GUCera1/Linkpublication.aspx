<%@ Page Title="Link a publication to a thesis" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Linkpublication.aspx.cs" Inherits="GUCera1.Linkpublication" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <asp:Panel ID="FormPanel" runat="server" DefaultButton="LinkPubButton" CssClass="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="PublicationNo" Text="Publication number" />
                <asp:TextBox ID="PublicationNo" runat="server" MaxLength="9" inputmode="numeric" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="PublicationNo" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the publication number." />
                <asp:RangeValidator runat="server" ControlToValidate="PublicationNo" Type="Integer" MinimumValue="1" MaximumValue="999999999" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a whole number." />
                <span class="hint">The number you were given when you added the publication.</span>
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Thesis" Text="Thesis" />
                <asp:DropDownList ID="Thesis" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Thesis" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a thesis." />
            </div>
            <div class="actions">
                <asp:Button ID="LinkPubButton" runat="server" Text="Link publication" CssClass="btn" OnClick="Link_Click" />
                <a href="addlinkpublication.aspx">Cancel</a>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
