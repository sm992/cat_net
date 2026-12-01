<%@ Page Title="Student Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="StudentDetails.aspx.cs" Inherits="MiniWebApp.StudentDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h1>Student Details</h1>
    <p class="lead">Single-record view using the <b>DetailsView</b> server control.</p>

    <asp:Label ID="lblNotFound" runat="server" CssClass="msg msg-error" Visible="false" />

    <asp:DetailsView ID="dvStudent" runat="server" AutoGenerateRows="False"
        CssClass="grid details-view" DataKeyNames="StudentId">
        <Fields>
            <asp:BoundField DataField="StudentId" HeaderText="ID" />
            <asp:BoundField DataField="FullName" HeaderText="Full Name" />
            <asp:BoundField DataField="Email" HeaderText="Email" />
            <asp:BoundField DataField="Phone" HeaderText="Phone" />
            <asp:BoundField DataField="Gender" HeaderText="Gender" />
            <asp:BoundField DataField="Course" HeaderText="Course" />
            <asp:BoundField DataField="Marks" HeaderText="Marks" />
            <asp:BoundField DataField="IsActive" HeaderText="Active" />
            <asp:BoundField DataField="CreatedOn" HeaderText="Registered On"
                            DataFormatString="{0:dd-MMM-yyyy}" />
        </Fields>
    </asp:DetailsView>

    <p>
        <asp:HyperLink ID="hlBack" runat="server" NavigateUrl="~/Students.aspx"
                       CssClass="btn btn-blue" Text="← Back to List" />
        <asp:HyperLink ID="hlEdit" runat="server" CssClass="btn btn-orange" Text="Edit this Student" />
    </p>

</asp:Content>
