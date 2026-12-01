<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="Register.aspx.cs" Inherits="RegisterPage"
         Title="IndianCar - Create Account" %>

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
    <!-- ===== REGISTRATION CARD ===== -->
    <div class="auth-container">
        <div class="auth-card">
            <h2 class="auth-title">Create Account</h2>
            <p class="auth-subtitle">Join IndianCar for a seamless rental experience</p>
            
            <!-- ERROR MESSAGE (email already exists / password mismatch / terms not checked) -->
            <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="alert alert-danger py-2 px-3 mb-3 fs-6">
                <asp:Literal ID="litError" runat="server"></asp:Literal>
            </asp:Panel>

            <!-- NAME / EMAIL / PHONE FIELDS -->
            <div class="mb-3">
                <label for="<%= txtFullName.ClientID %>">Full Name</label>
                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Enter your full name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfv_txtFullName" runat="server" ControlToValidate="txtFullName" ErrorMessage="Full name is required" CssClass="field-validation-error" Display="Dynamic" />
            </div>

            <div class="mb-3">
                <label for="<%= txtEmail.ClientID %>">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter your email address" TextMode="Email"></asp:TextBox>
                <asp:RegularExpressionValidator ID="rev_txtEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="^\w+([-+.'\w]*)*@\w+([-.]\w)*\.\w+([-.]\w+)*$" ErrorMessage="Enter a valid email address" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="rfv_txtEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="field-validation-error" Display="Dynamic" />
            </div>
            
            <div class="mb-3">
                <label for="<%= txtPhone.ClientID %>">Phone Number</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="e.g. +91 98765 43210" TextMode="Phone"></asp:TextBox>
                <asp:RegularExpressionValidator ID="rev_txtPhone" runat="server" ControlToValidate="txtPhone" ValidationExpression="^[0-9+\-\s()]{7,15}$" ErrorMessage="Enter a valid phone number" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="rfv_txtPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone number is required" CssClass="field-validation-error" Display="Dynamic" />
            </div>

            <!-- PASSWORD + CONFIRM PASSWORD (both must match) -->
            <div class="mb-3">
                <label for="<%= txtPassword.ClientID %>">Password</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" placeholder="Create strong password" TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfv_txtPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" CssClass="field-validation-error" Display="Dynamic" />
            </div>
            
            <div class="mb-4">
                <label for="<%= txtConfirmPassword.ClientID %>">Confirm Password</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" placeholder="Repeat your password" TextMode="Password"></asp:TextBox>
                <asp:CompareValidator ID="cmv_txtConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword" Operator="Equal" Type="String" ErrorMessage="Passwords do not match" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="rfv_txtConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="Confirm your password" CssClass="field-validation-error" Display="Dynamic" />
            </div>
            
            <!-- TERMS CHECKBOX (required - must be ticked) -->
            <div class="mb-4 form-check">
                <asp:CheckBox ID="chkTerms" runat="server" />
                <label class="form-check-label text-muted" for="<%= chkTerms.ClientID %>" style="font-size: 0.85rem; font-weight: normal; margin-bottom: 0;">I agree to the <a href="About.aspx" class="text-primary text-decoration-none">Terms of Service</a> & <a href="About.aspx" class="text-primary text-decoration-none">Privacy Policy</a></label>
            </div>

            <!-- REGISTER BUTTON -> btnRegister_Click (validates then INSERT into Users table) -->
            <asp:Button ID="btnRegister" runat="server" CssClass="auth-btn" Text="Register" OnClick="btnRegister_Click" />
            
            <!-- ALREADY REGISTERED -> LOGIN PAGE -->
            <div class="auth-links">
                Already have an account? <a href="Login.aspx">Login Here</a>
            </div>
        </div>
    </div>
</asp:Content>
