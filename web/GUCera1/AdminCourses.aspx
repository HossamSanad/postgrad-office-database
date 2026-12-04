<%@ Page Title="Courses" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminCourses.aspx.cs" Inherits="GUCera1.AdminCourses" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">Courses are for non-GUC students. A student's number is on the student's profile page.</p>
    <div class="grid-2">
        <div class="card">
            <h2>Courses</h2>
            <div class="table-wrap">
                <asp:GridView ID="Courses" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="There are no courses yet.">
                    <EmptyDataRowStyle CssClass="empty" />
                    <Columns>
                        <asp:BoundField DataField="id" HeaderText="No." />
                        <asp:BoundField DataField="code" HeaderText="Code" />
                        <asp:BoundField DataField="creditHours" HeaderText="Credit hours" />
                        <asp:BoundField DataField="fees" HeaderText="Fees" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
        <asp:Panel ID="AddPanel" runat="server" DefaultButton="AddCourseButton" CssClass="card">
            <h2>Add a course</h2>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Code" Text="Course code" />
                <asp:TextBox ID="Code" runat="server" MaxLength="10" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Code" ValidationGroup="AddCourse" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the course code." />
            </div>
            <div class="field-row">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="CreditHours" Text="Credit hours" />
                    <asp:TextBox ID="CreditHours" runat="server" MaxLength="2" inputmode="numeric" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="CreditHours" ValidationGroup="AddCourse" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the credit hours." />
                    <asp:RangeValidator runat="server" ControlToValidate="CreditHours" ValidationGroup="AddCourse" Type="Integer" MinimumValue="1" MaximumValue="30" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a whole number from 1 to 30." />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="Fees" Text="Fees" />
                    <asp:TextBox ID="Fees" runat="server" MaxLength="7" inputmode="numeric" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="Fees" ValidationGroup="AddCourse" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the fees." />
                    <asp:RangeValidator runat="server" ControlToValidate="Fees" ValidationGroup="AddCourse" Type="Integer" MinimumValue="0" MaximumValue="9999999" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a whole number." />
                </div>
            </div>
            <div class="actions">
                <asp:Button ID="AddCourseButton" runat="server" Text="Add course" CssClass="btn" OnClick="AddCourse_Click" ValidationGroup="AddCourse" />
            </div>
        </asp:Panel>
    </div>
    <div class="grid-2">
        <asp:Panel ID="EnrolPanel" runat="server" DefaultButton="EnrolButton" CssClass="card">
            <h2>Enrol a student</h2>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="EnrolCourse" Text="Course" />
                <asp:DropDownList ID="EnrolCourse" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="EnrolCourse" ValidationGroup="Enrol" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a course." />
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="EnrolStudent" Text="Student number" />
                <asp:TextBox ID="EnrolStudent" runat="server" MaxLength="9" inputmode="numeric" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="EnrolStudent" ValidationGroup="Enrol" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the student number." />
                <asp:RangeValidator runat="server" ControlToValidate="EnrolStudent" ValidationGroup="Enrol" Type="Integer" MinimumValue="1" MaximumValue="999999999" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a whole number." />
            </div>
            <div class="actions">
                <asp:Button ID="EnrolButton" runat="server" Text="Enrol student" CssClass="btn" OnClick="Enrol_Click" ValidationGroup="Enrol" />
            </div>
        </asp:Panel>
        <asp:Panel ID="GradePanel" runat="server" DefaultButton="GradeButton" CssClass="card">
            <h2>Record a grade</h2>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="GradeCourse" Text="Course" />
                <asp:DropDownList ID="GradeCourse" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="GradeCourse" ValidationGroup="Grade" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a course." />
            </div>
            <div class="field-row">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="GradeStudent" Text="Student number" />
                    <asp:TextBox ID="GradeStudent" runat="server" MaxLength="9" inputmode="numeric" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="GradeStudent" ValidationGroup="Grade" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the student number." />
                    <asp:RangeValidator runat="server" ControlToValidate="GradeStudent" ValidationGroup="Grade" Type="Integer" MinimumValue="1" MaximumValue="999999999" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a whole number." />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="Grade" Text="Grade" />
                    <asp:TextBox ID="Grade" runat="server" MaxLength="2" inputmode="numeric" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="Grade" ValidationGroup="Grade" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the grade." />
                    <asp:RangeValidator runat="server" ControlToValidate="Grade" ValidationGroup="Grade" Type="Integer" MinimumValue="0" MaximumValue="99" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a whole number from 0 to 99." />
                </div>
            </div>
            <div class="actions">
                <asp:Button ID="GradeButton" runat="server" Text="Save grade" CssClass="btn" OnClick="Grade_Click" ValidationGroup="Grade" />
            </div>
        </asp:Panel>
    </div>
    <div class="card">
        <h2>Students in a course</h2>
        <asp:Panel ID="ListPanel" runat="server" DefaultButton="ListButton" CssClass="form">
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="ListCourse" Text="Course" />
                <asp:DropDownList ID="ListCourse" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="ListCourse" ValidationGroup="List" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a course." />
            </div>
            <div class="actions">
                <asp:Button ID="ListButton" runat="server" Text="Show students" CssClass="btn btn-secondary" OnClick="List_Click" ValidationGroup="List" />
            </div>
        </asp:Panel>
        <asp:Panel ID="StudentsPanel" runat="server" Visible="false">
            <div class="table-wrap" style="margin-top:16px">
                <asp:GridView ID="Students" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No student is enrolled in this course.">
                    <EmptyDataRowStyle CssClass="empty" />
                    <Columns>
                        <asp:BoundField DataField="firstName" HeaderText="First name" />
                        <asp:BoundField DataField="lastName" HeaderText="Last name" />
                        <asp:BoundField DataField="code" HeaderText="Course" />
                        <asp:BoundField DataField="grade" HeaderText="Grade" NullDisplayText="Not graded" />
                    </Columns>
                </asp:GridView>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
