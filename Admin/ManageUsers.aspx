<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
         CodeBehind="ManageUsers.aspx.cs" Inherits="AdminManageUsers"
         Title="IndianCar Admin - Manage Users" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="PageTitleContent" runat="server">
    <h1 class="admin-page-title">Manage Users</h1>
    <p class="admin-page-subtitle">Administer customer accounts, view loyalty details and status</p>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="AdminContent" runat="server">

    <!-- SUCCESS MESSAGE (after delete) -->
    <asp:Panel ID="pnlMsg" runat="server" Visible="false" CssClass="alert alert-success mb-3">
        <asp:Literal ID="litMsg" runat="server" />
    </asp:Panel>

    <!-- ===== USERS TABLE (with each user's booking count) ===== -->
    <div class="admin-card">
        <div class="admin-card-header">
            <h5 class="admin-card-title">Registered Users</h5>
            <input type="text" class="admin-search-input" placeholder="Quick lookup..."
                id="userSearchInput" onkeyup="filterUserTable(this.value)" />
        </div>

        <div style="overflow-x:auto;">
        <table class="admin-table" id="userTable">
            <thead>
                <tr>
                    <th>User ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Total Trips</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <!-- USER ROWS (data from DbHelper.GetUsersWithBookingCount) -->
                <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_ItemCommand">
                    <ItemTemplate>
                        <tr>
                            <td style="font-weight:600;color:#64748B;">UID-<%# Eval("UserID") %></td>
                            <td style="font-weight:600;color:#0B1329;"><%# Eval("FullName") %></td>
                            <td><%# Eval("Email") %></td>
                            <td><%# Eval("Phone") == DBNull.Value || string.IsNullOrEmpty(Eval("Phone").ToString()) ? "N/A" : Eval("Phone") %></td>
                            <td style="text-align:center;font-weight:700;color:#0B1329;">
                                <%# Eval("TotalTrips") %>
                            </td>
                            <td>
                                <span class="badge-active">Active</span>
                            </td>
                            <td style="white-space:nowrap;">
                                <a href='../MyBookings.aspx' class="user-action-btn view">View</a>
                                <span class="user-action-btn activate">Active</span>
                                <!-- DELETE USER -> rptUsers_ItemCommand (deletes user + their data) -->
                                <asp:LinkButton runat="server"
                                    CssClass="user-action-btn delete"
                                    CommandName="DeleteUser"
                                    CommandArgument='<%# Eval("UserID") %>'
                                    OnClientClick="return confirm('Delete this user and their data?');">
                                    Delete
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

<asp:Content ID="ScriptsExtra" ContentPlaceHolderID="ScriptsContent" runat="server">
<script>
function filterUserTable(q) {
    q = q.toLowerCase();
    var rows = document.querySelectorAll('#userTable tbody tr');
    rows.forEach(function(r) {
        r.style.display = r.textContent.toLowerCase().includes(q) ? '' : 'none';
    });
}
</script>
</asp:Content>
