<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
         CodeBehind="CarDetails.aspx.cs" Inherits="CarDetailsPage"
         Title="IndianCar - Vehicle Details" %>

<asp:Content ID="HeadExtra" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    
    <div class="container py-4">
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb" class="mb-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="Default.aspx">Home</a></li>
                <li class="breadcrumb-item"><a href="Cars.aspx">Cars</a></li>
                <li class="breadcrumb-item active"><asp:Literal ID="litBreadcrumbName" runat="server"></asp:Literal></li>
            </ol>
        </nav>

        <div class="row g-4">
            <!-- Left Column: Images -->
            <div class="col-lg-7">
                <div class="car-detail-main-img-wrap mb-3">
                    <asp:Image ID="imgMain" runat="server" CssClass="car-detail-main-img" AlternateText="Vehicle Image" />
                </div>
                <!-- Static Thumbnail Gallery for mockup matching -->
                <div class="row g-2 car-thumbnails">
                    <div class="col-3">
                        <asp:Image ID="imgThumb1" runat="server" CssClass="img-fluid rounded car-thumb active" AlternateText="Thumb 1" />
                    </div>
                    <div class="col-3">
                        <asp:Image ID="imgThumb2" runat="server" CssClass="img-fluid rounded car-thumb" AlternateText="Thumb 2" />
                    </div>
                    <div class="col-3">
                        <asp:Image ID="imgThumb3" runat="server" CssClass="img-fluid rounded car-thumb" AlternateText="Thumb 3" />
                    </div>
                    <div class="col-3">
                        <asp:Image ID="imgThumb4" runat="server" CssClass="img-fluid rounded car-thumb" AlternateText="Thumb 4" />
                    </div>
                </div>
            </div>

            <!-- Right Column: Details Card -->
            <div class="col-lg-5">
                <div class="car-detail-card p-4 rounded shadow-sm bg-white h-100">
                    <h1 class="car-detail-title fw-bold mb-1"><asp:Literal ID="litVehicleName" runat="server"></asp:Literal></h1>
                    <div class="car-detail-price mb-4">
                        <span class="text-primary fw-bold fs-3">&#8377;<asp:Literal ID="litPrice" runat="server"></asp:Literal></span>
                        <span class="text-muted fs-6"> / day</span>
                    </div>

                    <h5 class="fw-bold mb-3 fs-6">VEHICLE DESCRIPTION</h5>
                    <p class="text-muted mb-4 car-desc-text">
                        <asp:Literal ID="litDescription" runat="server"></asp:Literal>
                    </p>

                    <h5 class="fw-bold mb-3 fs-6">VEHICLE SPECIFICATIONS</h5>
                    <table class="table table-borderless table-sm car-spec-table mb-4">
                        <tbody>
                            <tr class="border-bottom">
                                <td class="text-muted py-2">Vehicle Type</td>
                                <td class="fw-bold py-2 text-end"><asp:Literal ID="litVehicleType" runat="server"></asp:Literal></td>
                            </tr>
                            <tr class="border-bottom">
                                <td class="text-muted py-2">Fuel Type</td>
                                <td class="fw-bold py-2 text-end"><asp:Literal ID="litFuelType" runat="server"></asp:Literal></td>
                            </tr>
                            <tr class="border-bottom">
                                <td class="text-muted py-2">Seat Capacity</td>
                                <td class="fw-bold py-2 text-end"><asp:Literal ID="litSeats" runat="server"></asp:Literal> Seats</td>
                            </tr>
                            <tr class="border-bottom">
                                <td class="text-muted py-2">Transmission</td>
                                <td class="fw-bold py-2 text-end"><asp:Literal ID="litTransmission" runat="server"></asp:Literal></td>
                            </tr>
                            <tr class="border-bottom">
                                <td class="text-muted py-2">Mileage</td>
                                <td class="fw-bold py-2 text-end">15 km/l</td>
                            </tr>
                            <tr class="border-bottom">
                                <td class="text-muted py-2">Air Conditioning</td>
                                <td class="fw-bold py-2 text-end">Yes (Dual AC)</td>
                            </tr>
                            <tr class="border-bottom">
                                <td class="text-muted py-2">GPS Navigation</td>
                                <td class="fw-bold py-2 text-end">Available</td>
                            </tr>
                            <tr>
                                <td class="text-muted py-2">Safety Airbags</td>
                                <td class="fw-bold py-2 text-end">Yes (Dual Airbags)</td>
                            </tr>
                        </tbody>
                    </table>

                    <asp:Button ID="btnBookNow" runat="server" CssClass="btn btn-primary w-100 py-3 fw-bold rounded-pill" Text="Book This Vehicle Now" OnClick="btnBookNow_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
