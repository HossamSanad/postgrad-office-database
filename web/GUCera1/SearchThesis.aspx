<%@ Page Title="Search theses" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SearchThesis.aspx.cs" Inherits="GUCera1.SearchThesis" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <asp:Panel ID="FormPanel" runat="server" DefaultButton="SearchButton" CssClass="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Keyword" Text="Word in the title" />
                <asp:TextBox ID="Keyword" runat="server" MaxLength="100" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Keyword" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a word to search for." />
            </div>
            <div class="actions">
                <asp:Button ID="SearchButton" runat="server" Text="Search" CssClass="btn" OnClick="Search_Click" />
            </div>
        </asp:Panel>
    </div>
    <asp:Panel ID="ResultPanel" runat="server" CssClass="card" Visible="false">
        <h2><asp:Literal ID="ResultHeading" runat="server" Mode="Encode" /></h2>
        <div class="table-wrap">
            <asp:GridView ID="Grid" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No thesis title contains this text.">
                <EmptyDataRowStyle CssClass="empty" />
                <Columns>
                    <asp:BoundField DataField="serialNumber" HeaderText="No." />
                    <asp:BoundField DataField="title" HeaderText="Title" />
                    <asp:BoundField DataField="field" HeaderText="Field" />
                    <asp:BoundField DataField="type" HeaderText="Type" />
                    <asp:BoundField DataField="startDate" HeaderText="Start" DataFormatString="{0:yyyy-MM-dd}" ItemStyle-CssClass="nowrap" />
                    <asp:BoundField DataField="endDate" HeaderText="End" DataFormatString="{0:yyyy-MM-dd}" ItemStyle-CssClass="nowrap" />
                    <asp:BoundField DataField="grade" HeaderText="Grade" NullDisplayText="Not graded" />
                </Columns>
            </asp:GridView>
        </div>
    </asp:Panel>
</asp:Content>
