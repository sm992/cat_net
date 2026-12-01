<%@ Page Title="Student Form" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="StudentForm.aspx.cs" Inherits="MiniWebApp.StudentForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h1><asp:Label ID="lblFormTitle" runat="server" Text="Add New Student" /></h1>
    <p class="lead">Create and Update records with server-side + client-side validation.</p>

    <asp:Panel ID="pnlForm" runat="server" CssClass="form-card">

        <div class="form-row">
            <asp:Label ID="lblName" runat="server" Text="Full Name" AssociatedControlID="txtName" />
            <asp:TextBox ID="txtName" runat="server" MaxLength="100" placeholder="e.g. Priya Sharma" />
            <asp:RequiredFieldValidator ID="rvName" runat="server"
                ControlToValidate="txtName" ErrorMessage="Name is required"
                CssClass="validator" Display="Dynamic" />
        </div>

        <div class="form-row">
            <asp:Label ID="lblEmail" runat="server" Text="Email Address" AssociatedControlID="txtEmail" />
            <asp:TextBox ID="txtEmail" runat="server" MaxLength="100" placeholder="you@example.com" />
            <asp:RequiredFieldValidator ID="rvEmail" runat="server"
                ControlToValidate="txtEmail" ErrorMessage="Email is required"
                CssClass="validator" Display="Dynamic" />
            <asp:RegularExpressionValidator ID="revEmail" runat="server"
                ControlToValidate="txtEmail"
                ValidationExpression="[\w\.\-]+@([\w\-]+\.)+[\w\-]{2,4}"
                ErrorMessage="Invalid email format" CssClass="validator" Display="Dynamic" />
        </div>

        <div class="form-row">
            <asp:Label ID="lblPhone" runat="server" Text="Phone" AssociatedControlID="txtPhone" />
            <asp:TextBox ID="txtPhone" runat="server" MaxLength="15" placeholder="10-digit mobile number" />
            <asp:RegularExpressionValidator ID="revPhone" runat="server"
                ControlToValidate="txtPhone"
                ValidationExpression="^[0-9\-\+\s\(\)]{6,15}$"
                ErrorMessage="Phone must be 6-15 digits" CssClass="validator" Display="Dynamic" />
        </div>

        <div class="form-row">
            <asp:Label ID="lblCourse" runat="server" Text="Course" AssociatedControlID="ddlCourse" />
            <asp:DropDownList ID="ddlCourse" runat="server" />
            <asp:RequiredFieldValidator ID="rvCourse" runat="server"
                ControlToValidate="ddlCourse" InitialValue="-- Select --"
                ErrorMessage="Please select a course" CssClass="validator" Display="Dynamic" />
        </div>

        <div class="form-row">
            <asp:Label ID="lblGender" runat="server" Text="Gender" AssociatedControlID="rblGender" />
            <asp:RadioButtonList ID="rblGender" runat="server" RepeatDirection="Horizontal">
                <asp:ListItem Text="Male" Value="Male" />
                <asp:ListItem Text="Female" Value="Female" />
                <asp:ListItem Text="Other" Value="Other" Selected="True" />
            </asp:RadioButtonList>
        </div>

        <div class="form-row">
            <asp:Label ID="lblMarks" runat="server" Text="Marks (0 - 100)" AssociatedControlID="txtMarks" />
            <asp:TextBox ID="txtMarks" runat="server" MaxLength="3" TextMode="Number" placeholder="e.g. 85" />
            <asp:RequiredFieldValidator ID="rvMarks" runat="server"
                ControlToValidate="txtMarks" ErrorMessage="Marks are required"
                CssClass="validator" Display="Dynamic" />
            <asp:CompareValidator ID="cmpMarks" runat="server"
                ControlToValidate="txtMarks" Type="Integer" Operator="DataTypeCheck"
                ErrorMessage="Marks must be a whole number" CssClass="validator" Display="Dynamic" />
            <asp:RangeValidator ID="rgvMarks" runat="server"
                ControlToValidate="txtMarks" Type="Integer" MinimumValue="0" MaximumValue="100"
                ErrorMessage="Marks must be between 0 and 100" CssClass="validator" Display="Dynamic" />
        </div>

        <div class="form-row">
            <asp:Label ID="lblActive" runat="server" Text="Status" AssociatedControlID="chkActive" />
            <asp:CheckBox ID="chkActive" runat="server" Text="Active student" Checked="true" />
        </div>

        <%-- ValidationSummary shows all error messages in one place --%>
        <asp:ValidationSummary ID="vsErrors" runat="server" CssClass="val-summary"
            HeaderText="Please fix the following:" DisplayMode="BulletList"
            ShowSummary="true" />

        <div class="form-actions">
            <asp:Button ID="btnSave" runat="server" Text="Save Student" CssClass="btn btn-orange"
                        OnClick="btnSave_Click" />
            <asp:HyperLink ID="btnCancel" runat="server" NavigateUrl="~/Students.aspx"
                           CssClass="btn btn-blue" Text="Cancel" />
        </div>

        <p><asp:Label ID="lblFormStatus" runat="server" CssClass="msg" /></p>

    </asp:Panel>

</asp:Content>
