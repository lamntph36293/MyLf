// ĐẶT SCRIPT NÀY SAU TẤT CẢ CÁC SCRIPT KHÁC
// Hoặc tạo file riêng: pagination-modal.js

// Namespace để tránh conflict với script khác
window.PaginationModal = (function() {
    'use strict';

    // Private variables - chỉ trong scope này
    let currentPage = 0;
    const PAGE_SIZE = 10; // Đổi tên để rõ ràng hơn
    let isLoading = false;

    console.log("[Pagination] Script initialized - PAGE_SIZE:", PAGE_SIZE);

    // Public init function
    function init() {
        console.log("[Pagination] Initializing...");

        const modalElement = document.getElementById('exampleModal');
        if (!modalElement) {
            console.error("[Pagination] Modal element not found!");
            return;
        }

        // Remove existing listeners để tránh duplicate
        const newModal = modalElement.cloneNode(true);
        modalElement.parentNode.replaceChild(newModal, modalElement);

        // Attach modal event
        newModal.addEventListener('show.bs.modal', function () {
            console.log("[Pagination] Modal opened, loading products...");
            loadSanPham(0);
        });
    }

    // Load sản phẩm
    function loadSanPham(page) {
        if (isLoading) {
            console.log("[Pagination] Already loading, skip...");
            return;
        }

        // Validate
        if (typeof page === 'undefined' || page === null || isNaN(page)) {
            console.error("[Pagination] Invalid page:", page);
            page = 0;
        }

        console.log("[Pagination] === Loading page:", page, "with size:", PAGE_SIZE, "===");

        isLoading = true;

        const container = document.getElementById('sanpham-table-container');
        if (container) {
            container.innerHTML = '<div class="text-center"><div class="spinner-border" role="status"><span class="visually-hidden">Loading...</span></div></div>';
        }

        const timestamp = new Date().getTime();
        const url = `/ban-hang/san-pham/page?page=${page}&size=${PAGE_SIZE}&_=${timestamp}`;

        console.log("[Pagination] Fetching URL:", url);

        fetch(url, {
            method: 'GET',
            headers: {
                'Content-Type': 'application/json'
            },
            cache: 'no-cache'
        })
            .then(response => {
                console.log("[Pagination] Response status:", response.status);
                if (!response.ok) {
                    throw new Error('Network response was not ok');
                }
                return response.json();
            })
            .then(data => {
                console.log("[Pagination] === Data received ===");
                console.log("[Pagination] Current Page:", data.currentPage);
                console.log("[Pagination] Total Pages:", data.totalPages);
                console.log("[Pagination] Content length:", data.content.length);

                currentPage = data.currentPage;
                renderTable(data.content);
                renderPagination(data.currentPage, data.totalPages);
            })
            .catch(error => {
                console.error('[Pagination] Error:', error);
                if (container) {
                    container.innerHTML = `<div class="alert alert-danger">Không thể load danh sách sản phẩm. Lỗi: ${error.message}</div>`;
                }
            })
            .finally(() => {
                isLoading = false;
            });
    }

    function renderTable(products) {
        const container = document.getElementById('sanpham-table-container');
        if (!container) return;

        if (!products || products.length === 0) {
            container.innerHTML = '<div class="alert alert-info">Không có sản phẩm nào</div>';
            return;
        }

        let tableHtml = '<table class="table table-striped table-hover"><thead><tr>';
        tableHtml += '<th>Sản phẩm</th>';
        tableHtml += '<th>Loại</th>';
        tableHtml += '<th>Màu sắc</th>';
        tableHtml += '<th>Thương hiệu</th>';
        tableHtml += '<th>Kích cỡ</th>';
        tableHtml += '<th>Số lượng</th>';
        tableHtml += '<th>Giá bán</th>';
        tableHtml += '<th>Thao tác</th>';
        tableHtml += '</tr></thead><tbody>';

        products.forEach(function(product) {
            const tenSP = product.sanPham?.ten || 'N/A';
            const loai = product.sanPham?.loai || 'N/A';
            const mauSac = product.mauSac?.ten_mau_sac || 'N/A';
            const thuongHieu = product.sanPham.thuongHieu?.ten_thuong_hieu || 'N/A';
            const kichCo = product.kichCo?.ten_kich_co || 'N/A';
            const soLuongTon = product.so_luong_ton || 0;
            const giaBan = product.gia_ban || 0;
            const idSanPhamCT = product.id_san_pham_ct;

            tableHtml += '<tr>';
            tableHtml += '<td>' + tenSP + '</td>';
            tableHtml += '<td>' + loai + '</td>';
            tableHtml += '<td>' + mauSac + '</td>';
            tableHtml += '<td>' + thuongHieu + '</td>';
            tableHtml += '<td>' + kichCo + '</td>';
            tableHtml += '<td>' + soLuongTon + '</td>';
            tableHtml += '<td>' + formatCurrency(giaBan) + ' đ</td>';
            tableHtml += '<td>';
            tableHtml += '<button class="btn btn-primary btn-sm btn-them-sp" data-id="' + idSanPhamCT + '"';
            if (soLuongTon <= 0) {
                tableHtml += ' disabled';
            }
            tableHtml += '>';
            tableHtml += soLuongTon <= 0 ? 'Hết hàng' : 'Thêm';
            tableHtml += '</button>';
            tableHtml += '</td>';
            tableHtml += '</tr>';
        });

        tableHtml += '</tbody></table>';
        container.innerHTML = tableHtml;

        attachButtonListeners();
    }

    function renderPagination(currentPageNum, totalPages) {
        const container = document.getElementById('pagination-container');
        if (!container) return;

        if (totalPages <= 1) {
            container.innerHTML = '';
            return;
        }

        let paginationHtml = '';

        paginationHtml += '<li class="page-item' + (currentPageNum === 0 ? ' disabled' : '') + '">';
        paginationHtml += '<a class="page-link pagination-link" href="javascript:void(0)" data-page="' + (currentPageNum - 1) + '">Trước</a>';
        paginationHtml += '</li>';

        let startPage = Math.max(0, currentPageNum - 2);
        let endPage = Math.min(totalPages - 1, currentPageNum + 2);

        if (startPage > 0) {
            paginationHtml += '<li class="page-item">';
            paginationHtml += '<a class="page-link pagination-link" href="javascript:void(0)" data-page="0">1</a>';
            paginationHtml += '</li>';

            if (startPage > 1) {
                paginationHtml += '<li class="page-item disabled"><span class="page-link">...</span></li>';
            }
        }

        for (let i = startPage; i <= endPage; i++) {
            paginationHtml += '<li class="page-item' + (i === currentPageNum ? ' active' : '') + '">';
            paginationHtml += '<a class="page-link pagination-link" href="javascript:void(0)" data-page="' + i + '">';
            paginationHtml += (i + 1);
            paginationHtml += '</a></li>';
        }

        if (endPage < totalPages - 1) {
            if (endPage < totalPages - 2) {
                paginationHtml += '<li class="page-item disabled"><span class="page-link">...</span></li>';
            }
            paginationHtml += '<li class="page-item">';
            paginationHtml += '<a class="page-link pagination-link" href="javascript:void(0)" data-page="' + (totalPages - 1) + '">';
            paginationHtml += totalPages;
            paginationHtml += '</a></li>';
        }

        paginationHtml += '<li class="page-item' + (currentPageNum === totalPages - 1 ? ' disabled' : '') + '">';
        paginationHtml += '<a class="page-link pagination-link" href="javascript:void(0)" data-page="' + (currentPageNum + 1) + '">Sau</a>';
        paginationHtml += '</li>';

        container.innerHTML = paginationHtml;

        attachPaginationListeners();
    }

    function attachPaginationListeners() {
        const paginationLinks = document.querySelectorAll('#pagination-container .pagination-link');
        console.log("[Pagination] Attaching listeners to", paginationLinks.length, "links");

        paginationLinks.forEach(link => {
            link.addEventListener('click', function(e) {
                e.preventDefault();
                e.stopPropagation();

                console.log("[Pagination] === Link clicked ===");

                if (this.parentElement.classList.contains('disabled')) {
                    console.log("[Pagination] Link disabled, ignoring");
                    return;
                }

                const pageAttr = this.getAttribute('data-page');
                const page = parseInt(pageAttr);

                console.log("[Pagination] Page attr:", pageAttr, "| Parsed:", page, "| Current:", currentPage);

                if (isNaN(page) || page < 0) {
                    console.error("[Pagination] Invalid page number:", pageAttr);
                    return;
                }

                if (page === currentPage) {
                    console.log("[Pagination] Already on this page");
                    return;
                }

                console.log("[Pagination] Loading page:", page);
                loadSanPham(page);
            });
        });
    }

    function attachButtonListeners() {
        const buttons = document.querySelectorAll('.btn-them-sp');
        buttons.forEach(button => {
            button.addEventListener('click', function() {
                const idSanPhamCT = this.getAttribute('data-id');
                const idHoaDon = document.getElementById('idHoaDon').value;

                console.log("[Pagination] Adding product -", idSanPhamCT, "to invoice", idHoaDon);

                if (!idHoaDon) {
                    alert('Vui lòng chọn hóa đơn trước!');
                    return;
                }

                this.disabled = true;
                const btn = this;

                const formData = new FormData();
                formData.append('idSanPhamCT', idSanPhamCT);
                formData.append('idHoaDon', idHoaDon);

                fetch('/ban-hang/them-san-pham-ajax', {
                    method: 'POST',
                    body: formData
                })
                    .then(response => response.json())
                    .then(data => {
                        if (data.success) {
                            alert('Thêm sản phẩm thành công!');
                            const modal = bootstrap.Modal.getInstance(document.getElementById('exampleModal'));
                            if (modal) {
                                modal.hide();
                            }
                            window.location.reload();
                        } else {
                            alert('Lỗi: ' + data.message);
                            btn.disabled = false;
                        }
                    })
                    .catch(error => {
                        console.error('[Pagination] Error adding product:', error);
                        alert('Không thể thêm sản phẩm. Vui lòng thử lại!');
                        btn.disabled = false;
                    });
            });
        });
    }

    function formatCurrency(amount) {
        return new Intl.NumberFormat('vi-VN').format(amount);
    }

    // Return public API
    return {
        init: init
    };
})();

// Initialize khi DOM ready
if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', function() {
        console.log("[Pagination] DOM ready, initializing...");
        window.PaginationModal.init();
    });
} else {
    console.log("[Pagination] DOM already loaded, initializing now...");
    window.PaginationModal.init();
}