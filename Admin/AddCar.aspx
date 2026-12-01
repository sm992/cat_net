<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
         CodeBehind="AddCar.aspx.cs" Inherits="AdminAddCar"
         Title="IndianCar Admin - Add Vehicle" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="PageTitleContent" runat="server">
    <asp:Literal ID="litPageHeading" runat="server">
        <h1 class="admin-page-title">Add New Vehicle</h1>
    </asp:Literal>
    <p class="admin-page-subtitle">Indian Car Rental System Admin Panel</p>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="AdminContent" runat="server">
        <asp:ValidationSummary ID="vsPage" runat="server" CssClass="validation-summary-errors" HeaderText="Please fix:" DisplayMode="BulletList" ShowSummary="true" />

    <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="alert alert-danger mb-3">
        <asp:Literal ID="litError" runat="server" />
    </asp:Panel>
    <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="alert alert-success mb-3">
        <asp:Literal ID="litSuccess" runat="server" />
    </asp:Panel>

    <div class="admin-form-card">
        <div class="d-flex justify-content-between align-items-center">
            <h5 class="admin-form-card-title">Vehicle Specification Details</h5>
            <span class="admin-form-mandatory">* All fields are mandatory</span>
        </div>
        <hr class="admin-form-divider" />

        <div class="row g-4">
            <!-- Row 1 -->
            <div class="col-md-6">
                <label class="admin-form-label">Vehicle Name (Brand)</label>
                <asp:TextBox ID="txtBrand" runat="server" CssClass="admin-form-input"
                    placeholder="e.g. Mahindra" />
                <asp:RequiredFieldValidator ID="rfv_txtBrand" runat="server" ControlToValidate="txtBrand" ErrorMessage="Brand is required" CssClass="field-validation-error" Display="Dynamic" />
            </div>
            <div class="col-md-6">
                <label class="admin-form-label">Model</label>
                <asp:TextBox ID="txtModel" runat="server" CssClass="admin-form-input"
                    placeholder="e.g. Thar SUV" />
                <asp:RequiredFieldValidator ID="rfv_txtModel" runat="server" ControlToValidate="txtModel" ErrorMessage="Model is required" CssClass="field-validation-error" Display="Dynamic" />
            </div>

            <!-- Row 2 -->
            <div class="col-md-6">
                <label class="admin-form-label">Vehicle Type</label>
                <asp:DropDownList ID="ddlVehicleType" runat="server" CssClass="admin-form-input">
                    <asp:ListItem Value="">-- Select Type --</asp:ListItem>
                    <asp:ListItem>Hatchback</asp:ListItem>
                    <asp:ListItem>Sedan</asp:ListItem>
                    <asp:ListItem>SUV</asp:ListItem>
                    <asp:ListItem>MUV</asp:ListItem>
                    <asp:ListItem>Scooter</asp:ListItem>
                    <asp:ListItem>Bike</asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="col-md-6">
                <label class="admin-form-label">Fuel Type</label>
                <asp:DropDownList ID="ddlFuelType" runat="server" CssClass="admin-form-input">
                    <asp:ListItem Value="">-- Select Fuel --</asp:ListItem>
                    <asp:ListItem>Petrol</asp:ListItem>
                    <asp:ListItem>Diesel</asp:ListItem>
                    <asp:ListItem>Electric</asp:ListItem>
                    <asp:ListItem>CNG</asp:ListItem>
                </asp:DropDownList>
            </div>

            <!-- Row 3 -->
            <div class="col-md-6">
                <label class="admin-form-label">Price Per Day (INR)</label>
                <div class="admin-form-input-prefix-wrap">
                    <span class="admin-form-prefix"><i class="bi bi-currency-rupee"></i></span>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="admin-form-input"
                        TextMode="Number" placeholder="e.g. 1500" />
                <asp:RegularExpressionValidator ID="rev_txtPrice" runat="server" ControlToValidate="txtPrice" ValidationExpression="^\d+(\.\d{1,2})?$" ErrorMessage="Enter a valid price" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="rfv_txtPrice" runat="server" ControlToValidate="txtPrice" ErrorMessage="Price per day is required" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="rfv_ddlFuelType" runat="server" ControlToValidate="ddlFuelType" ErrorMessage="Select a fuel type" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="rfv_ddlVehicleType" runat="server" ControlToValidate="ddlVehicleType" ErrorMessage="Select a vehicle type" CssClass="field-validation-error" Display="Dynamic" />
                </div>
            </div>
            <div class="col-md-6">
                <label class="admin-form-label">Seating Capacity</label>
                <asp:TextBox ID="txtSeats" runat="server" CssClass="admin-form-input"
                    TextMode="Number" placeholder="e.g. 5" />
                <asp:RegularExpressionValidator ID="rev_txtSeats" runat="server" ControlToValidate="txtSeats" ValidationExpression="^\d+$" ErrorMessage="Seats must be a number" CssClass="field-validation-error" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="rfv_txtSeats" runat="server" ControlToValidate="txtSeats" ErrorMessage="Seats are required" CssClass="field-validation-error" Display="Dynamic" />
            </div>

            <!-- Row 4 -->
            <div class="col-md-6">
                <label class="admin-form-label">Transmission</label>
                <asp:DropDownList ID="ddlTransmission" runat="server" CssClass="admin-form-input">
                    <asp:ListItem Value="">-- Select --</asp:ListItem>
                    <asp:ListItem>Manual</asp:ListItem>
                    <asp:ListItem>Automatic</asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="col-md-6">
                <label class="admin-form-label">City</label>
                <asp:TextBox ID="txtCity" runat="server" CssClass="admin-form-input"
                    placeholder="e.g. Mumbai" />
                <asp:RequiredFieldValidator ID="rfv_txtCity" runat="server" ControlToValidate="txtCity" ErrorMessage="City is required" CssClass="field-validation-error" Display="Dynamic" />
            </div>

            <!-- Description -->
            <div class="col-12">
                <label class="admin-form-label">Description &amp; Terms</label>
                <asp:TextBox ID="txtDescription" runat="server"
                    CssClass="admin-form-input"
                    TextMode="MultiLine" Rows="4"
                    placeholder="Provide vehicle conditions, pick-up terms, special specifications etc..." />
            </div>

            <!-- Image URL -->
            <div class="col-12">
                <label class="admin-form-label">Vehicle Image URL</label>
                <asp:TextBox ID="txtImageUrl" runat="server" CssClass="admin-form-input"
                    placeholder="https://images.unsplash.com/photo-..." />
            </div>

            <!-- Upload area (decorative, image saved via URL above) -->
            <div class="col-12">
                <label class="admin-form-label">Or Upload Vehicle Image</label>
                <div class="admin-upload-area" onclick="document.getElementById('fileUpload').click()">
                    <div class="admin-upload-icon"><i class="bi bi-cloud-arrow-up"></i></div>
                    <div class="admin-upload-text">Click to upload or drag &amp; drop</div>
                    <div class="admin-upload-hint">Supported formats: JPG, PNG, WEBP (Max 5MB)</div>
                    <asp:FileUpload ID="fuVehicle" runat="server" CssClass="admin-upload-input" />
                </div>
                <asp:Label ID="lblFileName" runat="server" CssClass="mt-1 d-block text-muted" style="font-size:.78rem;"></asp:Label>
            </div>
        </div>

        <!-- Action Buttons -->
        <div class="admin-form-actions">
            <a href="ManageCars.aspx" class="btn-admin-cancel">Cancel</a>
            <asp:Button ID="btnSave" runat="server" CssClass="btn-admin-save"
                Text="Save Vehicle" OnClick="btnSave_Click" />
        </div>
    </div>

</asp:Content>

<asp:Content ID="ScriptsExtra" ContentPlaceHolderID="ScriptsContent" runat="server">
<script>
document.getElementById('<%= fuVehicle.ClientID %>').addEventListener('change', function() {
    var label = document.getElementById('<%= lblFileName.ClientID %>');
    if (this.files.length > 0) label.textContent = 'Selected: ' + this.files[0].name;
});
</script>
</asp:Content>
