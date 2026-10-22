<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs"
         Inherits="AdminLoginPage" Title="IndianCar - Admin Login" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>IndianCar — Admin Login</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" />
    <link rel="stylesheet" href="../css/admin.css" />
</head>
<body class="admin-login-body">
<form id="frmLogin" runat="server">
    <!-- ===== ADMIN LOGIN CARD ===== -->
    <div class="admin-login-card">
        <div class="admin-login-logo">
            <div class="admin-login-logo-icon"><i class="bi bi-car-front-fill"></i></div>
            <span class="admin-login-logo-text">Indian<span>Car</span></span>
        </div>
        <div class="admin-badge">ADMIN ACCESS ONLY</div>
        <h2 class="admin-login-title">Admin Sign In</h2>
        <p class="admin-login-sub">Enter your admin credentials to access the panel</p>

        <!-- ERROR MESSAGE (wrong email/password) -->
        <asp:Panel ID="pnlError" runat="server" Visible="false"
            CssClass="alert alert-danger py-2 px-3 mb-3 fs-6">
            <asp:Literal ID="litError" runat="server" />
        </asp:Panel>

        <!-- EMAIL + PASSWORD FIELDS -->
        <label class="admin-login-label">Email Address</label>
        <asp:TextBox ID="txtEmail" runat="server"
            CssClass="admin-login-input"
            TextMode="Email"
            placeholder="admin@indiancar.com" />

        <label class="admin-login-label">Password</label>
        <asp:TextBox ID="txtPassword" runat="server"
            CssClass="admin-login-input"
            TextMode="Password"
            placeholder="••••••••" />

        <!-- LOGIN BUTTON -> btnLogin_Click (checks Users table IsAdmin=1, sets Session["AdminID"]) -->
        <asp:Button ID="btnLogin" runat="server"
            CssClass="admin-login-btn"
            Text="Login to Admin Panel"
            OnClick="btnLogin_Click" />
    </div>
</form>
</body>
</html>
