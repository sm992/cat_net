<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
         CodeBehind="ChangePassword.aspx.cs" Inherits="AdminChangePassword"
         Title="IndianCar Admin - Change Password" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="PageTitleContent" runat="server">
    <h1 class="admin-page-title">Change Password</h1>
    <p class="admin-page-subtitle">Manage and secure your admin credential profile</p>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="AdminContent" runat="server">
        <asp:ValidationSummary ID="vsPage" runat="server" CssClass="validation-summary-errors" HeaderText="Please fix:" DisplayMode="BulletList" ShowSummary="true" />

    <!-- Breadcrumb -->
    <nav class="settings-breadcrumb mb-4">
        <a href="Settings.aspx">Settings</a>
        <i class="bi bi-chevron-right mx-1" style="font-size:.75rem;color:#94A3B8;"></i>
        <span>Change Password</span>
    </nav>

    <!-- Tabs -->
    <div class="settings-tabs mb-4">
        <a href="Settings.aspx"       class="settings-tab">General</a>
        <a href="AdminProfile.aspx"   class="settings-tab">Admin Profile</a>
        <a href="ChangePassword.aspx" class="settings-tab active">Change Password</a>
    </div>

    <!-- Form card -->
    <div class="admin-form-card" style="max-width:560px;">
        <h5 class="admin-form-card-title">Update Password</h5>
        <p class="admin-form-mandatory" style="color:#64748B;font-size:.82rem;margin-bottom:0;">
            Ensure your account is using a long, random password to stay secure.
        </p>
        <hr class="admin-form-divider" />

        <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="alert alert-danger mb-3">
            <asp:Literal ID="litError" runat="server" />
        </asp:Panel>
        <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="alert alert-success mb-3">
            Password updated successfully!
        </asp:Panel>

        <div class="mb-3">
            <label class="admin-form-label">Current Password <span style="color:#EF4444;">*</span></label>
            <asp:TextBox ID="txtCurrent" runat="server" CssClass="admin-form-input"
                TextMode="Password" placeholder="••••••••••••" />
                <asp:RequiredFieldValidator ID="rfv_txtCurrent" runat="server" ControlToValidate="txtCurrent" ErrorMessage="Current password is required" CssClass="field-validation-error" Display="Dynamic" />
        </div>
        <div class="mb-3">
            <label class="admin-form-label">New Password <span style="color:#EF4444;">*</span></label>
            <asp:TextBox ID="txtNew" runat="server" CssClass="admin-form-input"
                TextMode="Password" placeholder="••••••••••••" />
                <asp:RequiredFieldValidator ID="rfv_txtNew" runat="server" ControlToValidate="txtNew" ErrorMessage="New password is required" CssClass="field-validation-error" Display="Dynamic" />
        </div>
        <div class="mb-4">
            <label class="admin-form-label">Confirm New Password <span style="color:#EF4444;">*</span></label>
            <asp:TextBox ID="txtConfirm" runat="server" CssClass="admin-form-input"
                TextMode="Password" placeholder="••••••••••••" />
                <asp:CompareValidator ID="cmv_txtConfirm" runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtNew" Operator="Equal" Type="String" ErrorMessage="Passwords do not match" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="rfv_txtConfirm" runat="server" ControlToValidate="txtConfirm" ErrorMessage="Confirm new password" CssClass="field-validation-error" Display="Dynamic" />
        </div>

        <div style="display:flex;gap:12px;">
            <asp:Button ID="btnUpdate" runat="server" CssClass="btn-admin-save"
                Text="Update Password" OnClick="btnUpdate_Click" />
            <a href="Settings.aspx" class="btn-admin-cancel"
               style="display:inline-flex;align-items:center;text-decoration:none;">Cancel</a>
        </div>
    </div>

</asp:Content>
