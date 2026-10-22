<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
         CodeBehind="ManageBookings.aspx.cs" Inherits="AdminManageBookings"
         Title="IndianCar Admin - Manage Bookings" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="PageTitleContent" runat="server">
    <h1 class="admin-page-title">Manage Bookings</h1>
    <p class="admin-page-subtitle">Approve, complete, or cancel customer rental bookings</p>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="AdminContent" runat="server">

    <!-- SUCCESS MESSAGE (after approve/complete/cancel/delete) -->
    <asp:Panel ID="pnlMsg" runat="server" Visible="false" CssClass="alert alert-success mb-3">
        <asp:Literal ID="litMsg" runat="server" />
    </asp:Panel>

    <!-- ===== BOOKINGS TABLE ===== -->
    <div class="admin-card">
        <div class="admin-card-header">
            <h5 class="admin-card-title">Rental Bookings Log</h5>
            <div class="d-flex align-items-center gap-2">
                <span style="font-size:.78rem;color:#94A3B8;">Filter:</span>
                <!-- STATUS FILTER DROPDOWN (postbacks reload table) -->
                <asp:DropDownList ID="ddlStatusFilter" runat="server"
                    CssClass="admin-filter-select"
                    AutoPostBack="true"
                    OnSelectedIndexChanged="ddlStatusFilter_Changed">
                    <asp:ListItem Value="">All</asp:ListItem>
                    <asp:ListItem Value="Confirmed">Confirmed</asp:ListItem>
                    <asp:ListItem Value="Pending">Pending</asp:ListItem>
                    <asp:ListItem Value="Completed">Completed</asp:ListItem>
                    <asp:ListItem Value="Cancelled">Cancelled</asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>

        <div style="overflow-x:auto;">
        <table class="admin-table">
            <thead>
                <tr>
                    <th>Booking ID</th>
                    <th>Customer &amp; City</th>
                    <th>Car</th>
                    <th>Rental Term</th>
                    <th>Amount</th>
                    <th>Status</th>
                    <th>Quick Actions</th>
                </tr>
            </thead>
            <tbody>
                <!-- BOOKINGS ROWS (data from DbHelper.GetBookingsForAdmin) -->
                <asp:Repeater ID="rptBookings" runat="server" OnItemCommand="rptBookings_ItemCommand">
                    <ItemTemplate>
                        <tr>
                            <td style="font-weight:600;color:#0B1329;">
                                #IC-<%# Eval("CreatedDate","{0:yyyy}") %>-<%# string.Format("{0:D2}", Eval("BookingID")) %>
                            </td>
                            <td>
                                <div style="font-weight:600;font-size:.83rem;color:#0B1329;"><%# Eval("CustomerName") %></div>
                                <div style="font-size:.75rem;color:#94A3B8;"><%# Eval("PickupLocation") %></div>
                            </td>
                            <td><%# Eval("CarModel") %></td>
                            <td style="white-space:nowrap;font-size:.8rem;">
                                <%# Eval("PickupDate","{0:dd MMM}") %> &ndash; <%# Eval("DropDate","{0:dd MMM}") %>
                            </td>
                            <td class="admin-price">&#8377;<%# string.Format("{0:N0}", Eval("GrandTotal")) %></td>
                            <td>
                                <span class='<%# GetStatusBadge(Eval("Status").ToString()) %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </td>
                            <td style="white-space:nowrap;">
                                <!-- ACTION BUTTONS -> rptBookings_ItemCommand (CommandName approve/complete/cancel) -->
                                <asp:LinkButton runat="server" CssClass="btn-qa approve"
                                    CommandName="Approve"
                                    CommandArgument='<%# Eval("BookingID") %>'>
                                    <i class="bi bi-check-lg"></i> Approve
                                </asp:LinkButton>
                                <asp:LinkButton runat="server" CssClass="btn-qa complete"
                                    CommandName="Complete"
                                    CommandArgument='<%# Eval("BookingID") %>'>
                                    <i class="bi bi-check-circle"></i> Complete
                                </asp:LinkButton>
                                <asp:LinkButton runat="server" CssClass="btn-qa cancel"
                                    CommandName="Cancel"
                                    CommandArgument='<%# Eval("BookingID") %>'
                                    OnClientClick="return confirm('Cancel this booking?');">
                                    Cancel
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
