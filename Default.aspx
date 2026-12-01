<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="Default.aspx.cs" Inherits="DefaultPage"
         Title="IndianCar - Rent the Perfect Car for Every Journey" %>

<asp:Content ID="HeadExtra" ContentPlaceHolderID="HeadContent" runat="server">
    <meta name="keywords" content="car rental India, self-drive cars, rent car Mumbai Delhi Bangalore" />
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <asp:ValidationSummary ID="vsPage" runat="server" CssClass="validation-summary-errors" HeaderText="Please fix:" DisplayMode="BulletList" ShowSummary="true" />

    <!-- ================================================
         HERO SECTION
         ================================================ -->
    <section class="hero-section">
        <div class="hero-bg"></div>
        <div class="hero-overlay"></div>

        <div class="hero-content container">

            <!-- Badge -->
            <div class="hero-badge animate-fade-up">
                <i class="bi bi-star-fill"></i>
                India's Most Trusted Car Rental
            </div>

            <!-- Heading -->
            <h1 class="hero-title animate-fade-up delay-1">
                Rent the Perfect Car for<br />
                <span>Every Journey</span>
            </h1>

            <!-- Subtitle -->
            <p class="hero-subtitle animate-fade-up delay-2">
                Unbeatable rates, flexible booking durations, and fully sanitized vehicles
                across all major Indian cities.
            </p>

            <!-- Search Panel -->
            <div class="search-panel animate-fade-up delay-3">

                <asp:Label ID="lblError" runat="server"
                    CssClass="search-error"
                    EnableViewState="false"
                    Visible="false" />

                <div class="row g-3 align-items-end">

                    <!-- City Dropdown -->
                    <div class="col-lg-4 col-md-6">
                        <label class="search-label" for="<%= ddlCity.ClientID %>">
                            <i class="bi bi-geo-alt me-1"></i> City
                        </label>
                        <asp:DropDownList ID="ddlCity" runat="server" CssClass="form-select" OnSelectedIndexChanged="ddlCity_SelectedIndexChanged">
                            <asp:ListItem Text="Mumbai, IN"    Value="Mumbai" />
                            <asp:ListItem Text="Delhi, IN"     Value="Delhi" />
                            <asp:ListItem Text="Bangalore, IN" Value="Bangalore" />
                            <asp:ListItem Text="Hyderabad, IN" Value="Hyderabad" />
                            <asp:ListItem Text="Pune, IN"      Value="Pune" />
                            <asp:ListItem Text="Ahmedabad, IN" Value="Ahmedabad" />
                            <asp:ListItem Text="Jaipur, IN"    Value="Jaipur" />
                            <asp:ListItem Text="Surat, IN"     Value="Surat" />
                            <asp:ListItem Text="Vadodara, IN"  Value="Vadodara" />
                            <asp:ListItem Text="Rajkot, IN"    Value="Rajkot" />
                        </asp:DropDownList>
                    </div>

                    <!-- Pickup Date -->
                    <div class="col-lg-3 col-md-6">
                        <label class="search-label" for="<%= txtPickupDate.ClientID %>">
                            <i class="bi bi-calendar3 me-1"></i> Pickup Date
                        </label>
                        <asp:TextBox ID="txtPickupDate" runat="server"
                            TextMode="Date"
                            CssClass="form-control" />
                <asp:RegularExpressionValidator ID="rev_txtPickupDate" runat="server" ControlToValidate="txtPickupDate" ValidationExpression="^\d{4}-\d{2}-\d{2}$" ErrorMessage="Enter date as YYYY-MM-DD" CssClass="field-validation-error" Display="Dynamic" />
                    </div>

                    <!-- Return Date -->
                    <div class="col-lg-3 col-md-6">
                        <label class="search-label" for="<%= txtReturnDate.ClientID %>">
                            <i class="bi bi-calendar3-range me-1"></i> Return Date
                        </label>
                        <asp:TextBox ID="txtReturnDate" runat="server"
                            TextMode="Date"
                            CssClass="form-control" />
                <asp:RegularExpressionValidator ID="rev_txtReturnDate" runat="server" ControlToValidate="txtReturnDate" ValidationExpression="^\d{4}-\d{2}-\d{2}$" ErrorMessage="Enter date as YYYY-MM-DD" CssClass="field-validation-error" Display="Dynamic" />
                    </div>

                    <!-- Search Button -->
                    <div class="col-lg-2 col-md-6">
                        <asp:Button ID="btnSearch" runat="server"
                            Text="Search"
                            CssClass="btn-search"
                            OnClick="btnSearch_Click"
                            UseSubmitBehavior="true" />
                    </div>

                </div><!-- /.row -->
            </div><!-- /.search-panel -->

        </div><!-- /.hero-content -->
    </section>

    <!-- ================================================
         POPULAR FLEET SECTION
         ================================================ -->
    <section class="fleet-section">
        <div class="container">

            <!-- Section Header -->
            <div class="d-flex justify-content-between align-items-start flex-wrap gap-3 mb-5">
                <div>
                    <p class="section-eyebrow">
                        <i class="bi bi-stars me-1"></i>Top Picks
                    </p>
                    <h2 class="section-title">Explore Popular Fleet</h2>
                    <p class="section-subtitle">
                        Handpicked customer favorites for urban city drives and rough mountain terrains.
                    </p>
                </div>
                <div class="mt-2">
                    <a href="Cars.aspx" class="view-all-link">
                        View All Vehicles <i class="bi bi-arrow-right"></i>
                    </a>
                </div>
            </div>

            <!-- Vehicle Cards via Repeater — data from SQL Server -->
            <div class="row g-4">
                <asp:Repeater ID="rptVehicles" runat="server">
                    <ItemTemplate>
                        <div class="col-xl-3 col-lg-4 col-md-6 animate-fade-up">
                            <div class="vehicle-card">

                                <!-- Image -->
                                <div class="vehicle-card-img-wrap">
                                    <img src='<%# GetImageSrc(Eval("ImagePath")) %>'
                                         alt='<%# Eval("Brand") %> <%# Eval("Model") %>'
                                         loading="lazy"
                                         style="display:block;width:100%;height:100%;object-fit:cover;"
                                         onerror="this.onerror=null;this.src='data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' width=\'600\' height=\'300\' viewBox=\'0 0 600 300\'%3E%3Crect width=\'600\' height=\'300\' fill=\'%231C2541\'/%3E%3Ctext x=\'300\' y=\'140\' font-family=\'sans-serif\' font-size=\'18\' fill=\'%2364748B\' text-anchor=\'middle\'%3ENo Image%3C/text%3E%3C/svg%3E';" />
                                    <span class="vehicle-badge"><%# Eval("VehicleType") %></span>
                                    <span class="vehicle-price-badge">
                                        &#8377;<%# string.Format("{0:N0}", Eval("PricePerDay")) %>/day
                                    </span>
                                </div>

                                <!-- Body -->
                                <div class="vehicle-card-body">
                                    <div class="vehicle-name">
                                        <%# Eval("Brand") %> <%# Eval("Model") %>
                                    </div>
                                    <div class="vehicle-price-line">
                                        Starting at
                                        <strong>&#8377;<%# string.Format("{0:N0}", Eval("PricePerDay")) %>/day</strong>
                                    </div>

                                    <!-- Spec Badges — Bootstrap Icons only -->
                                    <div class="vehicle-specs">
                                        <span class="spec-badge">
                                            <i class="bi bi-droplet-fill spec-icon"></i>
                                            <%# Eval("FuelType") %>
                                        </span>
                                        <span class="spec-badge">
                                            <i class="bi bi-people-fill spec-icon"></i>
                                            <%# Eval("Seats") %> Seats
                                        </span>
                                        <span class="spec-badge">
                                            <i class="bi bi-gear-fill spec-icon"></i>
                                            <%# Eval("Transmission") %>
                                        </span>
                                    </div>

                                    <!-- View Details -->
                                    <a href='CarDetails.aspx?VehicleID=<%# Eval("VehicleID") %>'
                                       class="btn-view-details">
                                        <i class="bi bi-eye me-1"></i>View Details
                                    </a>
                                </div>

                            </div><!-- /.vehicle-card -->
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div><!-- /.row -->

        </div><!-- /.container -->
    </section>

    <!-- ================================================
         FEATURE STRIP
         ================================================ -->
    <section class="feature-strip">
        <div class="container">
            <div class="d-flex flex-column flex-md-row align-items-center justify-content-around gap-4">

                <!-- Feature 1 -->
                <div class="feature-item flex-fill">
                    <div class="feature-icon-wrap">
                        <i class="bi bi-shield-lock-fill"></i>
                    </div>
                    <div class="feature-title">100% Secure Checkout</div>
                    <p class="feature-text">Your booking details are protected with bank-grade security.</p>
                </div>

                <div class="feature-divider d-none d-md-block"></div>

                <!-- Feature 2 -->
                <div class="feature-item flex-fill">
                    <div class="feature-icon-wrap">
                        <i class="bi bi-calendar-check-fill"></i>
                    </div>
                    <div class="feature-title">Flexible Extensions</div>
                    <p class="feature-text">Extend your booking on-the-go seamlessly, anytime.</p>
                </div>

                <div class="feature-divider d-none d-md-block"></div>

                <!-- Feature 3 -->
                <div class="feature-item flex-fill">
                    <div class="feature-icon-wrap">
                        <i class="bi bi-telephone-fill"></i>
                    </div>
                    <div class="feature-title">24/7 Roadside Support</div>
                    <p class="feature-text">In-city breakdown assistance available around the clock.</p>
                </div>

            </div>
        </div>
    </section>

</asp:Content>

<asp:Content ID="ScriptsExtra" ContentPlaceHolderID="ScriptsContent" runat="server">
    <script>
        // Set min date for date pickers
        (function () {
            var today  = new Date().toISOString().split('T')[0];
            var pickup = document.getElementById('<%= txtPickupDate.ClientID %>');
            var ret    = document.getElementById('<%= txtReturnDate.ClientID %>');
            if (pickup) { pickup.min = today; if (!pickup.value) pickup.value = today; }
            if (ret)    { ret.min = today; }
            if (pickup && ret) {
                pickup.addEventListener('change', function () {
                    if (ret.value && ret.value < pickup.value) ret.value = pickup.value;
                    ret.min = pickup.value;
                });
            }
        })();

        // Add search icon to button
        (function () {
            var btn = document.querySelector('.btn-search');
            if (btn) btn.innerHTML = '<i class="bi bi-search me-2"></i>' + (btn.value || 'Search');
        })();
    </script>
</asp:Content>
