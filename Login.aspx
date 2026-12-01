<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="Login.aspx.cs" Inherits="LoginPage"
         Title="IndianCar - Login" %>

<asp:Content ID="HeadExtra" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .auth-container {
            background-color: #f4f6f9;
            min-height: calc(100vh - 350px);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 15px;
        }
        .auth-card {
            background: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            width: 100%;
            max-width: 450px;
        }
        .auth-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: #0B1329;
            text-align: center;
            margin-bottom: 5px;
        }
        .auth-subtitle {
            text-align: center;
            color: #64748B;
            font-size: 0.9rem;
            margin-bottom: 30px;
        }
        .auth-card label {
            font-weight: 600;
            font-size: 0.85rem;
            color: #334155;
            margin-bottom: 8px;
        }
        .auth-card .form-control {
            padding: 12px 15px;
            border-radius: 8px;
            border: 1px solid #cbd5e1;
            font-size: 0.95rem;
        }
        .auth-card .form-control:focus {
            border-color: #1565C0;
            box-shadow: 0 0 0 3px rgba(21,101,192,0.1);
        }
        .auth-btn {
            background-color: #1565C0;
            color: white;
            padding: 12px;
            border-radius: 8px;
            font-weight: 700;
            width: 100%;
            border: none;
            margin-top: 10px;
        }
        .auth-btn:hover {
            background-color: #0D47A1;
        }
        .auth-links {
            text-align: center;
            margin-top: 20px;
            font-size: 0.9rem;
            color: #64748B;
        }
        .auth-links a {
            color: #FF8C00;
            font-weight: 600;
            text-decoration: none;
        }
        .auth-links a:hover {
            text-decoration: underline;
        }
        .auth-card .form-check {
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .auth-card .form-check input[type="checkbox"] {
            width: 16px;
            height: 16px;
            margin: 0;
            flex: 0 0 auto;
        }
        .auth-card .form-check label {
            margin: 0;
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <asp:ValidationSummary ID="vsPage" runat="server" CssClass="validation-summary-errors" HeaderText="Please fix:" DisplayMode="BulletList" ShowSummary="true" />
    <!-- ===== LOGIN CARD ===== -->
    <div class="auth-container">
        <div class="auth-card">
            <h2 class="auth-title">Welcome Back</h2>
            <p class="auth-subtitle">Log in to manage your car bookings</p>
            
            <!-- ERROR MESSAGE (wrong email/password) -->
            <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="alert alert-danger py-2 px-3 mb-3 fs-6">
                <asp:Literal ID="litError" runat="server"></asp:Literal>
            </asp:Panel>

            <!-- EMAIL FIELD -->
            <div class="mb-3">
                <label for="<%= txtEmail.ClientID %>">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter your email address" TextMode="Email"></asp:TextBox>
                <asp:RegularExpressionValidator ID="rev_txtEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="^\w+([-+.'\w]*)*@\w+([-.]\w)*\.\w+([-.]\w+)*$" ErrorMessage="Enter a valid email address" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="rfv_txtEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="field-validation-error" Display="Dynamic" />
            </div>
            
            <!-- PASSWORD FIELD -->
            <div class="mb-3">
                <label for="<%= txtPassword.ClientID %>">Password</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" placeholder="••••••••" TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfv_txtPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" CssClass="field-validation-error" Display="Dynamic" />
            </div>
            
            <!-- REMEMBER ME + FORGOT PASSWORD (goes to Contact.aspx) -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div class="form-check">
                    <asp:CheckBox ID="chkRememberMe" runat="server" />
                    <label class="form-check-label text-muted" for="<%= chkRememberMe.ClientID %>" style="font-size: 0.85rem; font-weight: normal; margin-bottom: 0;">Remember Me</label>
                </div>
                <a href="Contact.aspx" class="text-primary text-decoration-none" style="font-size: 0.85rem;">Forgot Password?</a>
            </div>

            <!-- LOGIN BUTTON -> btnLogin_Click (DbHelper.ValidateUser, sets Session["UserID"]) -->
            <asp:Button ID="btnLogin" runat="server" CssClass="auth-btn" Text="Login" OnClick="btnLogin_Click" />
            
            <!-- NO ACCOUNT YET -> REGISTER PAGE -->
            <div class="auth-links">
                Don't have an account? <a href="Register.aspx">Register Here</a>
            </div>
        </div>
    </div>
</asp:Content>
