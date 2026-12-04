<%@ Page Title="Courses and grades" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ViewCoursesGrades.aspx.cs" Inherits="GUCera1.ViewCoursesGrades" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">Non-GUC students take courses alongside the thesis. The postgraduate office enrols you and records the grades.</p>
    <div class="grid-2">
        <div class="card">
            <h2>Your courses</h2>
            <div class="table-wrap">
                <asp:GridView ID="Grades" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="You are not enrolled in a course yet.">
                    <EmptyDataRowStyle CssClass="empty" />
                    <Columns>
                        <asp:BoundField DataField="code" HeaderText="Course" />
                        <asp:BoundField DataField="creditHours" HeaderText="Credit hours" />
                        <asp:BoundField DataField="grade" HeaderText="Grade" NullDisplayText="Not graded" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
        <div class="card">
            <h2>Courses on offer</h2>
            <div class="table-wrap">
                <asp:GridView ID="Courses" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No courses are on offer yet.">
                    <EmptyDataRowStyle CssClass="empty" />
                    <Columns>
                        <asp:BoundField DataField="code" HeaderText="Course" />
                        <asp:BoundField DataField="creditHours" HeaderText="Credit hours" />
                        <asp:BoundField DataField="fees" HeaderText="Fees" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>
