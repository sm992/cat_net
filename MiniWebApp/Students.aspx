<%@ Page Title="Students" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="Students.aspx.cs" Inherits="MiniWebApp.Students" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h1>All Students</h1>
    <p class="lead">Read / Delete records, sort by column, page through results and search the database.</p>

    <%-- ===== Search panel: Panel + DropDownList + TextBox + Validator + Buttons ===== --%>
    <asp:Panel ID="pnlSearch" runat="server" CssClass="search-panel" DefaultButton="btnSearch">
        <asp:Label ID="lblFilterBy" runat="server" Text="Search by:" />
        <asp:DropDownList ID="ddlFilterBy" runat="server" CssClass="inline-ddl">
            <asp:ListItem Text="Name" Value="Name" />
            <asp:ListItem Text="Course" Value="Course" />
            <asp:ListItem Text="Email" Value="Email" />
        </asp:DropDownList>
        <asp:TextBox ID="txtSearch" runat="server" placeholder="Type to search..." CssClass="inline-txt" />
        <asp:RequiredFieldValidator ID="rvSearch" runat="server"
            ControlToValidate="txtSearch" ErrorMessage="Enter a search word"
            ValidationGroup="Search" CssClass="validator" Display="Dynamic" />
        <asp:Button ID="btnSearch" runat="server" Text="Search" ValidationGroup="Search"
                    OnClick="btnSearch_Click" />
        <asp:Button ID="btnClear" runat="server" Text="Show All" CausesValidation="false"
                    OnClick="btnClear_Click" />
        <asp:HyperLink ID="hlAddNew" runat="server" NavigateUrl="~/StudentForm.aspx"
                       CssClass="btn btn-orange" Text="+ Add New" />
    </asp:Panel>

    <p>
        <asp:Label ID="lblStatus" runat="server" CssClass="msg" />
        <asp:Literal ID="litCount" runat="server" />
    </p>

    <%-- ===== GridView: Read + Delete + Sorting + Paging ===== --%>
    <asp:GridView ID="gvStudents" runat="server" AutoGenerateColumns="False"
        DataKeyNames="StudentId" AllowSorting="True" AllowPaging="True" PageSize="5"
        OnSorting="gvStudents_Sorting" OnPageIndexChanging="gvStudents_PageIndexChanging"
        OnRowDeleting="gvStudents_RowDeleting" OnRowDataBound="gvStudents_RowDataBound"
        CssClass="grid" EmptyDataText="No students found in the database.">

        <Columns>
            <asp:BoundField DataField="StudentId" HeaderText="ID" ReadOnly="True" SortExpression="StudentId" />
            <asp:BoundField DataField="FullName" HeaderText="Name" SortExpression="FullName" />
            <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
            <asp:BoundField DataField="Course" HeaderText="Course" SortExpression="Course" />
            <asp:BoundField DataField="Marks" HeaderText="Marks" SortExpression="Marks" />
            <asp:CheckBoxField DataField="IsActive" HeaderText="Active" ReadOnly="True" />

            <asp:HyperLinkField Text="Details" DataNavigateUrlFields="StudentId"
                                DataNavigateUrlFormatString="StudentDetails.aspx?id={0}" />
            <asp:HyperLinkField Text="Edit" DataNavigateUrlFields="StudentId"
                                DataNavigateUrlFormatString="StudentForm.aspx?id={0}" />

            <asp:CommandField ShowDeleteButton="True" DeleteText="Delete" />
        </Columns>

        <PagerStyle CssClass="pager" />
        <EmptyDataTemplate>
            <div class="empty">No records match your search.</div>
        </EmptyDataTemplate>
    </asp:GridView>

</asp:Content>
