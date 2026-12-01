<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="ContactUs.aspx.cs" Inherits="ContactUsPage"
         Title="MySite - Contact Us" %>

<asp:Content ID="HeadExtra" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <h1 class="page-title">Contact Us</h1>

    <div class="contact-wrap">

        <!-- =========== CONTACT FORM =========== -->
        <div class="contact-form">

            <asp:ValidationSummary ID="vsSummary" runat="server"
                                   CssClass="val-summary"
                                   HeaderText="Please fix the following:"
                                   DisplayMode="BulletList"
                                   ShowSummary="true" />

            <!-- Shown after a successful send -->
            <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="form-message">
                <asp:Literal ID="litSuccess" runat="server" />
            </asp:Panel>

            <div class="form-row">
                <label for="<%= txtName.ClientID %>">Your Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="field" placeholder="Enter your name" />
                <asp:RequiredFieldValidator ID="rfvName" runat="server"
                                            ControlToValidate="txtName"
                                            ErrorMessage="Name is required"
                                            Text="*" Display="Dynamic"
                                            SetFocusOnError="true" />
            </div>

            <div class="form-row">
                <label for="<%= txtEmail.ClientID %>">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="field" TextMode="Email"
                             placeholder="you@example.com" />
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                                            ControlToValidate="txtEmail"
                                            ErrorMessage="Email is required"
                                            Text="*" Display="Dynamic"
                                            SetFocusOnError="true" />
                <asp:RegularExpressionValidator ID="revEmail" runat="server"
                                                ControlToValidate="txtEmail"
                                                ValidationExpression="\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                                ErrorMessage="Enter a valid email address"
                                                Text="*" Display="Dynamic"
                                                SetFocusOnError="true" />
            </div>

            <div class="form-row">
                <label for="<%= txtSubject.ClientID %>">Subject</label>
                <asp:TextBox ID="txtSubject" runat="server" CssClass="field"
                             placeholder="How can I help you?" />
                <asp:RequiredFieldValidator ID="rfvSubject" runat="server"
                                            ControlToValidate="txtSubject"
                                            ErrorMessage="Subject is required"
                                            Text="*" Display="Dynamic"
                                            SetFocusOnError="true" />
            </div>

            <div class="form-row">
                <label for="<%= txtMessage.ClientID %>">Message</label>
                <asp:TextBox ID="txtMessage" runat="server" CssClass="field"
                             TextMode="MultiLine" Rows="5"
                             placeholder="Type your message here..." />
                <asp:RequiredFieldValidator ID="rfvMessage" runat="server"
                                            ControlToValidate="txtMessage"
                                            ErrorMessage="Message is required"
                                            Text="*" Display="Dynamic"
                                            SetFocusOnError="true" />
            </div>

            <div class="form-row">
                <asp:Button ID="btnSend" runat="server" Text="Send Message" OnClick="btnSend_Click"
                            CssClass="theme-btn" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click"
                            CausesValidation="false" CssClass="theme-btn ic-btn-secondary" />
            </div>

        </div>

        <!-- =========== CONTACT INFORMATION =========== -->
        <div class="contact-info">
            <h3>Get in Touch</h3>
            <p><strong>Email:</strong> <asp:Literal ID="litEmailInfo" runat="server" /></p>
            <p><strong>Phone:</strong> +91 98765 43210</p>
            <p><strong>Address:</strong> Rajkot, Gujarat, India</p>
            <p><strong>Working hours:</strong> Mon - Sat, 9 AM - 6 PM</p>
        </div>

    </div>

</asp:Content>
