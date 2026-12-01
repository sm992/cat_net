<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="Contact.aspx.cs" Inherits="ContactPage"
         Title="IndianCar - Contact Us" %>

<asp:Content ID="HeadExtra" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <asp:ValidationSummary ID="vsPage" runat="server" CssClass="validation-summary-errors" HeaderText="Please fix:" DisplayMode="BulletList" ShowSummary="true" />

    <div class="contact-page-wrap">
        <div class="container py-5">
            <div class="row g-4 align-items-start">

                <!-- =========== LEFT: Contact Form =========== -->
                <div class="col-lg-7">
                    <div class="contact-card">
                        <h2 class="contact-form-title">Get in Touch</h2>
                        <p class="contact-form-subtitle">
                            Send us a message and our support team will get back to you within 24 hours.
                        </p>

                        <!-- SUCCESS / ERROR MESSAGES (after send) -->
                        <asp:Panel ID="pnlSuccess" runat="server" Visible="false"
                            CssClass="alert alert-success mb-4">
                            <i class="bi bi-check-circle-fill me-2"></i>
                            Your message has been sent! We'll get back to you within 24 hours.
                        </asp:Panel>

                        <asp:Panel ID="pnlError" runat="server" Visible="false"
                            CssClass="alert alert-danger mb-4">
                            <asp:Literal ID="litError" runat="server" />
                        </asp:Panel>

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="contact-label" for="<%= txtName.ClientID %>">Your Name</label>
                                <asp:TextBox ID="txtName" runat="server"
                                    CssClass="contact-input"
                                    placeholder="Rahul Sharma" />
                <asp:RequiredFieldValidator ID="rfv_txtName" runat="server" ControlToValidate="txtName" ErrorMessage="Your name is required" CssClass="field-validation-error" Display="Dynamic" />
                            </div>
                            <div class="col-md-6">
                                <label class="contact-label" for="<%= txtEmail.ClientID %>">Email Address</label>
                                <asp:TextBox ID="txtEmail" runat="server"
                                    CssClass="contact-input"
                                    TextMode="Email"
                                    placeholder="rahul@example.com" />
                <asp:RegularExpressionValidator ID="rev_txtEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="^\w+([-+.'\w]*)*@\w+([-.]\w)*\.\w+([-.]\w+)*$" ErrorMessage="Enter a valid email address" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="rfv_txtEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="field-validation-error" Display="Dynamic" />
                            </div>
                            <div class="col-12">
                                <label class="contact-label" for="<%= txtSubject.ClientID %>">Subject</label>
                                <asp:TextBox ID="txtSubject" runat="server"
                                    CssClass="contact-input"
                                    placeholder="How can we help you?" />
                <asp:RequiredFieldValidator ID="rfv_txtSubject" runat="server" ControlToValidate="txtSubject" ErrorMessage="Subject is required" CssClass="field-validation-error" Display="Dynamic" />
                            </div>
                            <div class="col-12">
                                <label class="contact-label" for="<%= txtMessage.ClientID %>">Message</label>
                                <asp:TextBox ID="txtMessage" runat="server"
                                    CssClass="contact-input contact-textarea"
                                    TextMode="MultiLine"
                                    Rows="5"
                                    placeholder="Type your detailed message or feedback here..." />
                <asp:RequiredFieldValidator ID="rfv_txtMessage" runat="server" ControlToValidate="txtMessage" ErrorMessage="Message is required" CssClass="field-validation-error" Display="Dynamic" />
                            </div>
                            <div class="col-12 mt-2">
                                <!-- SEND BUTTON -> btnSend_Click (INSERT into ContactMessages table) -->
                        <asp:Button ID="btnSend" runat="server"
                                    CssClass="btn-send-message"
                                    Text="Send Message"
                                    OnClick="btnSend_Click" />
                            </div>
                        </div>
                    </div>
                </div>

                <!-- =========== RIGHT: Contact Info Cards =========== -->
                <div class="col-lg-5">
                    <div class="contact-info-card">
                        <div class="contact-info-icon">
                            <i class="bi bi-telephone-fill"></i>
                        </div>
                        <div>
                            <div class="contact-info-label">CALL SUPPORT</div>
                            <div class="contact-info-value">+91 98765 43210</div>
                            <div class="contact-info-desc">Available 24/7 for active rentals assistance</div>
                        </div>
                    </div>

                    <div class="contact-info-card">
                        <div class="contact-info-icon">
                            <i class="bi bi-envelope-fill"></i>
                        </div>
                        <div>
                            <div class="contact-info-label">EMAIL SUPPORT</div>
                            <div class="contact-info-value">info@indiancar.com</div>
                            <div class="contact-info-desc">General business and partnership queries</div>
                        </div>
                    </div>

                    <div class="contact-info-card">
                        <div class="contact-info-icon">
                            <i class="bi bi-geo-alt-fill"></i>
                        </div>
                        <div>
                            <div class="contact-info-label">HEADQUARTERS ADDRESS</div>
                            <div class="contact-info-value">Raiya Telephone Exchange, 360005</div>
                            <div class="contact-info-desc">Rajkot, Gujarat, India</div>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

</asp:Content>
