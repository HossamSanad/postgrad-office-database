<%@ Page Title="Students and theses" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="allNames.aspx.cs" Inherits="GUCera1.allNames" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">The students you supervise, their theses and the years spent on each.</p>
    <div class="card">
        <div class="table-wrap">
            <asp:GridView ID="Grid" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="You do not supervise a thesis yet. The postgraduate office registers theses.">
                <EmptyDataRowStyle CssClass="empty" />
                <Columns>
                    <asp:BoundField DataField="studentId" HeaderText="Student no." />
                    <asp:BoundField DataField="firstName" HeaderText="First name" />
                    <asp:BoundField DataField="lastName" HeaderText="Last name" />
                    <asp:BoundField DataField="kind" HeaderText="Student type" />
                    <asp:BoundField DataField="serialNumber" HeaderText="Thesis no." />
                    <asp:BoundField DataField="title" HeaderText="Thesis" />
                    <asp:BoundField DataField="type" HeaderText="Type" />
                    <asp:BoundField DataField="endDate" HeaderText="Ends" DataFormatString="{0:yyyy-MM-dd}" ItemStyle-CssClass="nowrap" />
                    <asp:BoundField DataField="years" HeaderText="Years" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
