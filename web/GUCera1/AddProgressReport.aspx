<%@ Page Title="Add a progress report" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AddProgressReport.aspx.cs" Inherits="GUCera1.AddProgressReport" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <asp:Panel ID="FormPanel" runat="server" DefaultButton="AddButton" CssClass="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Thesis" Text="Thesis" />
                <asp:DropDownList ID="Thesis" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Thesis" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a thesis." />
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="ReportNo" Text="Report number" />
                <asp:TextBox ID="ReportNo" runat="server" MaxLength="4" inputmode="numeric" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="ReportNo" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a report number." />
                <asp:RangeValidator runat="server" ControlToValidate="ReportNo" Type="Integer" MinimumValue="1" MaximumValue="9999" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a whole number from 1 to 9999." />
                <span class="hint">Each of your reports needs its own number.</span>
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="ReportDate" Text="Report date" />
                <asp:TextBox ID="ReportDate" runat="server" TextMode="Date" type="date" MaxLength="10" placeholder="YYYY-MM-DD" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="ReportDate" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the report date." />
                <asp:RegularExpressionValidator runat="server" ControlToValidate="ReportDate" Display="Dynamic" CssClass="field-error" ValidationExpression="^\d{4}-\d{2}-\d{2}$" ErrorMessage="Use the form YYYY-MM-DD." />
            </div>
            <div class="actions">
                <asp:Button ID="AddButton" runat="server" Text="Add report" CssClass="btn" OnClick="Add_Click" />
                <a href="ProgressReport.aspx">Cancel</a>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
