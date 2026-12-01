<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="Booking.aspx.cs" Inherits="BookingPage"
         Title="IndianCar - Book Your Vehicle" %>

<asp:Content ID="HeadExtra" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <asp:ValidationSummary ID="vsPage" runat="server" CssClass="validation-summary-errors" HeaderText="Please fix:" DisplayMode="BulletList" ShowSummary="true" />

    <div class="booking-page-wrap">
        <div class="container py-4">

            <!-- Breadcrumb -->
            <nav aria-label="breadcrumb" class="mb-4">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="Default.aspx">Home</a></li>
                    <li class="breadcrumb-item active">Booking</li>
                </ol>
            </nav>

            <!-- Error -->
            <asp:Panel ID="pnlError" runat="server" Visible="false"
                CssClass="alert alert-danger mb-3">
                <asp:Literal ID="litError" runat="server" />
            </asp:Panel>

            <div class="row g-4 align-items-start">

                <!-- ============ LEFT: Booking Details ============ -->
                <div class="col-lg-7">
                    <div class="booking-card">
                        <h4 class="booking-card-title">Booking Details</h4>

                        <!-- Pickup Location -->
                        <div class="booking-field-group">
                            <label class="booking-field-label">PICKUP LOCATION</label>
                            <asp:DropDownList ID="ddlPickupLocation" runat="server"
                                CssClass="booking-select" />
                        </div>

                        <!-- Pickup Date + Drop-off Date -->
                        <div class="row g-3 mb-3">
                            <div class="col-6">
                                <label class="booking-field-label">PICKUP DATE</label>
                                <asp:TextBox ID="txtPickupDate" runat="server"
                                    CssClass="booking-input"
                                    TextMode="Date" />
                <asp:RegularExpressionValidator ID="rev_txtPickupDate" runat="server" ControlToValidate="txtPickupDate" ValidationExpression="^\d{4}-\d{2}-\d{2}$" ErrorMessage="Enter date as YYYY-MM-DD" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="rfv_txtPickupDate" runat="server" ControlToValidate="txtPickupDate" ErrorMessage="Pickup date is required" CssClass="field-validation-error" Display="Dynamic" />
                            </div>
                            <div class="col-6">
                                <label class="booking-field-label">DROP-OFF DATE</label>
                                <asp:TextBox ID="txtDropDate" runat="server"
                                    CssClass="booking-input"
                                    TextMode="Date" />
                <asp:CompareValidator ID="cmv_txtDropDate" runat="server" ControlToValidate="txtDropDate" ControlToCompare="txtPickupDate" Operator="GreaterThanEqual" Type="Date" ErrorMessage="Drop date must be after pickup date" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RegularExpressionValidator ID="rev_txtDropDate" runat="server" ControlToValidate="txtDropDate" ValidationExpression="^\d{4}-\d{2}-\d{2}$" ErrorMessage="Enter date as YYYY-MM-DD" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="rfv_txtDropDate" runat="server" ControlToValidate="txtDropDate" ErrorMessage="Drop date is required" CssClass="field-validation-error" Display="Dynamic" />
                            </div>
                        </div>

                        <!-- Drop-off Location -->
                        <div class="booking-field-group">
                            <label class="booking-field-label">DROP-OFF LOCATION</label>
                            <asp:DropDownList ID="ddlDropLocation" runat="server"
                                CssClass="booking-select" />
                        </div>

                        <!-- Pickup Time + Drop-off Time -->
                        <div class="row g-3 mb-2">
                            <div class="col-6">
                                <label class="booking-field-label">PICKUP TIME</label>
                                <asp:TextBox ID="txtPickupTime" runat="server"
                                    CssClass="booking-input"
                                    TextMode="Time"
                                    Text="10:00" />
                            </div>
                            <div class="col-6">
                                <label class="booking-field-label">DROP-OFF TIME</label>
                                <asp:TextBox ID="txtDropTime" runat="server"
                                    CssClass="booking-input"
                                    TextMode="Time"
                                    Text="10:00" />
                            </div>
                        </div>

                    </div>
                </div>

                <!-- ============ RIGHT: Trip Summary ============ -->
                <div class="col-lg-5">
                    <div class="trip-summary-card">
                        <h4 class="booking-card-title">Trip Summary</h4>

                        <!-- Vehicle thumbnail row -->
                        <div class="trip-vehicle-row">
                            <asp:Image ID="imgVehicle" runat="server"
                                CssClass="trip-vehicle-img"
                                AlternateText="Vehicle" />
                            <div class="trip-vehicle-info">
                                <div class="trip-vehicle-name">
                                    <asp:Literal ID="litVehicleName" runat="server" />
                                </div>
                                <div class="trip-vehicle-type">
                                    <asp:Literal ID="litVehicleType" runat="server" />
                                </div>
                            </div>
                        </div>

                        <hr class="trip-divider" />

                        <!-- Pricing rows -->
                        <div class="trip-price-row">
                            <span>Daily Rent</span>
                            <span>&#8377;<asp:Literal ID="litDailyRate" runat="server" /></span>
                        </div>
                        <div class="trip-price-row">
                            <span>Total Days</span>
                            <asp:Label ID="lblTotalDays" runat="server" />
                        </div>

                        <hr class="trip-divider" />

                        <div class="trip-price-row trip-total-row">
                            <span>Total Amount</span>
                            <span class="trip-total-amt">
                                &#8377;<asp:Literal ID="litTotalAmount" runat="server" />
                            </span>
                        </div>

                        <!-- Continue to Checkout -->
                        <asp:Button ID="btnContinue" runat="server"
                            CssClass="btn-checkout-continue"
                            Text="Continue to Checkout"
                            OnClick="btnContinue_Click" />
                    </div>
                </div>

            </div><!-- /.row -->
        </div><!-- /.container -->
    </div><!-- /.booking-page-wrap -->

</asp:Content>

<asp:Content ID="ScriptsExtra" ContentPlaceHolderID="ScriptsContent" runat="server">
<script>
    (function () {
        var today = new Date().toISOString().split('T')[0];
        var p = document.getElementById('<%= txtPickupDate.ClientID %>');
        var d = document.getElementById('<%= txtDropDate.ClientID %>');
        if (p) { p.min = today; if (!p.value) p.value = today; }
        if (d) { d.min = today; if (!d.value) d.value = today; }
        if (p && d) {
            p.addEventListener('change', function () {
                d.min = p.value;
                if (d.value && d.value < p.value) d.value = p.value;
                updateSummary();
            });
            d.addEventListener('change', updateSummary);
        }
        function updateSummary() {
            if (!p.value || !d.value) return;
            var pick = new Date(p.value), drop = new Date(d.value);
            var days = Math.max(1, Math.round((drop - pick) / (1000 * 60 * 60 * 24))); // milliseconds in one day
            var rateEl = document.getElementById('<%= litDailyRate.ClientID %>');
            var rate = rateEl ? parseInt(rateEl.innerText.replace(/,/g,'')) || 0 : 0;
            var daysEl = document.getElementById('<%= lblTotalDays.ClientID %>');
            var totalEl = document.getElementById('<%= litTotalAmount.ClientID %>');
            if (daysEl) daysEl.innerText = days + ' Days';
            if (totalEl) totalEl.innerText = (rate * days).toLocaleString('en-IN');
        }
    })();
</script>
</asp:Content>
