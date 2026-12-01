<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
         CodeBehind="Settings.aspx.cs" Inherits="AdminSettings"
         Title="IndianCar Admin - System Settings" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="PageTitleContent" runat="server">
    <h1 class="admin-page-title">System Settings</h1>
    <p class="admin-page-subtitle">Configure general website metadata, contact points, and localized company bio text</p>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="AdminContent" runat="server">
        <asp:ValidationSummary ID="vsPage" runat="server" CssClass="validation-summary-errors" HeaderText="Please fix:" DisplayMode="BulletList" ShowSummary="true" />

    <!-- SUCCESS / ERROR MESSAGE -->
    <asp:Panel ID="pnlMsg" runat="server" Visible="false" CssClass="alert alert-success mb-3">
        <asp:Literal ID="litMsg" runat="server" />
    </asp:Panel>

    <!-- ===== Quick Links (Settings sub-pages) ===== -->
    <div class="settings-tabs mb-4">
        <a href="Settings.aspx"       class="settings-tab active">General</a>
        <a href="AdminProfile.aspx"   class="settings-tab">Admin Profile</a>
        <a href="ChangePassword.aspx" class="settings-tab">Change Password</a>
    </div>

    <!-- ===== General Config Form ===== -->
    <div class="admin-form-card">
        <h5 class="admin-form-card-title">General Configurations</h5>
        <hr class="admin-form-divider" />

        <div class="row g-4">
            <div class="col-12">
                <label class="admin-form-label">Site Name</label>
                <asp:TextBox ID="txtSiteName" runat="server" CssClass="admin-form-input"
                    placeholder="Indian Car Rental System Admin Panel" />
                <asp:RequiredFieldValidator ID="rfv_txtSiteName" runat="server" ControlToValidate="txtSiteName" ErrorMessage="Site name is required" CssClass="field-validation-error" Display="Dynamic" />
            </div>
            <div class="col-md-6">
                <label class="admin-form-label">Official Contact Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="admin-form-input"
                    TextMode="Email" placeholder="support@indiancarrentals.co.in" />
                <asp:RegularExpressionValidator ID="rev_txtEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="^\w+([-+.'\w]*)*@\w+([-.]\w)*\.\w+([-.]\w+)*$" ErrorMessage="Enter a valid email" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="rfv_txtEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="field-validation-error" Display="Dynamic" />
            </div>
            <div class="col-md-6">
                <label class="admin-form-label">Customer Care Hotline</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="admin-form-input"
                    placeholder="+91 22 8976 5432" />
            </div>
            <div class="col-12">
                <label class="admin-form-label">Corporate Office Address</label>
                <asp:TextBox ID="txtAddress" runat="server" CssClass="admin-form-input"
                    placeholder="402, Signature Towers, Bandra Kurla Complex (BKC), Mumbai, Maharashtra - 400051" />
            </div>
            <div class="col-12">
                <label class="admin-form-label">About Corporate Bio</label>
                <asp:TextBox ID="txtBio" runat="server" CssClass="admin-form-input"
                    TextMode="MultiLine" Rows="4"
                    placeholder="Indian Car Rental System (ICRS) is the nation's premier self-drive and luxury car hire dashboard..." />
            </div>
        </div>

        <div class="admin-form-actions" style="justify-content:flex-start;gap:12px;margin-top:24px;">
            <!-- SAVE / RESET BUTTONS -> btnSave_Click / btnReset_Click -->
            <asp:Button ID="btnSave" runat="server" CssClass="btn-admin-save"
                Text="Save Settings" OnClick="btnSave_Click" />
            <asp:Button ID="btnReset" runat="server" CssClass="btn-admin-cancel"
                Text="Reset" OnClick="btnReset_Click" CausesValidation="false" />
        </div>
    </div>

</asp:Content>
