<%@ Page Title="Cancel a thesis" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="cancelThesis.aspx.cs" Inherits="GUCera1.cancelThesis" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">A thesis can only be cancelled when its latest progress report is evaluated 0. Cancelling deletes the thesis with its reports, defenses and registrations. It cannot be undone.</p>
    <div class="card">
        <asp:Panel ID="FormPanel" runat="server" CssClass="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Thesis" Text="Thesis" />
                <asp:DropDownList ID="Thesis" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Thesis" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a thesis." />
            </div>
            <div class="field">
                <span class="choice"><asp:CheckBox ID="Confirm" runat="server" Text="I understand that this deletes the thesis" /></span>
            </div>
            <div class="actions">
                <asp:Button ID="CancelButton" runat="server" Text="Cancel thesis" CssClass="btn btn-danger" OnClick="Cancel_Click" />
            </div>
        </asp:Panel>
    </div>
</asp:Content>
