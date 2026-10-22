<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="Checkout.aspx.cs" Inherits="CheckoutPage"
         Title="IndianCar - Checkout" %>

<asp:Content ID="HeadExtra" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="booking-page-wrap">
        <div class="container py-4">

            <!-- Breadcrumb -->
            <nav aria-label="breadcrumb" class="mb-4">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="Default.aspx">Home</a></li>
                    <li class="breadcrumb-item active">Checkout</li>
                </ol>
            </nav>

            <!-- Error -->
            <asp:Panel ID="pnlError" runat="server" Visible="false"
                CssClass="alert alert-danger mb-3">
                <asp:Literal ID="litError" runat="server" />
            </asp:Panel>

            <div class="row g-4 align-items-start">

                <!-- ============ LEFT: Customer Details + Payment ============ -->
                <div class="col-lg-7">

                    <!-- Customer Details card -->
                    <div class="booking-card mb-4">
                        <h4 class="booking-card-title">Customer Details</h4>
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="booking-field-label">FULL NAME</label>
                                <asp:TextBox ID="txtFullName" runat="server"
                                    CssClass="booking-input"
                                    placeholder="Enter your full name" />
                            </div>
                            <div class="col-md-6">
                                <label class="booking-field-label">EMAIL ADDRESS</label>
                                <asp:TextBox ID="txtEmail" runat="server"
                                    CssClass="booking-input"
                                    TextMode="Email"
                                    placeholder="Enter email address" />
                            </div>
                            <div class="col-md-6">
                                <label class="booking-field-label">PHONE NUMBER</label>
                                <asp:TextBox ID="txtPhone" runat="server"
                                    CssClass="booking-input"
                                    placeholder="+91 98234 56789" />
                            </div>
                            <div class="col-md-6">
                                <label class="booking-field-label">FULL ADDRESS</label>
                                <asp:TextBox ID="txtAddress" runat="server"
                                    CssClass="booking-input"
                                    placeholder="Street, City, State" />
                            </div>
                        </div>
                    </div>

                    <!-- Payment Method card -->
                    <div class="booking-card">
                        <h4 class="booking-card-title">Payment Method</h4>
                        <div class="payment-option selected">
                            <input type="radio" name="payMethod" id="radioCOD"
                                class="payment-radio" checked="checked" />
                            <div class="payment-option-info">
                                <div class="payment-option-title">
                                    Cash on Delivery (COD) / Pay on Arrival
                                </div>
                                <div class="payment-option-desc">
                                    Zero online payment hassle. Simply pay in cash or digital scan
                                    when we deliver the car keys to you!
                                </div>
                            </div>
                        </div>
                    </div>

                </div>

                <!-- ============ RIGHT: Booking Summary ============ -->
                <div class="col-lg-5">
                    <div class="trip-summary-card">
                        <h4 class="booking-card-title">Booking Summary</h4>

                        <!-- Vehicle row -->
                        <div class="trip-vehicle-row">
                            <asp:Image ID="imgVehicle" runat="server"
                                CssClass="trip-vehicle-img"
                                AlternateText="Vehicle" />
                            <div class="trip-vehicle-info">
                                <div class="trip-vehicle-name">
                                    <asp:Literal ID="litVehicleName" runat="server" />
                                </div>
                                <div class="trip-vehicle-type">
                                    <asp:Literal ID="litDateRange" runat="server" />
                                </div>
                            </div>
                        </div>

                        <hr class="trip-divider" />

                        <!-- Price breakdown -->
                        <div class="trip-price-row">
                            <span>Daily Base Rate</span>
                            <span>&#8377;<asp:Literal ID="litRateBreakdown" runat="server" /></span>
                        </div>
                        <div class="trip-price-row">
                            <span>Subtotal</span>
                            <span>&#8377;<asp:Literal ID="litSubtotal" runat="server" /></span>
                        </div>

                        <hr class="trip-divider" />

                        <div class="trip-price-row trip-total-row">
                            <span>Grand Total</span>
                            <span class="trip-total-amt">
                                &#8377;<asp:Literal ID="litGrandTotal" runat="server" />
                            </span>
                        </div>

                        <asp:Button ID="btnConfirm" runat="server"
                            CssClass="btn-checkout-continue"
                            Text="Confirm Booking (Pay via COD)"
                            OnClick="btnConfirm_Click" />

                    </div>
                </div>

            </div><!-- /.row -->
        </div><!-- /.container -->
    </div>

</asp:Content>
