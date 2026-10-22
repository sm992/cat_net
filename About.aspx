<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="About.aspx.cs" Inherits="AboutPage"
         Title="IndianCar - About Us" %>

<asp:Content ID="HeadExtra" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <!-- ============ HERO BANNER ============ -->
    <div class="about-hero">
        <div class="container text-center py-5">
            <h1 class="about-hero-title">About IndianCar Rentals</h1>
            <p class="about-hero-subtitle">
                Since 2018, IndianCar has been at the forefront of the self-drive revolution in India. Our
                mission is to provide safe, sanitized, premium vehicles to guarantee ultimate freedom on your
                road trips.
            </p>
        </div>
    </div>

    <!-- ============ STATS STRIP ============ -->
    <div class="about-stats-strip">
        <div class="container">
            <div class="row g-4 text-center">
                <div class="col-6 col-md-3">
                    <div class="about-stat-num">1000+</div>
                    <div class="about-stat-label">Premium Cars</div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="about-stat-num">500+</div>
                    <div class="about-stat-label">Cities Covered</div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="about-stat-num">50+</div>
                    <div class="about-stat-label">Partner Hubs</div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="about-stat-num">24/7</div>
                    <div class="about-stat-label">Roadside Support</div>
                </div>
            </div>
        </div>
    </div>

    <!-- ============ OUR VALUES ============ -->
    <div class="about-values-section">
        <div class="container">
            <div class="row g-5 align-items-center">

                <!-- Left: Values text -->
                <div class="col-lg-6">
                    <h2 class="about-values-title">Our Company Values</h2>

                    <div class="about-value-item">
                        <div class="about-value-heading">Uncompromising Safety</div>
                        <p class="about-value-text">
                            Every car in our fleet undergoes extreme sanitization and thorough mechanical
                            diagnostic checks before every trip.
                        </p>
                    </div>

                    <div class="about-value-item">
                        <div class="about-value-heading">No Hidden Costs</div>
                        <p class="about-value-text">
                            What you see is what you pay. Transparent pricing with precise itemized billing
                            ensures total checkout trust.
                        </p>
                    </div>

                    <div class="about-value-item" style="border-bottom:none;">
                        <div class="about-value-heading">Customer Centricity</div>
                        <p class="about-value-text">
                            Enjoy completely flexible bookings, extensions on the go, and continuous 24/7
                            breakdown support.
                        </p>
                    </div>
                </div>

                <!-- Right: Image -->
                <div class="col-lg-6">
                    <img src="https://images.unsplash.com/photo-1541899481282-d53bffe3c35d?w=700&q=80&auto=format&fit=crop"
                         alt="IndianCar Showroom"
                         class="about-values-img"
                         onerror="this.onerror=null;this.style.background='#1C2541';" />
                </div>

            </div>
        </div>
    </div>

</asp:Content>
