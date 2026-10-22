<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
         CodeBehind="ManageCars.aspx.cs" Inherits="AdminManageCars"
         Title="IndianCar Admin - Manage Fleet" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="PageTitleContent" runat="server">
    <h1 class="admin-page-title">Manage Fleet</h1>
    <p class="admin-page-subtitle">Indian Car Rental System Admin Panel</p>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="AdminContent" runat="server">

    <!-- Filter Bar -->
    <div class="admin-filter-bar">
        <div class="admin-filter-left">
            <asp:DropDownList ID="ddlFuelFilter" runat="server" CssClass="admin-filter-select" AutoPostBack="true" OnSelectedIndexChanged="ddlFuelFilter_Changed">
                <asp:ListItem Value="">Fuel Type</asp:ListItem>
                <asp:ListItem Value="Petrol">Petrol</asp:ListItem>
                <asp:ListItem Value="Diesel">Diesel</asp:ListItem>
                <asp:ListItem Value="Electric">Electric</asp:ListItem>
                <asp:ListItem Value="CNG">CNG</asp:ListItem>
            </asp:DropDownList>
            <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="admin-filter-select" AutoPostBack="true" OnSelectedIndexChanged="ddlStatusFilter_Changed">
                <asp:ListItem Value="">Status</asp:ListItem>
                <asp:ListItem Value="Active">Active</asp:ListItem>
                <asp:ListItem Value="Inactive">Inactive</asp:ListItem>
            </asp:DropDownList>
        </div>
        <a href="AddCar.aspx" class="btn-add-new">
            <i class="bi bi-plus-lg"></i> Add New Car
        </a>
    </div>

    <!-- Alert message -->
    <asp:Panel ID="pnlMsg" runat="server" Visible="false" CssClass="alert alert-success mb-3">
        <asp:Literal ID="litMsg" runat="server" />
    </asp:Panel>

    <!-- Fleet Table -->
    <div class="admin-card">
        <div style="overflow-x:auto;">
        <table class="admin-table">
            <thead>
                <tr>
                    <th>Car Model</th>
                    <th>Type</th>
                    <th>Price / Day</th>
                    <th>Fuel</th>
                    <th>Seats</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptCars" runat="server" OnItemCommand="rptCars_ItemCommand">
                    <ItemTemplate>
                        <tr>
                            <td>
                                <div class="admin-car-cell">
                                    <img src='<%# GetImageSrc(Eval("ImagePath")) %>'
                                         class="admin-car-thumb"
                                         alt='<%# Eval("Brand") %>'
                                         onerror="this.onerror=null;this.style.background='#F1F5F9';" />
                                    <span class="admin-car-name"><%# Eval("Brand") %> <%# Eval("Model") %></span>
                                </div>
                            </td>
                            <td><%# Eval("VehicleType") %></td>
                            <td class="admin-price">&#8377;<%# string.Format("{0:N0}", Eval("PricePerDay")) %></td>
                            <td><%# Eval("FuelType") %></td>
                            <td><%# Eval("Seats") %> Seats</td>
                            <td>
                                <span class='<%# Convert.ToBoolean(Eval("IsAvailable")) ? "badge-active" : "badge-service" %>'>
                                    <%# Convert.ToBoolean(Eval("IsAvailable")) ? "Active" : "In Service" %>
                                </span>
                            </td>
                            <td>
                                <a href='AddCar.aspx?edit=<%# Eval("VehicleID") %>' class="admin-action-btn edit" title="Edit">
                                    <i class="bi bi-pencil-fill"></i>
                                </a>
                                <asp:LinkButton runat="server"
                                    CssClass="admin-action-btn delete"
                                    CommandName="DeleteCar"
                                    CommandArgument='<%# Eval("VehicleID") %>'
                                    OnClientClick="return confirm('Delete this vehicle?');"
                                    title="Delete">
                                    <i class="bi bi-trash-fill"></i>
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
