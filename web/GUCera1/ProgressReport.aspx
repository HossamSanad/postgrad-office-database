<%@ Page Title="Progress reports" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProgressReport.aspx.cs" Inherits="GUCera1.ProgressReport" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">Add a report for a thesis, then fill in its state and description. Your supervisor evaluates it from 0 to 3.</p>
    <div class="card">
        <div class="card-head">
            <h2>Your reports</h2>
            <span class="actions" style="margin-top:0">
                <a class="btn btn-small" href="AddProgressReport.aspx">Add a report</a>
                <a class="btn btn-secondary btn-small" href="FillProgressReport.aspx">Fill in a report</a>
            </span>
        </div>
        <div class="table-wrap">
            <asp:GridView ID="Grid" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No progress reports yet.">
                <EmptyDataRowStyle CssClass="empty" />
                <Columns>
                    <asp:BoundField DataField="thesisText" HeaderText="Thesis" />
                    <asp:BoundField DataField="no" HeaderText="Report" />
                    <asp:BoundField DataField="date" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" ItemStyle-CssClass="nowrap" />
                    <asp:BoundField DataField="state" HeaderText="State" NullDisplayText="Not filled in" />
                    <asp:BoundField DataField="description" HeaderText="Description" NullDisplayText="Not filled in" />
                    <asp:BoundField DataField="evalText" HeaderText="Evaluation" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
