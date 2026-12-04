<%@ Page Title="Students" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminStudents.aspx.cs" Inherits="GUCera1.AdminStudents" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">Students with an ongoing thesis, with the thesis and its supervisor.</p>
    <div class="card">
        <div class="table-wrap">
            <asp:GridView ID="Grid" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No student has an ongoing thesis.">
                <EmptyDataRowStyle CssClass="empty" />
                <Columns>
                    <asp:BoundField DataField="firstName" HeaderText="Student" />
                    <asp:BoundField DataField="title" HeaderText="Thesis" />
                    <asp:BoundField DataField="name" HeaderText="Supervisor" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
