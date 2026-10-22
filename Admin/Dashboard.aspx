<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
         CodeBehind="Dashboard.aspx.cs" Inherits="AdminDashboard"
         Title="IndianCar Admin - Dashboard" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="PageTitleContent" runat="server">
    <h1 class="admin-page-title">Admin Dashboard</h1>
    <p class="admin-page-subtitle">Indian Car Rental System Admin Panel</p>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="AdminContent" runat="server">

    <!-- ============ STAT CARDS (numbers from DbHelper.GetAdminStats) ============ -->
    <div class="admin-stats-row">

        <div class="admin-stat-card">
            <div>
                <div class="admin-stat-label">TOTAL CARS</div>
                <div class="admin-stat-value">
                    <asp:Literal ID="litTotalCars" runat="server">0</asp:Literal>
                </div>
            </div>
            <div class="admin-stat-icon stat-icon-blue">
                <i class="bi bi-car-front-fill"></i>
            </div>
        </div>

        <div class="admin-stat-card">
            <div>
                <div class="admin-stat-label">BOOKINGS</div>
                <div class="admin-stat-value">
                    <asp:Literal ID="litTotalBookings" runat="server">0</asp:Literal>
                </div>
            </div>
            <div class="admin-stat-icon stat-icon-orange">
                <i class="bi bi-calendar-check-fill"></i>
            </div>
        </div>

        <div class="admin-stat-card">
            <div>
                <div class="admin-stat-label">ACTIVE USERS</div>
                <div class="admin-stat-value">
                    <asp:Literal ID="litTotalUsers" runat="server">0</asp:Literal>
                </div>
            </div>
            <div class="admin-stat-icon stat-icon-green">
                <i class="bi bi-people-fill"></i>
            </div>
        </div>

        <div class="admin-stat-card">
            <div>
                <div class="admin-stat-label">REVENUE</div>
                <div class="admin-stat-value" style="font-size:1.4rem;">
                    &#8377;<asp:Literal ID="litRevenue" runat="server">0</asp:Literal>
                </div>
            </div>
            <div class="admin-stat-icon stat-icon-red">
                <i class="bi bi-receipt"></i>
            </div>
        </div>

    </div>

    <!-- ============ RECENT BOOKINGS TABLE ============ -->
    <div class="admin-card">
        <div class="admin-card-header">
            <h5 class="admin-card-title">Recent Bookings</h5>
            <a href="ManageBookings.aspx" class="btn-qa approve">
                All Bookings <i class="bi bi-chevron-down ms-1"></i>
            </a>
        </div>

        <div style="overflow-x:auto;">
        <table class="admin-table">
            <thead>
                <tr>
                    <th>Booking ID</th>
                    <th>Customer</th>
                    <th>Car Model</th>
                    <th>Dates</th>
                    <th>Status</th>
                    <th>Amount</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <!-- LAST 5 BOOKINGS (data from DbHelper.GetRecentBookings) -->
                <asp:Repeater ID="rptRecent" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td style="font-weight:600;color:#0B1329;">
                                #IC-<%# Eval("CreatedDate", "{0:yyyy}") %>-<%# string.Format("{0:D2}", Eval("BookingID")) %>
                            </td>
                            <td><%# Eval("CustomerName") %></td>
                            <td><%# Eval("CarModel") %></td>
                            <td style="white-space:nowrap;">
                                <%# Eval("PickupDate","{0:dd MMM}") %> &ndash; <%# Eval("DropDate","{0:dd MMM}") %>
                            </td>
                            <td>
                                <span class='<%# GetStatusBadge(Eval("Status").ToString()) %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </td>
                            <td class="admin-price">&#8377;<%# string.Format("{0:N0}", Eval("GrandTotal")) %></td>
                            <td>
                                <a href="ManageBookings.aspx" class="admin-action-btn view" title="View">
                                    <i class="bi bi-eye"></i>
                                </a>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
        </div>
    </div>

</asp:Content>
