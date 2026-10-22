<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="MyBookings.aspx.cs" Inherits="MyBookingsPage"
         Title="IndianCar - My Bookings" %>

<asp:Content ID="HeadExtra" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="my-bookings-wrap">
        <div class="container py-5">

            <div class="mb-4">
                <h2 class="my-bookings-title">My Bookings</h2>
                <p class="my-bookings-subtitle">
                    Track your upcoming trips, view invoices, and manage active car rentals.
                </p>
            </div>

            <!-- Booking list via Repeater -->
            <asp:Repeater ID="rptBookings" runat="server">
                <ItemTemplate>
                    <div class="booking-list-item">

                        <!-- Vehicle image -->
                        <div class="booking-list-img-wrap">
                            <img src='<%# GetImageSrc(Eval("ImagePath")) %>'
                                 alt='<%# Eval("Brand") %> <%# Eval("Model") %>'
                                 class="booking-list-img"
                                 onerror="this.onerror=null;this.style.background='#1C2541';" />
                        </div>

                        <!-- Main info -->
                        <div class="booking-list-info">
                            <div class="booking-list-name">
                                <%# Eval("Brand") %> <%# Eval("Model") %>
                            </div>
                            <div class="booking-list-meta">
                                Booking ID: <strong>BK-<%# Eval("BookingID") %></strong>
                            </div>
                            <div class="booking-list-dates">
                                <i class="bi bi-calendar3 me-1"></i>
                                <%# FormatDate(Eval("PickupDate")) %> &ndash; <%# FormatDate(Eval("DropDate")) %>
                                &nbsp;&nbsp;
                                <i class="bi bi-geo-alt me-1"></i>
                                <%# Eval("City") %>, Gujarat
                            </div>
                        </div>

                        <!-- Status badge -->
                        <div class="booking-list-status">
                            <span class='<%# GetStatusClass(Eval("Status").ToString()) %>'>
                                <%# Eval("Status") %>
                            </span>
                        </div>

                        <!-- Price + action -->
                        <div class="booking-list-price-col">
                            <div class="booking-list-price-label">Total Price</div>
                            <div class="booking-list-price">
                                &#8377;<%# string.Format("{0:N0}", Eval("GrandTotal")) %>
                            </div>
                            <a href='CarDetails.aspx' class="btn-booking-view">
                                View Details
                            </a>
                        </div>

                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <!-- No bookings message -->
            <asp:Panel ID="pnlNone" runat="server" Visible="false">
                <div class="no-results text-center py-5">
                    <i class="bi bi-calendar-x" style="font-size:3.5rem;color:#CBD5E1;"></i>
                    <h5 class="mt-3 fw-bold" style="color:#0B1329;">No bookings yet</h5>
                    <p class="text-muted">You haven't made any bookings yet.</p>
                    <a href="Cars.aspx" class="btn-view-details" style="width:auto;padding:12px 28px;display:inline-flex;">
                        <i class="bi bi-car-front me-1"></i> Browse Cars
                    </a>
                </div>
            </asp:Panel>

        </div>
    </div>

</asp:Content>
