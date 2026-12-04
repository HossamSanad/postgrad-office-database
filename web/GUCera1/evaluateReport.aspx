<%@ Page Title="Progress reports" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="evaluateReport.aspx.cs" Inherits="GUCera1.evaluateReport" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">The progress reports of your students. Evaluate a report from 0 (lowest) to 3. A thesis can be cancelled when its latest report is evaluated 0.</p>
    <div class="card">
        <h2>Reports</h2>
        <div class="table-wrap">
            <asp:GridView ID="Grid" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="Your students have no progress reports yet.">
                <EmptyDataRowStyle CssClass="empty" />
                <Columns>
                    <asp:BoundField DataField="thesisText" HeaderText="Thesis" />
                    <asp:BoundField DataField="student" HeaderText="Student" />
                    <asp:BoundField DataField="no" HeaderText="Report" />
                    <asp:BoundField DataField="date" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" ItemStyle-CssClass="nowrap" />
                    <asp:BoundField DataField="state" HeaderText="State" NullDisplayText="Not filled in" />
                    <asp:BoundField DataField="description" HeaderText="Description" NullDisplayText="Not filled in" />
                    <asp:BoundField DataField="evalText" HeaderText="Evaluation" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
    <div class="card">
        <h2>Evaluate a report</h2>
        <asp:Panel ID="FormPanel" runat="server" DefaultButton="EvaluateButton" CssClass="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Report" Text="Report" />
                <asp:DropDownList ID="Report" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Report" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a report." />
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Evaluation" Text="Evaluation" />
                <asp:DropDownList ID="Evaluation" runat="server">
                    <asp:ListItem Value="" Text="Choose an evaluation" />
                    <asp:ListItem Value="0" Text="0 (lowest)" />
                    <asp:ListItem Value="1" Text="1" />
                    <asp:ListItem Value="2" Text="2" />
                    <asp:ListItem Value="3" Text="3 (highest)" />
                </asp:DropDownList>
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Evaluation" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose an evaluation." />
            </div>
            <div class="actions">
                <asp:Button ID="EvaluateButton" runat="server" Text="Save evaluation" CssClass="btn" OnClick="Evaluate_Click" />
            </div>
        </asp:Panel>
    </div>
</asp:Content>
