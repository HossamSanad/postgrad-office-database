<%@ Page Title="Publications" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="addlinkpublication.aspx.cs" Inherits="GUCera1.addlinkpublication" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">Publications linked to your theses. Add a publication first, then link it to a thesis.</p>
    <div class="card">
        <div class="card-head">
            <h2>Linked publications</h2>
            <span class="actions" style="margin-top:0">
                <a class="btn btn-small" href="Addpublication.aspx">Add a publication</a>
                <a class="btn btn-secondary btn-small" href="Linkpublication.aspx">Link to a thesis</a>
            </span>
        </div>
        <div class="table-wrap">
            <asp:GridView ID="Grid" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No publications are linked to your theses yet.">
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
    </div>
</asp:Content>
