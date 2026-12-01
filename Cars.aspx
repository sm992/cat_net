<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="Cars.aspx.cs" Inherits="CarsPage"
         Title="IndianCar - Browse Available Cars" %>
    
<asp:Content ID="HeadExtra" ContentPlaceHolderID="HeadContent" runat="server">
    <meta name="description" content="Browse and filter available cars, SUVs, hatchbacks, scooters and bikes for rent across India." />
    <style>
        .filter-check .form-check {
            display: flex;
            align-items: center;
            gap: 8px;
            padding-left: 0;
        }
        .filter-check .form-check input[type="checkbox"] {
            width: 16px;
            height: 16px;
            margin: 0;
            flex: 0 0 auto;
        }
        .filter-check .form-check label {
            margin: 0;
        }

    </style>
    </asp:Content>

    <asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <asp:ValidationSummary ID="vsPage" runat="server" CssClass="validation-summary-errors" HeaderText="Please fix:" DisplayMode="BulletList" ShowSummary="true" />
  
    <!-- ================================================
         PAGE HEADER BANNER
         ================================================ -->
    <div class="cars-page-header">
        <div class="container position-relative" style="z-index:2;">
            <nav aria-label="breadcrumb" class="mb-2">
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item"><a href="Default.aspx"><i class="bi bi-house me-1"></i>Home</a></li>
                    <li class="breadcrumb-item active">Cars Listing</li>
                </ol>
            </nav>
            <h1><i class="bi bi-car-front me-2"></i>Browse Available Cars</h1>
            <p>Find the perfect vehicle for your journey across India.</p>
        </div>
    </div>

    <!-- ================================================   
         MAIN CONTENT - Sidebar + Listing
         ================================================ -->
    <div class="cars-main">
        <div class="container">
            <div class="row g-4">

                <!-- ============================
                     LEFT: FILTER SIDEBAR
                     ============================ -->

                     <div class="col-xl-3 col-lg-3">
                    <div class="filter-sidebar">

                        <!-- Sidebar header -->
                        <div class="filter-sidebar-header">s
                            <h6><i class="bi bi-funnel-fill me-2"></i>Filters</h6>
                            <asp:LinkButton ID="lbtnClearAll" runat="server"
                                CssClass="btn-link-clear"
                                OnClick="lbtnClearAll_Click"
                                ToolTip="Reset all filters" CausesValidation="false">Clear All</asp:LinkButton>
                        </div>

                        <div class="filter-sidebar-body">

                            <!-- Vehicle Type -->
                            <div class="filter-group">
                                <div class="filter-group-label">
                                    <i class="bi bi-car-front-fill"></i> VEHICLE TYPE
                                </div>
                                <div class="filter-check">
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkSedan" runat="server" />
                                        <label class="form-check-label" for="<%= chkSedan.ClientID %>">
                                            <i class="bi bi-car-front me-1"></i> Sedan
                                        </label>
                                    </div>
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkSUV" runat="server" />
                                        <label class="form-check-label" for="<%= chkSUV.ClientID %>">
                                            <i class="bi bi-truck me-1"></i> SUV
                                        </label>
                                    </div>
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkHatchback" runat="server" />
                                        <label class="form-check-label" for="<%= chkHatchback.ClientID %>">
                                            <i class="bi bi-car-front me-1"></i> Hatchback
                                        </label>
                                    </div>
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkMUV" runat="server" />
                                        <label class="form-check-label" for="<%= chkMUV.ClientID %>">
                                            <i class="bi bi-people-fill me-1"></i> MUV / MPV
                                        </label>

                                    </div>
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkScooter" runat="server" />
                                        <label class="form-check-label" for="<%= chkScooter.ClientID %>">
                                            <i class="bi bi-bicycle me-1"></i> Scooter
                                        </label>
                                    </div>
                                    <div class="form-check"> 
                                        <asp:CheckBox ID="chkBike" runat="server" />
                                        <label class="form-check-label" for="<%= chkBike.ClientID %>">
                                            <i class="bi bi-bicycle me-1"></i> Bike
                                        </label>
                                    </div>
                                </div>
                            </div>

                            <!-- Fuel Type -->
                            <div class="filter-group">
                                <div class="filter-group-label">
                                    <i class="bi bi-fuel-pump-fill"></i> FUEL TYPE
                                </div>
                                <div class="filter-check">
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkPetrol" runat="server" />
                                        <label class="form-check-label" for="<%= chkPetrol.ClientID %>">
                                            <i class="bi bi-droplet-fill me-1 text-warning"></i> Petrol
                                        </label>
                                    </div>
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkDiesel" runat="server" />
                                        <label class="form-check-label" for="<%= chkDiesel.ClientID %>">
                                            <i class="bi bi-droplet-half me-1 text-secondary"></i> Diesel
                                        </label>
                                    </div>
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkElectric" runat="server" />
                                        <label class="form-check-label" for="<%= chkElectric.ClientID %>">
                                            <i class="bi bi-lightning-fill me-1 text-primary"></i> Electric
                                        </label>
                                    </div>
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkCNG" runat="server" />
                                        <label class="form-check-label" for="<%= chkCNG.ClientID %>">
                                            <i class="bi bi-cloud-fill me-1 text-success"></i> CNG
                                        </label>
                                    </div>
                                </div>
                            </div>

                            <!-- Price Per Day -->
                            <div class="filter-group">
                                <div class="filter-group-label">
                                    <i class="bi bi-currency-rupee"></i> PRICE PER DAY (&#8377;)
                                </div>
                                <div class="price-range-inputs">
                                    <asp:TextBox ID="txtMinPrice" runat="server"
                                        CssClass="form-control"
                                        placeholder="Min"
                                        TextMode="Number" />
                <asp:RegularExpressionValidator ID="rev_txtMinPrice" runat="server" ControlToValidate="txtMinPrice" ValidationExpression="^\d+(\.\d{1,2})?$" ErrorMessage="Numbers only" CssClass="field-validation-error" Display="Dynamic" />
                                    <asp:TextBox ID="txtMaxPrice" runat="server"
                                        CssClass="form-control"
                                        placeholder="Max"
                                        TextMode="Number" />
                <asp:RegularExpressionValidator ID="rev_txtMaxPrice" runat="server" ControlToValidate="txtMaxPrice" ValidationExpression="^\d+(\.\d{1,2})?$" ErrorMessage="Numbers only" CssClass="field-validation-error" Display="Dynamic" />
                                </div>
                                <div class="price-quick-wrap">
                                    <a href="javascript:void(0)" class="price-quick" onclick="setPrice(500,1500)">&#8377;500&#8211;1500</a>
                                    <a href="javascript:void(0)" class="price-quick" onclick="setPrice(1500,2500)">&#8377;1500&#8211;2500</a>
                                    <a href="javascript:void(0)" class="price-quick" onclick="setPrice(2500,9999)">&#8377;2500+</a>
                                </div>
                            </div>

                            <!-- Transmission -->
                            <div class="filter-group">
                                <div class="filter-group-label">
                                    <i class="bi bi-gear-fill"></i> TRANSMISSION
                                </div>
                                <div class="filter-check">
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkManual" runat="server" />
                                        <label class="form-check-label" for="<%= chkManual.ClientID %>">
                                            <i class="bi bi-gear me-1"></i> Manual
                                        </label>
                                    </div>
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkAutomatic" runat="server" />
                                        <label class="form-check-label" for="<%= chkAutomatic.ClientID %>">
                                            <i class="bi bi-arrow-repeat me-1"></i> Automatic
                                        </label>
                                    </div>
                                </div>
                            </div>

                            <!-- City -->
                            <div class="filter-group" style="border-bottom:none;">
                                <div class="filter-group-label">
                                    <i class="bi bi-geo-alt-fill"></i> CITY
                                </div>
                                <asp:DropDownList ID="ddlCity" runat="server" CssClass="filter-city-select">
                                    <asp:ListItem Value="" Text="-- All Cities --" />
                                </asp:DropDownList>
                            </div>

                        </div><!-- /.filter-sidebar-body -->

                        <!-- Apply / Clear buttons -->
                        <div class="filter-actions">
                            <asp:Button ID="btnApplyFilter" runat="server"
                                CssClass="btn-apply-filter"
                                OnClick="btnApplyFilter_Click"
                                Text="Apply Filters" />
                            <asp:Button ID="btnClearFilter" runat="server"
                                CssClass="btn-clear-filter"
                                OnClick="lbtnClearAll_Click"
                                Text="Clear All"  CausesValidation="false"/>
                        </div>

                    </div><!-- /.filter-sidebar -->
                </div><!-- /col sidebar -->

                <!-- ============================
                     RIGHT: VEHICLE LISTING
                     ============================ -->
                <div class="col-xl-9 col-lg-9">

                    <!-- Sort Bar -->
                    <div class="sort-bar">
                        <div class="result-count">
                            <i class="bi bi-grid-3x3-gap-fill me-2" style="color:#1565C0;"></i>
                            <asp:Label ID="lblResultCount" runat="server" />
                        </div>

                        <!-- Active filter pills -->
                        <asp:Panel ID="pnlActivePills" runat="server" CssClass="active-filters" Visible="false">
                            <asp:Literal ID="litActivePills" runat="server" />
                        </asp:Panel>

                        <div class="sort-select-wrap">
                            <label for="<%= ddlSortBy.ClientID %>">
                                <i class="bi bi-sort-down-alt me-1"></i>Sort By:
                            </label>
                            <asp:DropDownList ID="ddlSortBy" runat="server" CssClass="sort-select"
                                AutoPostBack="true" OnSelectedIndexChanged="ddlSortBy_Changed">
                                <asp:ListItem Value="recommended" Text="Recommended" />
                                <asp:ListItem Value="price_asc"   Text="Price: Low to High" />
                                <asp:ListItem Value="price_desc"  Text="Price: High to Low" />
                                <asp:ListItem Value="name_asc"    Text="Name: A to Z" />
                            </asp:DropDownList>
                        </div>
                    </div><!-- /.sort-bar -->

                    <!-- ============================
                         VEHICLE GRID — asp:Repeater
                         ============================ -->
                    <div class="row g-4">
                        <asp:Repeater ID="rptVehicles" runat="server">
                            <ItemTemplate>
                                <div class="col-xl-4 col-lg-6 col-md-6">
                                    <div class="vehicle-card">

                                        <div class="vehicle-card-img-wrap">
                                            <img src='<%# GetImageSrc(Eval("ImagePath")) %>'
                                                 alt='<%# Eval("Brand") %> <%# Eval("Model") %>'
                                                 loading="lazy"
                                                 style="display:block;width:100%;height:100%;object-fit:cover;"
                                                 onerror="this.onerror=null;this.src='data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' width=\'600\' height=\'300\' viewBox=\'0 0 600 300\'%3E%3Crect width=\'600\' height=\'300\' fill=\'%231C2541\'/%3E%3Ctext x=\'300\' y=\'130\' font-family=\'sans-serif\' font-size=\'48\' fill=\'%23334155\' text-anchor=\'middle\'%3E%F0%9F%9A%97%3C/text%3E%3Ctext x=\'300\' y=\'175\' font-family=\'sans-serif\' font-size=\'16\' fill=\'%2364748B\' text-anchor=\'middle\'%3ENo Image Available%3C/text%3E%3C/svg%3E';" />
                                            <span class="vehicle-badge"><%# Eval("VehicleType") %></span>
                                            <span class="vehicle-price-badge">
                                                &#8377;<%# string.Format("{0:N0}", Eval("PricePerDay")) %>/day
                                            </span>
                                        </div>

                                        <!-- Card Body -->
                                        <div class="vehicle-card-body">

                                            <div class="vehicle-name">
                                                <%# Eval("Brand") %> <%# Eval("Model") %>
                                            </div>

                                            <div class="vehicle-price-line">
                                                Starting at
                                                <strong>&#8377;<%# string.Format("{0:N0}", Eval("PricePerDay")) %>/day</strong>
                                            </div>

                                            <div class="vehicle-desc-text">
                                                <%# TruncateDescription(Eval("Description")) %>
                                            </div>

                                            <!-- Spec Badges — Bootstrap Icons only, no emoji -->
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
                                                <span class="spec-badge">
                                                    <i class="bi bi-geo-alt-fill spec-icon"></i>
                                                    <%# Eval("City") %>
                                                </span>
                                            </div>

                                            <!-- View Details -->
                                            <a href='CarDetails.aspx?VehicleID=<%# Eval("VehicleID") %>'
                                               class="btn-view-details">
                                                <i class="bi bi-eye me-1"></i>View Details
                                            </a>

                                        </div><!-- /.vehicle-card-body -->
                                    </div><!-- /.vehicle-card -->
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div><!-- /.row -->

                    <!-- No Results Panel -->
                    <asp:Panel ID="pnlNoResults" runat="server" Visible="false">
                        <div class="no-results">
                            <div class="no-results-icon">
                                <i class="bi bi-car-front" style="font-size:4rem;color:#CBD5E1;"></i>
                            </div>
                            <h4 style="color:#0B1329;font-family:'Poppins',sans-serif;font-weight:700;margin-top:12px;">
                                No vehicles found
                            </h4>
                            <p style="color:#64748B;margin-top:8px;">
                                No available vehicles match your current filters.<br />
                                Try adjusting or clearing the filters.
                            </p>
                            <asp:Button ID="btnNoResultsClear" runat="server"
                                CssClass="btn-view-details"
                                style="width:auto;padding:11px 32px;border:none;cursor:pointer;margin-top:20px;display:inline-flex;"
                                Text="Clear Filters"
                                OnClick="lbtnClearAll_Click"  CausesValidation="false"/>
                        </div>
                    </asp:Panel>

                </div><!-- /col listing -->

            </div><!-- /.row g-4 -->
        </div><!-- /.container -->
    </div><!-- /.cars-main -->

</asp:Content>

<asp:Content ID="ScriptsExtra" ContentPlaceHolderID="ScriptsContent" runat="server">
<script>
    // Quick price range setter
    function setPrice(min, max) {
        var minBox = document.getElementById('<%= txtMinPrice.ClientID %>');
        var maxBox = document.getElementById('<%= txtMaxPrice.ClientID %>');
        if (minBox) minBox.value = min;
        if (maxBox) maxBox.value = max;
    }
</script>
</asp:Content>
