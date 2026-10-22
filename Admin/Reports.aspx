<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
         CodeBehind="Reports.aspx.cs" Inherits="AdminReports"
         Title="IndianCar Admin - System Reports" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="PageTitleContent" runat="server">
    <h1 class="admin-page-title">System Reports</h1>
    <p class="admin-page-subtitle">High level summary of booking volumes, monthly revenues and operational performance</p>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="AdminContent" runat="server">

    <!-- ===== REPORT STAT CARDS ===== -->
    <div class="admin-stats-row" style="margin-bottom:22px;">

        <div class="admin-stat-card">
            <div>
                <div class="admin-stat-label">TOTAL BOOKINGS</div>
                <div class="admin-stat-value"><asp:Literal ID="litTotal" runat="server">0</asp:Literal></div>
            </div>
            <div class="admin-stat-icon stat-icon-blue">
                <i class="bi bi-activity"></i>
            </div>
        </div>

        <div class="admin-stat-card">
            <div>
                <div class="admin-stat-label">GROSS REVENUE</div>
                <div class="admin-stat-value" style="font-size:1.3rem;">
                    &#8377;<asp:Literal ID="litRevenue" runat="server">0</asp:Literal>
                </div>
            </div>
            <div class="admin-stat-icon stat-icon-orange">
                <i class="bi bi-lightning-charge-fill"></i>
            </div>
        </div>

        <div class="admin-stat-card">
            <div>
                <div class="admin-stat-label">COMPLETED TRIPS</div>
                <div class="admin-stat-value"><asp:Literal ID="litCompleted" runat="server">0</asp:Literal></div>
            </div>
            <div class="admin-stat-icon stat-icon-green">
                <i class="bi bi-activity"></i>
            </div>
        </div>

        <div class="admin-stat-card">
            <div>
                <div class="admin-stat-label">CANCELLED TRIPS</div>
                <div class="admin-stat-value"><asp:Literal ID="litCancelled" runat="server">0</asp:Literal></div>
            </div>
            <div class="admin-stat-icon stat-icon-red">
                <i class="bi bi-activity"></i>
            </div>
        </div>

    </div>

    <!-- ===== MONTHLY BREAKDOWN TABLE ===== -->
    <div class="admin-card">
        <div class="admin-card-header">
            <h5 class="admin-card-title">Monthly Growth Breakdown</h5>
        </div>
        <div style="overflow-x:auto;">
        <table class="admin-table">
            <thead>
                <tr>
                    <th>Month</th>
                    <th>Total Bookings</th>
                    <th>Completed</th>
                    <th>Cancelled</th>
                    <th>Revenue Generated</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptMonthly" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td style="font-weight:600;color:#0B1329;"><%# Eval("MonthLabel") %></td>
                            <td><%# Eval("TotalBookings") %></td>
                            <td style="color:#10B981;font-weight:700;"><%# Eval("Completed") %></td>
                            <td style="color:#EF4444;font-weight:700;"><%# Eval("Cancelled") %></td>
                            <td style="font-weight:700;color:#0B1329;">
                                &#8377;<%# string.Format("{0:N0}", Eval("Revenue")) %>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>

                <!-- Empty state -->
                <asp:Panel ID="pnlNoData" runat="server" Visible="false">
                    <tr>
                        <td colspan="6" style="text-align:center;padding:40px;color:#94A3B8;">
                            <i class="bi bi-bar-chart-line" style="font-size:2.5rem;display:block;margin-bottom:10px;"></i>
                            No booking data yet. Monthly reports will appear here once bookings are made.
                        </td>
                    </tr>
                </asp:Panel>
            </tbody>
        </table>
        </div>
    </div>

</asp:Content>
