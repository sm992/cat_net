<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="Default.aspx.cs" Inherits="MiniWebApp.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h1>Welcome to Student Records</h1>
    <p class="lead">
        A mini ASP.NET Web Forms application demonstrating server controls,
        ADO.NET database connectivity and full CRUD operations.
    </p>

    <asp:Image ID="imgLogo" runat="server" ImageUrl="~/Images/logo.svg" AlternateText="Logo"
               CssClass="hero-img" />

    <div class="cards">
        <div class="card">
            <h3>📊 Site Statistics</h3>
            <asp:Literal ID="litStats" runat="server" />
        </div>

        <div class="card">
            <h3>👋 Say Hello (Session demo)</h3>
            <asp:Panel ID="pnlGreet" runat="server" DefaultButton="btnGreet">
                <asp:Label ID="lblName" runat="server" Text="Your name:" AssociatedControlID="txtVisitorName" />
                <asp:TextBox ID="txtVisitorName" runat="server" MaxLength="30" placeholder="Enter your name" />
                <asp:Button ID="btnGreet" runat="server" Text="Save" OnClick="btnGreet_Click" />
                <br /><br />
                <asp:Label ID="lblGreeting" runat="server" CssClass="msg" />
            </asp:Panel>
        </div>
    </div>

    <h2>Quick Links</h2>
    <p>
        <asp:HyperLink ID="hlStudents" runat="server" NavigateUrl="~/Students.aspx" CssClass="btn btn-blue">
            View All Students
        </asp:HyperLink>
        <asp:HyperLink ID="hlAdd" runat="server" NavigateUrl="~/StudentForm.aspx" CssClass="btn btn-orange">
            Add New Student
        </asp:HyperLink>
    </p>

</asp:Content>
