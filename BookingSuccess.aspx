<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="BookingSuccess.aspx.cs" Inherits="BookingSuccessPage"
         Title="IndianCar - Booking Confirmed!" %>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- ===== BOOKING SUCCESS CARD (opens after Confirm Booking) ===== -->
    <div class="booking-page-wrap">
        <div class="container py-5">
            <div class="booking-success-card text-center">
                <div class="success-icon">
                    <i class="bi bi-check-circle-fill"></i>
                </div>
                <h2 class="success-title">Booking Confirmed!</h2>
                <p class="success-subtitle">
                    Thank you for booking with IndianCar. Your vehicle is reserved and
                    our team will contact you shortly with the pickup details.
                </p>
                <!-- NEW BOOKING ID (from ?BookingID= in URL) -->
                <div class="success-booking-id">
                    Booking ID: <strong>#<asp:Literal ID="litBookingID" runat="server" /></strong>
                </div>
                <!-- PAYMENT MODE NOTE -->
                <div class="success-payment-note">
                    <i class="bi bi-cash-coin me-2"></i>
                    Payment via Cash on Delivery (COD) / Pay on Arrival
                </div>
                <!-- EMAIL STATUS (sent / failed - set by Checkout session) -->
                <div class="success-payment-note">
                    <i class="bi bi-envelope-check me-2"></i>
                    <asp:Literal ID="litEmailStatus" runat="server" />
                </div>
                <!-- NAVIGATION BUTTONS -->
                <div class="d-flex justify-content-center gap-3 mt-4 flex-wrap">
                    <a href="Cars.aspx" class="btn-view-details" style="width:auto;padding:12px 28px;">
                        <i class="bi bi-car-front me-1"></i> Browse More Cars
                    </a>
                    <a href="Default.aspx" class="btn btn-outline-secondary rounded-pill px-4">
                        <i class="bi bi-house me-1"></i> Back to Home
                    </a>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
