<%@ Page Title="Student publications" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="publications.aspx.cs" Inherits="GUCera1.publications" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <asp:Panel ID="FormPanel" runat="server" DefaultButton="ShowButton" CssClass="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="StudentList" Text="Student" />
                <asp:DropDownList ID="StudentList" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="StudentList" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a student." />
            </div>
            <div class="actions">
                <asp:Button ID="ShowButton" runat="server" Text="Show publications" CssClass="btn" OnClick="Show_Click" />
            </div>
        </asp:Panel>
    </div>
    <asp:Panel ID="ResultPanel" runat="server" CssClass="card" Visible="false">
        <h2><asp:Literal ID="ResultHeading" runat="server" Mode="Encode" /></h2>
        <div class="table-wrap">
            <asp:GridView ID="Grid" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No publications are linked to this student's theses.">
                <EmptyDataRowStyle CssClass="empty" />
                <Columns>
                    <asp:BoundField DataField="id" HeaderText="No." />
                    <asp:BoundField DataField="title" HeaderText="Title" />
                    <asp:BoundField DataField="dateOfPublication" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" ItemStyle-CssClass="nowrap" />
                    <asp:BoundField DataField="host" HeaderText="Host" />
                    <asp:BoundField DataField="place" HeaderText="Place" />
                    <asp:BoundField DataField="acceptedText" HeaderText="Accepted" />
                </Columns>
            </asp:GridView>
        </div>
    </asp:Panel>
</asp:Content>
