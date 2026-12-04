<%@ Page Title="Issue installments" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="IssueInstallments.aspx.cs" Inherits="GUCera1.IssueInstallments" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">Splits a payment into equal installments, six months apart, starting at the date you choose.</p>
    <div class="card">
        <asp:Panel ID="FormPanel" runat="server" DefaultButton="IssueButton" CssClass="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Payment" Text="Payment" />
                <asp:DropDownList ID="Payment" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Payment" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a payment." />
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="StartDate" Text="Date of the first installment" />
                <asp:TextBox ID="StartDate" runat="server" TextMode="Date" type="date" MaxLength="10" placeholder="YYYY-MM-DD" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="StartDate" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the date of the first installment." />
                <asp:RegularExpressionValidator runat="server" ControlToValidate="StartDate" Display="Dynamic" CssClass="field-error" ValidationExpression="^\d{4}-\d{2}-\d{2}$" ErrorMessage="Use the form YYYY-MM-DD." />
            </div>
            <div class="actions">
                <asp:Button ID="IssueButton" runat="server" Text="Issue installments" CssClass="btn" OnClick="Issue_Click" />
                <a href="IssuePayment.aspx">Issue another payment</a>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
