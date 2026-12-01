<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
         CodeBehind="AdminProfile.aspx.cs" Inherits="AdminProfilePage"
         Title="IndianCar Admin - Admin Profile" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="PageTitleContent" runat="server">
    <h1 class="admin-page-title">Admin Profile</h1>
    <p class="admin-page-subtitle">View and edit your personal profile information</p>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="AdminContent" runat="server">
        <asp:ValidationSummary ID="vsPage" runat="server" CssClass="validation-summary-errors" HeaderText="Please fix:" DisplayMode="BulletList" ShowSummary="true" />

    <!-- Breadcrumb -->
    <nav class="settings-breadcrumb mb-4">
        <a href="Settings.aspx">Settings</a>
        <i class="bi bi-chevron-right mx-1" style="font-size:.75rem;color:#94A3B8;"></i>
        <span>Admin Profile</span>
    </nav>

    <!-- Tabs -->
    <div class="settings-tabs mb-4">
        <a href="Settings.aspx"       class="settings-tab">General</a>
        <a href="AdminProfile.aspx"   class="settings-tab active">Admin Profile</a>
        <a href="ChangePassword.aspx" class="settings-tab">Change Password</a>
    </div>

    <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="alert alert-success mb-3">
        Profile updated successfully!
    </asp:Panel>
    <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="alert alert-danger mb-3">
        <asp:Literal ID="litError" runat="server" />
    </asp:Panel>

    <div class="row g-4 align-items-start">

        <!-- LEFT: Profile Info Card -->
        <div class="col-lg-3">
            <div class="admin-form-card text-center">
                <!-- Avatar circle -->
                <div class="admin-profile-avatar-lg mx-auto">
                    <asp:Literal ID="litAvatarInitial" runat="server">R</asp:Literal>
                </div>
                <div class="admin-profile-name mt-3">
                    <asp:Literal ID="litDisplayName" runat="server">Rajesh Kumar</asp:Literal>
                </div>
                <div class="admin-profile-role">SUPER ADMIN</div>

                <div class="admin-profile-info-list mt-3">
                    <div class="admin-profile-info-row">
                        <i class="bi bi-envelope"></i>
                        <span><asp:Literal ID="litDisplayEmail" runat="server" /></span>
                    </div>
                    <div class="admin-profile-info-row">
                        <i class="bi bi-telephone"></i>
                        <span><asp:Literal ID="litDisplayPhone" runat="server" /></span>
                    </div>
                    <div class="admin-profile-info-row">
                        <i class="bi bi-geo-alt"></i>
                        <span><asp:Literal ID="litDisplayAddress" runat="server" /></span>
                    </div>
                </div>
            </div>
        </div>

        <!-- RIGHT: Edit Form -->
        <div class="col-lg-9">
            <div class="admin-form-card">
                <h5 class="admin-form-card-title">Edit Profile Details</h5>
                <p style="font-size:.8rem;color:#94A3B8;margin-bottom:0;">Keep your business contact and location settings up to date.</p>
                <hr class="admin-form-divider" />

                <div class="row g-3">
                    <div class="col-12">
                        <label class="admin-form-label">Full Name <span style="color:#EF4444;">*</span></label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="admin-form-input" />
                <asp:RequiredFieldValidator ID="rfv_txtFullName" runat="server" ControlToValidate="txtFullName" ErrorMessage="Name is required" CssClass="field-validation-error" Display="Dynamic" />
                    </div>
                    <div class="col-12">
                        <label class="admin-form-label">Email <span style="color:#EF4444;">*</span></label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="admin-form-input" TextMode="Email" />
                <asp:RegularExpressionValidator ID="rev_txtEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="^\w+([-+.'\w]*)*@\w+([-.]\w)*\.\w+([-.]\w+)*$" ErrorMessage="Enter a valid email" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="rfv_txtEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="field-validation-error" Display="Dynamic" />
                    </div>
                    <div class="col-12">
                        <label class="admin-form-label">Phone <span style="color:#EF4444;">*</span></label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="admin-form-input"
                            placeholder="+91 98765 43210" />
                    </div>
                    <div class="col-12">
                        <label class="admin-form-label">Address</label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="admin-form-input"
                            placeholder="Raiya Telephone Exchange, Rajkot, 360005, India" />
                    </div>
                </div>

                <div style="display:flex;gap:12px;margin-top:24px;">
                    <asp:Button ID="btnUpdate" runat="server" CssClass="btn-admin-save"
                        Text="Update Profile" OnClick="btnUpdate_Click" />
                    <a href="Settings.aspx" class="btn-admin-cancel"
                       style="display:inline-flex;align-items:center;text-decoration:none;">Cancel</a>
                </div>
            </div>
        </div>

    </div>

</asp:Content>
