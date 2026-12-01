<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="About.aspx.cs" Inherits="MiniWebApp.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h1>About This Application</h1>
    <p class="lead">Demonstrates additional core concepts of ASP.NET Web Forms.</p>

    <%-- ===== MultiView / View + LinkButton postback demo ===== --%>
    <div class="tabs">
        <asp:LinkButton ID="tabOverview" runat="server" Text="Overview"
                        OnClick="tab_Click" CssClass="tab active" />
        <asp:LinkButton ID="tabTech" runat="server" Text="Technologies"
                        OnClick="tab_Click" CssClass="tab" />
        <asp:LinkButton ID="tabContact" runat="server" Text="Contact"
                        OnClick="tab_Click" CssClass="tab" />
    </div>

    <asp:MultiView ID="mvAbout" runat="server" ActiveViewIndex="0">

        <asp:View ID="vwOverview" runat="server">
            <div class="form-card">
                <h3>What this mini app shows</h3>
                <asp:Literal ID="litHtml" runat="server" />
            </div>
        </asp:View>

        <asp:View ID="vwTech" runat="server">
            <div class="form-card">
                <h3>Technologies used</h3>
                <%-- Server Table control with rows added from code-behind --%>
                <asp:Table ID="tblInfo" runat="server" CssClass="grid" />
            </div>
        </asp:View>

        <asp:View ID="vwContact" runat="server">
            <div class="form-card">
                <h3>Calendar (server control)</h3>
                <asp:Calendar ID="calToday" runat="server" CssClass="grid"
                              TitleStyle-BackColor="#f97316" DayHeaderStyle-BackColor="#e5e7eb" />
            </div>
        </asp:View>

    </asp:MultiView>

    <p>
        <asp:Image ID="imgPhoto" runat="server" ImageUrl="~/Images/logo.svg"
                   Width="90px" AlternateText="App logo" />
    </p>

</asp:Content>
