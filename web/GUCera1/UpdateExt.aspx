<%@ Page Title="Extend a thesis" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UpdateExt.aspx.cs" Inherits="GUCera1.UpdateExt" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">Adds one extension to a thesis.</p>
    <div class="card">
        <asp:Panel ID="FormPanel" runat="server" DefaultButton="ExtendButton" CssClass="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Thesis" Text="Thesis" />
                <asp:DropDownList ID="Thesis" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Thesis" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a thesis." />
            </div>
            <div class="actions">
                <asp:Button ID="ExtendButton" runat="server" Text="Add one extension" CssClass="btn" OnClick="Extend_Click" />
                <a href="viewThesis.aspx">Back to theses</a>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
