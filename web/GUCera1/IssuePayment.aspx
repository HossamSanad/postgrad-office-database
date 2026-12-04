<%@ Page Title="Issue a thesis payment" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="IssuePayment.aspx.cs" Inherits="GUCera1.IssuePayment" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">Creates the payment of a thesis. Split it into installments on the next page.</p>
    <div class="card">
        <asp:Panel ID="FormPanel" runat="server" DefaultButton="IssueButton" CssClass="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Thesis" Text="Thesis" />
                <asp:DropDownList ID="Thesis" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Thesis" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a thesis." />
                <span class="hint">A new payment replaces the payment the thesis already has.</span>
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Amount" Text="Amount" />
                <asp:TextBox ID="Amount" runat="server" MaxLength="5" inputmode="numeric" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Amount" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the amount." />
                <asp:RangeValidator runat="server" ControlToValidate="Amount" Type="Integer" MinimumValue="1" MaximumValue="99999" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a whole number from 1 to 99999." />
            </div>
            <div class="field-row">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="Installments" Text="Number of installments" />
                    <asp:TextBox ID="Installments" runat="server" MaxLength="2" inputmode="numeric" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="Installments" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the number of installments." />
                    <asp:RangeValidator runat="server" ControlToValidate="Installments" Type="Integer" MinimumValue="1" MaximumValue="24" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a whole number from 1 to 24." />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="Fund" Text="Fund percentage" />
                    <asp:TextBox ID="Fund" runat="server" MaxLength="2" inputmode="numeric" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="Fund" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the fund percentage." />
                    <asp:RangeValidator runat="server" ControlToValidate="Fund" Type="Integer" MinimumValue="0" MaximumValue="99" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a whole number from 0 to 99." />
                </div>
            </div>
            <div class="actions">
                <asp:Button ID="IssueButton" runat="server" Text="Issue payment" CssClass="btn" OnClick="Issue_Click" />
            </div>
        </asp:Panel>
    </div>
</asp:Content>
