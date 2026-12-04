<%@ Page Title="Payments" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="StudentPayments.aspx.cs" Inherits="GUCera1.StudentPayments" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">Payments issued by the postgraduate office and the installments they are split into.</p>
    <div class="grid-2">
        <div class="card">
            <h2>Upcoming installments</h2>
            <div class="table-wrap">
                <asp:GridView ID="Upcoming" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No upcoming installments.">
                    <EmptyDataRowStyle CssClass="empty" />
                    <Columns>
                        <asp:BoundField DataField="date" HeaderText="Due" DataFormatString="{0:yyyy-MM-dd}" ItemStyle-CssClass="nowrap" />
                        <asp:BoundField DataField="amount" HeaderText="Amount" DataFormatString="{0:N2}" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
        <div class="card">
            <h2>Missed installments</h2>
            <div class="table-wrap">
                <asp:GridView ID="Missed" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No missed installments.">
                    <EmptyDataRowStyle CssClass="empty" />
                    <Columns>
                        <asp:BoundField DataField="date" HeaderText="Was due" DataFormatString="{0:yyyy-MM-dd}" ItemStyle-CssClass="nowrap" />
                        <asp:BoundField DataField="amount" HeaderText="Amount" DataFormatString="{0:N2}" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
    <div class="card">
        <h2>Thesis payments</h2>
        <div class="table-wrap">
            <asp:GridView ID="ThesisPayments" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No thesis payment has installments yet.">
                <EmptyDataRowStyle CssClass="empty" />
                <Columns>
                    <asp:BoundField DataField="payment" HeaderText="Payment" />
                    <asp:BoundField DataField="amount" HeaderText="Amount" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="fund" HeaderText="Fund %" />
                    <asp:BoundField DataField="installments" HeaderText="Installments" />
                    <asp:BoundField DataField="installmentAmount" HeaderText="Installment" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="installmentDate" HeaderText="Due" DataFormatString="{0:yyyy-MM-dd}" ItemStyle-CssClass="nowrap" />
                    <asp:BoundField DataField="paidText" HeaderText="Paid" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
    <asp:Panel ID="CoursePanel" runat="server" CssClass="card">
        <h2>Course payments</h2>
        <div class="table-wrap">
            <asp:GridView ID="CoursePayments" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No course payment has installments yet.">
                <EmptyDataRowStyle CssClass="empty" />
                <Columns>
                    <asp:BoundField DataField="payment" HeaderText="Payment" />
                    <asp:BoundField DataField="amount" HeaderText="Amount" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="fund" HeaderText="Fund %" />
                    <asp:BoundField DataField="installments" HeaderText="Installments" />
                    <asp:BoundField DataField="installmentAmount" HeaderText="Installment" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="installmentDate" HeaderText="Due" DataFormatString="{0:yyyy-MM-dd}" ItemStyle-CssClass="nowrap" />
                    <asp:BoundField DataField="paidText" HeaderText="Paid" />
                </Columns>
            </asp:GridView>
        </div>
    </asp:Panel>
</asp:Content>
