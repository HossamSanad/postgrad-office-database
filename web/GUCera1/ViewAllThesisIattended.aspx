<%@ Page Title="Defenses attended" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ViewAllThesisIattended.aspx.cs" Inherits="GUCera1.ViewAllThesisIattended" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">The theses whose defense you attended. A supervisor adds you to a defense.</p>
    <div class="card">
        <div class="table-wrap">
            <asp:GridView ID="Grid" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="You have not been added to a defense yet.">
                <EmptyDataRowStyle CssClass="empty" />
                <Columns>
                    <asp:BoundField DataField="thesisText" HeaderText="Thesis" />
                    <asp:BoundField DataField="student" HeaderText="Student" />
                    <asp:BoundField DataField="Supervisorname" HeaderText="Supervisor" />
                    <asp:BoundField DataField="defenseDate" HeaderText="Defense" DataFormatString="{0:yyyy-MM-dd HH:mm}" ItemStyle-CssClass="nowrap" />
                    <asp:BoundField DataField="location" HeaderText="Location" />
                    <asp:BoundField DataField="grade" HeaderText="Grade" NullDisplayText="Not graded" />
                    <asp:BoundField DataField="comment" HeaderText="Comment" NullDisplayText="No comment" />
                    <asp:HyperLinkField Text="Grade" DataNavigateUrlFields="serialNumber,dateKey" DataNavigateUrlFormatString="AddGrade.aspx?thesis={0}&amp;date={1}" />
                    <asp:HyperLinkField Text="Comment" DataNavigateUrlFields="serialNumber,dateKey" DataNavigateUrlFormatString="AddComment.aspx?thesis={0}&amp;date={1}" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
