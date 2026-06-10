<%@ Page Title="Purchase Management" Language="C#" MasterPageFile="~/Masters/Main.Master" AutoEventWireup="true" CodeBehind="Purchase.aspx.cs" Inherits="WhiteServices.ERP.Web.Pages.Purchase" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Additional page specific CSS -->
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="mb-0 text-primary"><i class="fas fa-shopping-cart me-2"></i> Purchase Entry</h2>
        <button type="button" class="btn btn-secondary"><i class="fas fa-list me-1"></i> View Purchase List</button>
    </div>

    <div class="card shadow-sm border-0">
        <div class="card-header bg-white border-bottom pb-3">
            <h5 class="card-title mb-0">Purchase Information</h5>
        </div>
        <div class="card-body">
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                <ContentTemplate>
                    <div class="row g-3">
                        <!-- Vendor Selection -->
                        <div class="col-md-4">
                            <label class="form-label fw-bold">Vendor Name <span class="text-danger">*</span></label>
                            <asp:DropDownList ID="ddlVendor" runat="server" CssClass="form-select">
                                <asp:ListItem Text="-- Select Vendor --" Value=""></asp:ListItem>
                                <asp:ListItem Text="Vendor A" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Vendor B" Value="2"></asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvVendor" runat="server" ControlToValidate="ddlVendor" ErrorMessage="Vendor is required" CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        
                        <!-- Purchase Date -->
                        <div class="col-md-4">
                            <label class="form-label fw-bold">Purchase Date <span class="text-danger">*</span></label>
                            <asp:TextBox ID="txtPurchaseDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvDate" runat="server" ControlToValidate="txtPurchaseDate" ErrorMessage="Date is required" CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Invoice Number -->
                        <div class="col-md-4">
                            <label class="form-label fw-bold">Purchase Invoice Number <span class="text-danger">*</span></label>
                            <asp:TextBox ID="txtInvoiceNumber" runat="server" CssClass="form-control" placeholder="e.g. INV-2023-001"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvInvNum" runat="server" ControlToValidate="txtInvoiceNumber" ErrorMessage="Invoice Number is required" CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <hr class="my-4 text-muted" />

                        <!-- Product Section Header -->
                        <div class="col-12 mt-0">
                            <h5 class="mb-3 text-secondary">Add Product Details</h5>
                        </div>

                        <!-- Product Name -->
                        <div class="col-md-3">
                            <label class="form-label fw-bold">Product Name <span class="text-danger">*</span></label>
                            <asp:DropDownList ID="ddlProduct" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlProduct_SelectedIndexChanged">
                                <asp:ListItem Text="-- Select Product --" Value=""></asp:ListItem>
                                <asp:ListItem Text="Laptop Dell Inspiron" Value="1" data-unit="PCS" data-price="50000"></asp:ListItem>
                                <asp:ListItem Text="Logitech Mouse" Value="2" data-unit="PCS" data-price="800"></asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <!-- Quantity -->
                        <div class="col-md-2">
                            <label class="form-label fw-bold">Quantity <span class="text-danger">*</span></label>
                            <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                        </div>

                        <!-- Unit (Read-only) -->
                        <div class="col-md-2">
                            <label class="form-label fw-bold">Unit</label>
                            <asp:TextBox ID="txtUnit" runat="server" CssClass="form-control" ReadOnly="true" BackColor="#e9ecef"></asp:TextBox>
                        </div>

                        <!-- Unit Price -->
                        <div class="col-md-2">
                            <label class="form-label fw-bold">Unit Purchase Price</label>
                            <asp:TextBox ID="txtUnitPrice" runat="server" CssClass="form-control" ReadOnly="true" BackColor="#e9ecef"></asp:TextBox>
                        </div>

                        <!-- Total Price -->
                        <div class="col-md-2">
                            <label class="form-label fw-bold">Total Price</label>
                            <asp:TextBox ID="txtTotalPrice" runat="server" CssClass="form-control" ReadOnly="true" BackColor="#e9ecef"></asp:TextBox>
                        </div>

                        <!-- Add Button -->
                        <div class="col-md-1 d-flex align-items-end">
                            <asp:LinkButton ID="btnAddProduct" runat="server" CssClass="btn btn-primary w-100"><i class="fas fa-plus"></i></asp:LinkButton>
                        </div>

                        <!-- Temporary Grid for Added Products -->
                        <div class="col-12 mt-4">
                            <div class="table-responsive">
                                <table class="table table-bordered table-hover">
                                    <thead class="table-light">
                                        <tr>
                                            <th>#</th>
                                            <th>Product Name</th>
                                            <th>Qty</th>
                                            <th>Unit</th>
                                            <th>Unit Price</th>
                                            <th>Total Price</th>
                                            <th>Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <!-- GridView will render here -->
                                        <tr><td colspan="7" class="text-center text-muted py-4">No products added yet.</td></tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>

                        <hr class="my-4 text-muted" />

                        <!-- Payment & Remarks -->
                        <div class="col-md-4">
                            <label class="form-label fw-bold">Payment Type</label>
                            <asp:DropDownList ID="ddlPaymentType" runat="server" CssClass="form-select">
                                <asp:ListItem Text="Cash" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Bank Transfer" Value="2"></asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label fw-bold">Reference <span class="text-danger">*</span></label>
                            <asp:TextBox ID="txtReference" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>

                        <div class="col-md-12">
                            <label class="form-label fw-bold">Remarks</label>
                            <asp:TextBox ID="txtRemarks" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
                        </div>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>
        </div>
        <div class="card-footer bg-light text-end py-3">
            <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-light border me-2" CausesValidation="false" />
            <asp:Button ID="btnSave" runat="server" Text="Save Purchase" CssClass="btn btn-primary" />
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ScriptsContent" runat="server">
    <script>
        // Client-side calculations example using jQuery
        $(document).ready(function () {
            function calculateTotal() {
                var qty = parseFloat($('input[id$="txtQuantity"]').val()) || 0;
                var price = parseFloat($('input[id$="txtUnitPrice"]').val()) || 0;
                $('input[id$="txtTotalPrice"]').val((qty * price).toFixed(2));
            }

            $('input[id$="txtQuantity"]').on('keyup change', calculateTotal);
            
            // Handle dropdown change on client side temporarily
            $('select[id$="ddlProduct"]').on('change', function () {
                var selected = $(this).find('option:selected');
                $('input[id$="txtUnit"]').val(selected.data('unit') || '');
                $('input[id$="txtUnitPrice"]').val(selected.data('price') || '');
                calculateTotal();
            });
        });
    </script>
</asp:Content>
