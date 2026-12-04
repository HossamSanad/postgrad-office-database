<%@ Page Title="Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ViewStudentProfile.aspx.cs" Inherits="GUCera1.ViewStudentProfile" %>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <div class="grid-2">
        <div class="card">
            <div class="card-head">
                <h2>Details</h2>
                <a class="btn btn-secondary btn-small" href="EditStudentProfile.aspx">Edit profile</a>
            </div>
            <dl class="details">
                <dt>Student number</dt><dd><asp:Literal ID="IdText" runat="server" Mode="Encode" /></dd>
                <dt>Name</dt><dd><asp:Literal ID="NameText" runat="server" Mode="Encode" /></dd>
                <dt>Email</dt><dd><asp:Literal ID="EmailText" runat="server" Mode="Encode" /></dd>
                <dt>Student type</dt><dd><asp:Literal ID="KindText" runat="server" Mode="Encode" /></dd>
                <dt>Degree</dt><dd><asp:Literal ID="DegreeText" runat="server" Mode="Encode" /></dd>
                <dt>Faculty</dt><dd><asp:Literal ID="FacultyText" runat="server" Mode="Encode" /></dd>
                <dt>Address</dt><dd><asp:Literal ID="AddressText" runat="server" Mode="Encode" /></dd>
                <dt>GPA</dt><dd><asp:Literal ID="GpaText" runat="server" Mode="Encode" /></dd>
                <asp:PlaceHolder ID="UndergradRow" runat="server">
                    <dt>Undergraduate ID</dt><dd><asp:Literal ID="UndergradText" runat="server" Mode="Encode" /></dd>
                </asp:PlaceHolder>
            </dl>
        </div>
        <div class="card">
            <h2>Phone numbers</h2>
            <div class="table-wrap">
                <asp:GridView ID="Phones" runat="server" CssClass="data" AutoGenerateColumns="false" GridLines="None" UseAccessibleHeader="true" ShowHeader="false" EmptyDataText="No phone numbers yet.">
                    <EmptyDataRowStyle CssClass="empty" />
                    <Columns>
                        <asp:BoundField DataField="phone" />
                    </Columns>
                </asp:GridView>
            </div>
            <asp:Panel ID="PhonePanel" runat="server" DefaultButton="AddPhoneButton" CssClass="form">
                <div class="field">
                    <asp:Label runat="server" AssociatedControlID="Phone" Text="Add a phone number" />
                    <asp:TextBox ID="Phone" runat="server" MaxLength="10" inputmode="numeric" autocomplete="tel" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="Phone" Display="Dynamic" CssClass="field-error" ErrorMessage="Enter a phone number." />
                    <asp:RangeValidator runat="server" ControlToValidate="Phone" Type="Integer" MinimumValue="1" MaximumValue="2147483647" Display="Dynamic" CssClass="field-error"
                        ErrorMessage="Use digits only. The number must be 2147483647 or less." />
                    <span class="hint">Digits only. The course schema stores phone numbers as whole numbers, so a leading zero is not kept.</span>
                </div>
                <div class="actions">
                    <asp:Button ID="AddPhoneButton" runat="server" Text="Add number" CssClass="btn" OnClick="AddPhone_Click" />
                </div>
            </asp:Panel>
        </div>
    </div>
</asp:Content>
