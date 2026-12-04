<%@ Page Title="Reports" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminReports.aspx.cs" Inherits="GUCera1.AdminReports" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <h2>Accepted publications</h2>
        <div class="table-wrap">
            <asp:GridView ID="Publications" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No accepted publication is linked to a thesis.">
                <EmptyDataRowStyle CssClass="empty" />
                <Columns>
                    <asp:BoundField DataField="serialNumber" HeaderText="Thesis no." />
                    <asp:BoundField DataField="title" HeaderText="Publication" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
    <div class="card">
        <h2>Defenses, examiners and supervisors</h2>
        <p class="muted">Defenses of GUC students' theses that have an examiner.</p>
        <div class="table-wrap">
            <asp:GridView ID="Defenses" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No defense has an examiner yet.">
                <EmptyDataRowStyle CssClass="empty" />
                <Columns>
                    <asp:BoundField DataField="thesis" HeaderText="Thesis no." />
                    <asp:BoundField DataField="date" HeaderText="Defense" DataFormatString="{0:yyyy-MM-dd HH:mm}" ItemStyle-CssClass="nowrap" />
                    <asp:BoundField DataField="examiner" HeaderText="Examiner" />
                    <asp:BoundField DataField="supervisor" HeaderText="Supervisor" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
