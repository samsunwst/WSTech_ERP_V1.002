// =========================================================
// WST ERP - Common JavaScript Functions
// =========================================================

// Document Ready
$(document).ready(function () {
    // Initialize tooltips
    var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
    tooltipTriggerList.map(function (tooltipTriggerEl) {
        return new bootstrap.Tooltip(tooltipTriggerEl);
    });

    // Initialize popovers
    var popoverTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="popover"]'));
    popoverTriggerList.map(function (popoverTriggerEl) {
        return new bootstrap.Popover(popoverTriggerEl);
    });

    // Auto-hide alerts after 5 seconds
    $('.alert').not('.alert-permanent').each(function () {
        var alert = $(this);
        setTimeout(function () {
            alert.fadeOut('slow', function () {
                alert.remove();
            });
        }, 5000);
    });

    // Confirm delete actions
    $('.btn-delete').on('click', function (e) {
        if (!confirm('Are you sure you want to delete this item?')) {
            e.preventDefault();
            return false;
        }
    });

    // Numeric input validation
    $('.numeric-input').on('keypress', function (e) {
        var charCode = e.which ? e.which : e.keyCode;
        if ((charCode > 31 && (charCode < 48 || charCode > 57)) && charCode !== 46) {
            e.preventDefault();
            return false;
        }
        return true;
    });

    // Decimal input validation
    $('.decimal-input').on('keypress', function (e) {
        var charCode = e.which ? e.which : e.keyCode;
        if ((charCode > 31 && (charCode < 48 || charCode > 57)) && charCode !== 46) {
            e.preventDefault();
            return false;
        }
        return true;
    });

    // Format currency display
    window.formatCurrency = function (amount) {
        return '৳ ' + parseFloat(amount).toFixed(2).replace(/\d(?=(\d{3})+\.)/g, '$&,');
    };

    // Format number with commas
    window.formatNumber = function (num) {
        return num.toString().replace(/(\d)(?=(\d{3})+(?!\d))/g, '$1,');
    };

    // Parse currency string to number
    window.parseCurrency = function (currencyStr) {
        return parseFloat(currencyStr.replace(/[^0-9.-]+/g, ''));
    };

    // Show loading spinner
    window.showLoading = function () {
        $('#loadingOverlay').fadeIn();
    };

    // Hide loading spinner
    window.hideLoading = function () {
        $('#loadingOverlay').fadeOut();
    };

    // Show success message
    window.showSuccess = function (message) {
        showMessage(message, 'success');
    };

    // Show error message
    window.showError = function (message) {
        showMessage(message, 'danger');
    };

    // Show warning message
    window.showWarning = function (message) {
        showMessage(message, 'warning');
    };

    // Generic message display
    function showMessage(message, type) {
        var alertClass = 'alert-' + type;
        var html = '<div class="alert ' + alertClass + ' alert-dismissible fade show" role="alert">' +
            message +
            '<button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>' +
            '</div>';

        $('#messageContainer').html(html);

        // Auto-hide after 5 seconds
        setTimeout(function () {
            $('.alert').fadeOut('slow', function () {
                $(this).remove();
            });
        }, 5000);
    }

    // Table row highlight on hover
    $('.table-hover tbody tr').on('click', function () {
        $('.table-hover tbody tr').removeClass('table-active');
        $(this).addClass('table-active');
    });

    // Date picker initialization (if using any datepicker library)
    // $('.datepicker').datepicker({
    //     format: 'yyyy-mm-dd',
    //     autoclose: true,
    //     todayHighlight: true
    // });

    // Print functionality
    $('.btn-print').on('click', function () {
        window.print();
    });

    // Export to Excel (basic table export)
    $('.btn-export-excel').on('click', function () {
        var tableId = $(this).data('table-id');
        exportTableToExcel(tableId);
    });

    function exportTableToExcel(tableId) {
        var downloadLink;
        var dataType = 'application/vnd.ms-excel';
        var tableSelect = document.getElementById(tableId);
        var tableHTML = tableSelect.outerHTML.replace(/ /g, '%20');

        // Specify file name
        var filename = 'erp_export_' + new Date().getTime() + '.xls';

        // Create download link element
        downloadLink = document.createElement("a");
        document.body.appendChild(downloadLink);

        if (navigator.msSaveOrOpenBlob) {
            var blob = new Blob(['\ufeff', tableHTML], {
                type: dataType
            });
            navigator.msSaveOrOpenBlob(blob, filename);
        } else {
            downloadLink.href = 'data:' + dataType + ', ' + tableHTML;
            downloadLink.download = filename;
            downloadLink.click();
        }
    }

    // Clear form inputs
    $('.btn-clear-form').on('click', function () {
        var formId = $(this).data('form-id');
        $('#' + formId)[0].reset();
    });

    // Search filter for tables
    $('.table-search').on('keyup', function () {
        var value = $(this).val().toLowerCase();
        var tableId = $(this).data('table-id');
        $('#' + tableId + ' tbody tr').filter(function () {
            $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);
        });
    });
});

// Loading overlay HTML (should be added to master page)
var loadingOverlayHtml = '<div id="loadingOverlay" style="display:none;position:fixed;top:0;left:0;width:100%;height:100%;background:rgba(255,255,255,0.8);z-index:9999;align-items:center;justify-content:center;">' +
    '<div class="spinner-border text-primary" role="status" style="width:3rem;height:3rem;">' +
    '<span class="visually-hidden">Loading...</span>' +
    '</div>' +
    '</div>';

// Add loading overlay to body
$(document).ready(function () {
    $('body').append(loadingOverlayHtml);
});

// Message container (should be added to pages)
var messageContainerHtml = '<div id="messageContainer" class="mb-3"></div>';

// Add message container helper
window.addMessageContainer = function (containerId) {
    $('#' + containerId).prepend(messageContainerHtml);
};
