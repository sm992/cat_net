<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="Resume.aspx.cs" Inherits="ResumePage"
         Title="MySite - Resume" %>

<asp:Content ID="HeadExtra" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <h1 class="page-title">Resume</h1>

    <!-- ============================
         PERSONAL DETAIL
         ============================ -->
    <fieldset class="resume-fieldset">
        <legend>Personal Detail</legend>

        <div class="resume-row">
            <div class="resume-label">Name:-</div>
            <div class="resume-value">Manav</div>
        </div>
        <div class="resume-row">
            <div class="resume-label">Father Name:-</div>
            <div class="resume-value">Atulbhai</div>
        </div>
        <div class="resume-row">
            <div class="resume-label">Father occupation :-</div>
            <div class="resume-value">Business</div>
        </div>
        <div class="resume-row">
            <div class="resume-label">Date Of birth :-</div>
            <div class="resume-value">27/10/2005</div>
        </div>
    </fieldset>

    <!-- ============================
         ACADEMIC DETAIL
         ============================ -->
    <fieldset class="resume-fieldset">
        <legend>Academic Detail</legend>

        <div class="resume-row">
            <div class="resume-label">10th:-</div>
            <div class="resume-value">92%</div>
        </div>
        <div class="resume-row">
            <div class="resume-label">12th:-</div>
            <div class="resume-value">13.75%</div>
        </div>
        <div class="resume-row">
            <div class="resume-label">B.TECH.:-</div>
            <div class="resume-value">10.50%</div>
        </div>
    </fieldset>

    <!-- ============================
         PROFESSIONAL DETAIL
         ============================ -->
    <fieldset class="resume-fieldset">
        <legend>Professional Detail</legend>

        <div class="resume-row">
            <div class="resume-label">work Experience :-</div>
            <div class="resume-value">NO</div>
        </div>
        <div class="resume-row">
            <div class="resume-label">Previous Salary :-</div>
            <div class="resume-value">NA</div>
        </div>
    </fieldset>

</asp:Content>
