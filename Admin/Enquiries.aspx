<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
         CodeBehind="Enquiries.aspx.cs" Inherits="AdminEnquiries"
         Title="IndianCar Admin - Enquiries" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="PageTitleContent" runat="server">
    <h1 class="admin-page-title">Enquiries</h1>
    <p class="admin-page-subtitle">Manage user questions, requests, and feedback messages</p>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="AdminContent" runat="server">

    <!-- SUCCESS MESSAGE (after mark-read / delete) -->
    <asp:Panel ID="pnlMsg" runat="server" Visible="false" CssClass="alert alert-success mb-3">
        <asp:Literal ID="litMsg" runat="server" />
    </asp:Panel>

    <!-- ===== ENQUIRIES TABLE (messages from Contact page) ===== -->
    <div class="admin-card">
        <div class="admin-card-header">
            <h5 class="admin-card-title">Customer Inquiry Log</h5>
            <!-- READ / UNREAD COUNTERS -->
            <div class="d-flex align-items-center gap-3">
                <span class="enq-counter-read">
                    <asp:Literal ID="litReadCount" runat="server">0</asp:Literal> Read
                </span>
                <span style="color:#E2E8F0;">|</span>
                <span class="enq-counter-unread">
                    <asp:Literal ID="litUnreadCount" runat="server">0</asp:Literal> Unread
                </span>
            </div>
        </div>

        <div style="overflow-x:auto;">
        <table class="admin-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Sender</th>
                    <th>Email</th>
                    <th>Subject</th>
                    <th>Message Snippet</th>
                    <th>Date</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <!-- ENQUIRY ROWS (from ContactMessages table) -->
                <asp:Repeater ID="rptEnquiries" runat="server" OnItemCommand="rptEnquiries_ItemCommand">
                    <ItemTemplate>
                        <tr>
                            <td style="font-weight:700;color:#0B1329;">
                                ENQ-<%# string.Format("{0:D3}", Eval("MessageID")) %>
                            </td>
                            <td style="font-weight:600;color:#0B1329;"><%# Eval("FullName") %></td>
                            <td style="color:#64748B;font-size:.8rem;"><%# Eval("Email") %></td>
                            <td style="font-weight:600;"><%# Eval("Subject") %></td>
                            <td style="color:#94A3B8;font-size:.78rem;max-width:90px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;">
                                <%# TruncateMessage(Eval("Message").ToString()) %>
                            </td>
                            <td style="white-space:nowrap;font-size:.8rem;color:#64748B;">
                                <%# Eval("CreatedDate", "{0:dd MMM}") %>
                            </td>
                            <td>
                                <span class='<%# Convert.ToBoolean(Eval("IsRead")) ? "badge-enq-read" : "badge-enq-unread" %>'>
                                    <%# Convert.ToBoolean(Eval("IsRead")) ? "Read" : "Unread" %>
                                </span>
                            </td>
                            <td style="white-space:nowrap;">
                                <!-- ACTIONS -> rptEnquiries_ItemCommand (MarkRead / DeleteEnq) + mailto reply -->
                                <asp:LinkButton runat="server"
                                    CssClass="admin-action-btn view"
                                    CommandName="MarkRead"
                                    CommandArgument='<%# Eval("MessageID") %>'
                                    title="Mark as Read">
                                    <i class="bi bi-eye"></i>
                                </asp:LinkButton>
                                <a href='mailto:<%# Eval("Email") %>' class="admin-action-btn edit" title="Reply by Email">
                                    <i class="bi bi-envelope"></i>
                                </a>
                                <asp:LinkButton runat="server"
                                    CssClass="admin-action-btn delete"
                                    CommandName="DeleteEnq"
                                    CommandArgument='<%# Eval("MessageID") %>'
                                    OnClientClick="return confirm('Delete this enquiry?');"
                                    title="Delete">
                                    <i class="bi bi-trash"></i>
                                </asp:LinkButton>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
        </div>
    </div>

</asp:Content>
