<%@ Page Title="Defenses" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="addExandDefense.aspx.cs" Inherits="GUCera1.addExandDefense" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <p class="lead">Add a defense for a thesis, add examiners to it, and copy the defense grade to the thesis once the examiners have graded it.</p>
    <div class="card">
        <h2>Defenses of your theses</h2>
        <div class="table-wrap">
            <asp:GridView ID="Grid" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" EmptyDataText="No defenses yet.">
                <EmptyDataRowStyle CssClass="empty" />
                <Columns>
                    <asp:BoundField DataField="thesisText" HeaderText="Thesis" />
                    <asp:BoundField DataField="date" HeaderText="Date and time" DataFormatString="{0:yyyy-MM-dd HH:mm}" ItemStyle-CssClass="nowrap" />
                    <asp:BoundField DataField="location" HeaderText="Location" />
                    <asp:BoundField DataField="examiners" HeaderText="Examiners" />
                    <asp:BoundField DataField="grade" HeaderText="Grade" NullDisplayText="Not graded" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
    <div class="grid-2">
        <asp:Panel ID="DefensePanel" runat="server" DefaultButton="AddDefenseButton" CssClass="card">
            <h2>Add a defense</h2>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Thesis" Text="Thesis" />
                <asp:DropDownList ID="Thesis" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Thesis" ValidationGroup="Defense" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a thesis." />
            </div>
            <div class="field-row">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="DefenseDate" Text="Date" />
                    <asp:TextBox ID="DefenseDate" runat="server" TextMode="Date" type="date" MaxLength="10" placeholder="YYYY-MM-DD" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="DefenseDate" ValidationGroup="Defense" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the date." />
                    <asp:RegularExpressionValidator runat="server" ControlToValidate="DefenseDate" ValidationGroup="Defense" Display="Dynamic" CssClass="field-error" ValidationExpression="^\d{4}-\d{2}-\d{2}$" ErrorMessage="Use the form YYYY-MM-DD." />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="DefenseTime" Text="Time" />
                    <asp:TextBox ID="DefenseTime" runat="server" MaxLength="5" Text="10:00" placeholder="HH:MM" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="DefenseTime" ValidationGroup="Defense" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the time." />
                    <asp:RegularExpressionValidator runat="server" ControlToValidate="DefenseTime" ValidationGroup="Defense" Display="Dynamic" CssClass="field-error" ValidationExpression="^([01]\d|2[0-3]):[0-5]\d$" ErrorMessage="Use the 24 hour form HH:MM." />
                </div>
            </div>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="Location" Text="Location" />
                <asp:TextBox ID="Location" runat="server" MaxLength="15" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="Location" ValidationGroup="Defense" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the location." />
                <span class="hint">Up to 15 characters, for example a room number.</span>
            </div>
            <div class="actions">
                <asp:Button ID="AddDefenseButton" runat="server" Text="Add defense" CssClass="btn" OnClick="AddDefense_Click" ValidationGroup="Defense" />
            </div>
        </asp:Panel>
        <asp:Panel ID="GradePanel" runat="server" DefaultButton="CopyGradeButton" CssClass="card">
            <h2>Copy the defense grade to the thesis</h2>
            <p class="muted">Sets the thesis grade to the grade the examiners gave the defense.</p>
            <div class="field">
                <asp:Label runat="server" AssociatedControlID="GradeThesis" Text="Thesis" />
                <asp:DropDownList ID="GradeThesis" runat="server" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="GradeThesis" ValidationGroup="Grade" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a thesis." />
            </div>
            <div class="actions">
                <asp:Button ID="CopyGradeButton" runat="server" Text="Copy grade" CssClass="btn btn-secondary" OnClick="CopyGrade_Click" ValidationGroup="Grade" />
            </div>
        </asp:Panel>
    </div>
    <asp:Panel ID="ExaminerPanel" runat="server" DefaultButton="AddExaminerButton" CssClass="card">
        <h2>Add an examiner to a defense</h2>
        <p class="muted">If an examiner with this email is registered, that examiner is added and the other details are not needed. Otherwise an examiner account is created with the details below.</p>
        <div class="form-wide">
            <div class="field-row">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="Defense" Text="Defense" />
                    <asp:DropDownList ID="Defense" runat="server" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="Defense" ValidationGroup="Examiner" Display="Dynamic" CssClass="field-error" ErrorMessage="Choose a defense." />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="ExaminerEmail" Text="Examiner email" />
                    <asp:TextBox ID="ExaminerEmail" runat="server" MaxLength="50" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="ExaminerEmail" ValidationGroup="Examiner" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter the examiner's email." />
                    <asp:RegularExpressionValidator runat="server" ControlToValidate="ExaminerEmail" ValidationGroup="Examiner" Display="Dynamic" CssClass="field-error"
                        ValidationExpression="^\s*[^@\s]+@[^@\s]+\.[^@\s]+\s*$" ErrorMessage="Enter a valid email address." />
                </div>
            </div>
            <div class="field-row">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="ExaminerName" Text="Name (new examiner)" />
                    <asp:TextBox ID="ExaminerName" runat="server" MaxLength="20" />
                </div>
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="FieldOfWork" Text="Field of work (new examiner)" />
                    <asp:TextBox ID="FieldOfWork" runat="server" MaxLength="100" />
                </div>
            </div>
            <div class="field-row">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="ExaminerPassword" Text="First password (new examiner)" />
                    <asp:TextBox ID="ExaminerPassword" runat="server" TextMode="Password" MaxLength="100" autocomplete="new-password" />
                    <asp:RegularExpressionValidator runat="server" ControlToValidate="ExaminerPassword" ValidationGroup="Examiner" Display="Dynamic" CssClass="field-error"
                        ValidationExpression="^[\s\S]{8,100}$" ErrorMessage="Use at least 8 characters." />
                    <span class="hint">At least 8 characters. The examiner can change it after signing in.</span>
                </div>
                <div class="field">
                    <span class="label">Based in (new examiner)</span>
                    <asp:RadioButtonList ID="National" runat="server" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="choice">
                        <asp:ListItem Value="1" Text="Egypt" Selected="True" />
                        <asp:ListItem Value="0" Text="Abroad" />
                    </asp:RadioButtonList>
                </div>
            </div>
            <div class="actions">
                <asp:Button ID="AddExaminerButton" runat="server" Text="Add examiner" CssClass="btn" OnClick="AddExaminer_Click" ValidationGroup="Examiner" />
            </div>
        </div>
    </asp:Panel>
</asp:Content>
