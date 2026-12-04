<%@ Page Title="Supervisors" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="viewSupervisors.aspx.cs" Inherits="GUCera1.viewSupervisors" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <div class="table-wrap">
            <asp:GridView ID="Grid" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No supervisors have registered yet.">
                <EmptyDataRowStyle CssClass="empty" />
                <Columns>
                    <asp:BoundField DataField="id" HeaderText="No." />
                    <asp:BoundField DataField="name" HeaderText="Name" />
                    <asp:BoundField DataField="faculty" HeaderText="Faculty" />
                    <asp:BoundField DataField="email" HeaderText="Email" />
                    <asp:HyperLinkField Text="View profile" DataNavigateUrlFields="id" DataNavigateUrlFormatString="AdminSupervisorProfile.aspx?id={0}" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
