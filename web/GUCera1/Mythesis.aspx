<%@ Page Title="Theses" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Mythesis.aspx.cs" Inherits="GUCera1.Mythesis" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">The theses you are registered for. The postgraduate office registers theses.</p>
    <div class="card">
        <div class="table-wrap">
            <asp:GridView ID="Grid" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="You are not registered for a thesis yet.">
                <EmptyDataRowStyle CssClass="empty" />
                <Columns>
                    <asp:BoundField DataField="serialNumber" HeaderText="No." />
                    <asp:BoundField DataField="title" HeaderText="Title" />
                    <asp:BoundField DataField="field" HeaderText="Field" />
                    <asp:BoundField DataField="type" HeaderText="Type" />
                    <asp:BoundField DataField="startDate" HeaderText="Start" DataFormatString="{0:yyyy-MM-dd}" ItemStyle-CssClass="nowrap" />
                    <asp:BoundField DataField="endDate" HeaderText="End" DataFormatString="{0:yyyy-MM-dd}" ItemStyle-CssClass="nowrap" />
                    <asp:BoundField DataField="defenseDate" HeaderText="Defense" DataFormatString="{0:yyyy-MM-dd}" ItemStyle-CssClass="nowrap" NullDisplayText="Not set" />
                    <asp:BoundField DataField="years" HeaderText="Years" />
                    <asp:BoundField DataField="grade" HeaderText="Grade" NullDisplayText="Not graded" />
                    <asp:BoundField DataField="noOfExtensions" HeaderText="Extensions" NullDisplayText="0" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
