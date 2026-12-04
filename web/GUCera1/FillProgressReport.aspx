<%@ Page Title="Fill in a progress report" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="FillProgressReport.aspx.cs" Inherits="GUCera1.FillProgressReport" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <asp:Panel ID="FormPanel" runat="server" CssClass="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Report" Text="Report" />
                <asp:DropDownList ID="Report" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Report" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a report." />
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="State" Text="State" />
                <asp:TextBox ID="State" runat="server" MaxLength="3" inputmode="numeric" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="State" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the state." />
                <asp:RangeValidator runat="server" ControlToValidate="State" Type="Integer" MinimumValue="0" MaximumValue="100" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a whole number from 0 to 100." />
                <span class="hint">How far the work is, as a whole number from 0 to 100.</span>
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Description" Text="Description" />
                <asp:TextBox ID="Description" runat="server" TextMode="MultiLine" Rows="4" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Description" Display="Dynamic" CssClass="field-error" ErrorMessage="Describe your progress." />
                <asp:RegularExpressionValidator runat="server" ControlToValidate="Description" Display="Dynamic" CssClass="field-error" ValidationExpression="^[\s\S]{1,200}$" ErrorMessage="Use 200 characters or fewer." />
                <span class="hint">Up to 200 characters. Filling in a report sets its date to today.</span>
            </div>
            <div class="actions">
                <asp:Button ID="FillButton" runat="server" Text="Save report" CssClass="btn" OnClick="Fill_Click" />
                <a href="ProgressReport.aspx">Cancel</a>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
