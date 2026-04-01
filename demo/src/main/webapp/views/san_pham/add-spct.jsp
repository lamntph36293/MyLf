<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách sản phẩm</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        body {
            background: #f5f7fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .container {
            max-width: 1200px;
            margin: 40px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
        }
        .section-title {
            color: #2c3e50;
            font-weight: 600;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #3498db;
        }
        .form-label {
            font-weight: 500;
            color: #555;
            margin-bottom: 8px;
        }
        .preview-image {
            max-width: 200px;
            border-radius: 8px;
            margin-top: 15px;
            border: 2px solid #e0e0e0;
        }
        #variantTable {
            margin-top: 30px;
        }
        #variantTable th {
            background: #3498db;
            color: white;
            font-weight: 500;
            padding: 12px;
            text-align: center;
        }
        #variantTable td {
            padding: 10px;
            vertical-align: middle;
            text-align: center;
        }
        #variantTable input[type="number"] {
            width: 120px;
            padding: 6px 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            text-align: center;
        }
        #variantTable input[type="number"]:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
        }
        .btn-primary {
            background: #3498db;
            border: none;
            padding: 12px 30px;
            font-weight: 500;
            border-radius: 6px;
            transition: all 0.3s;
        }
        .btn-primary:hover {
            background: #2980b9;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
        }
        .btn-primary:disabled {
            background: #bdc3c7;
            cursor: not-allowed;
            transform: none;
        }
        .btn-secondary {
            border-radius: 6px;
            padding: 10px 24px;
        }
        select[multiple] {
            min-height: 120px;
            padding: 8px;
        }
        select[multiple] option {
            padding: 6px 10px;
            margin: 2px 0;
        }
        select[multiple] option:disabled {
            background: #f8f9fa;
            color: #adb5bd;
            text-decoration: line-through;
        }
        .alert-info {
            background: #e3f2fd;
            border-color: #90caf9;
            color: #1565c0;
            border-radius: 8px;
        }
        .variant-count {
            display: inline-block;
            background: #3498db;
            color: white;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 500;
        }
        .form-check input[type="checkbox"]:disabled + label {
            color: #999;
            cursor: not-allowed;
        }

        .form-check:has(input[type="checkbox"]:disabled) {
            background-color: #f5f5f5;
            border-radius: 4px;
            padding: 2px 4px;
        }
    </style>
</head>
<body>
<c:if test="${not empty errorMessage}">
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            showToast("${errorMessage}", "error");
        });
    </script>
</c:if>

<c:if test="${not empty successMessage}">
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            showToast("${successMessage}", "success");
        });
    </script>
</c:if>

<div class="toast-container position-fixed bottom-0 end-0 p-3">
    <div id="bulkToast" class="toast align-items-center text-bg-danger border-0" role="alert">
        <div class="d-flex">
            <div class="toast-body" id="bulkToastMsg">
                Lỗi dữ liệu
            </div>
            <button type="button" class="btn-close btn-close-white me-2 m-auto"
                    data-bs-dismiss="toast"></button>
        </div>
    </div>
</div>
<div class="container">
    <h2 class="section-title">Thêm Chi Tiết Sản Phẩm</h2>
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <strong>✓</strong> ${successMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <strong>✗</strong> ${errorMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <form id="formSPCT" action="/san-pham/add-spct" method="post" enctype="multipart/form-data">
        <input type="hidden" name="maSPCT" value="AUTO_GENERATED">
        <input type="hidden" name="idSanPham" value="${idSanPham}">
<%--        <div class="row mb-4 text-center">--%>
<%--            <div class="col-md-12">--%>
<%--                <img src="${sanPham.anh}"--%>
<%--                     alt="Ảnh sản phẩm"--%>
<%--                     style="max-width: 220px; border-radius: 12px; border: 2px solid #ddd; margin-bottom: 15px;">--%>
<%--            </div>--%>
<%--        </div>--%>
        <div class="row mb-4">
            <div class="col-md-6">
                <label class="form-label">Tên sản phẩm</label>
                <input type="text" class="form-control" value="${sanPham.ten}" readonly>
            </div>
            <div class="col-md-6">
                <label class="form-label">Loại sản phẩm</label>
                <input type="text" class="form-control" value="${sanPham.loai}" readonly>
            </div>
        </div>
        <div class="row mb-4">
            <div class="col-md-6">
                <label class="form-label fw-bold">1️⃣ Chọn kích cỡ</label>
                <div id="kichCoContainer" class="border rounded p-3 bg-light">
                    <c:forEach var="kc" items="${kichCo}">
                        <div class="form-check">
                            <input type="checkbox"
                                   name="kichCo"
                                   value="${kc.id_kich_co}"
                                   class="form-check-input chk-kichco"
                                   id="size_${kc.id_kich_co}">
                            <label class="form-check-label" for="size_${kc.id_kich_co}">
                                    ${kc.ten_kich_co}
                            </label>
                        </div>
                    </c:forEach>
                </div>
            </div>
            <div class="col-md-6">
                <label class="form-label fw-bold">2️⃣ Chọn màu sắc</label>
                <div id="mauSacContainer" class="border rounded p-3 bg-light">
                    <c:forEach var="mau" items="${mauSac}">
                        <div class="form-check">
                            <input type="checkbox"
                                   name="mauSac"
                                   value="${mau.id_mau_sac}"
                                   class="form-check-input chk-mausac"
                                   id="color_${mau.id_mau_sac}"
                                   data-color-name="${mau.ten_mau_sac}">
                            <label class="form-check-label" for="color_${mau.id_mau_sac}">
                                    ${mau.ten_mau_sac}
                            </label>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </div>
        <div class="alert alert-info">
            <strong>💡 Hướng dẫn:</strong>
            <br>1. Chọn kích cỡ và màu sắc
            <br>2. Với mỗi màu nhập số lượng cho từng size
            <br>3. Nhấn "Thêm tất cả biến thể" để hoàn tất
            <br><strong>Tổng số biến thể:</strong> <span class="badge bg-primary" id="variantCount">0</span>
        </div>
        <div id="colorGroupsContainer"></div>
        <div class="row mt-4">
            <div class="col-md-12 text-center">
                <button type="submit" class="btn btn-primary btn-lg" id="btnThem" disabled>
                    <i class="fas fa-plus-circle"></i> Thêm tất cả biến thể
                </button>
                <button type="button" id="btnBack" class="btn btn-secondary btn-lg">
                    <i class="fas fa-arrow-left"></i> Quay lại
                </button>
            </div>
        </div>
    </form>
    <div class="modal fade" id="confirmBackModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header bg-warning">
                    <h5 class="modal-title">
                        <i class="fas fa-exclamation-triangle"></i> Xác nhận quay lại
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <p>Bạn có chắc muốn quay lại? Mọi biến thể chưa lưu sẽ bị mất.</p>
                </div>

                <div class="modal-footer">
                    <button type="button" id="btnBackConfirm" class="btn btn-warning">
                        <i class="fas fa-check"></i> Đồng ý
                    </button>
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                </div>
            </div>
        </div>
    </div>
    <div class="modal fade" id="bulkEditModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header bg-warning">
                    <h5 class="modal-title">Chỉnh sửa nhanh</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div style="display: none;">
                    <label class="form-label fw-bold">Giá (VNĐ)</label>
                    <input type="hidden" id="bulkGia" class="form-control" min="0" step="1000" max="10000000">
                    </div>

                    <label class="form-label fw-bold">Số lượng</label>
                    <input type="number" id="bulkSoLuong" class="form-control" min="0" max="10000">
                </div>

                <div class="modal-footer">
                    <button type="button" id="btnApplyBulk"
                            class="btn btn-primary">
                        Áp dụng
                    </button>
                    <button type="button" class="btn btn-secondary"
                            data-bs-dismiss="modal">Đóng</button>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="confirmDeleteModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header bg-danger text-white">
                    <h5 class="modal-title">
                        <i class="fas fa-trash-alt"></i> Xác nhận xóa
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <p>Bạn có chắc muốn <strong>xóa biến thể này</strong> không?</p>
                </div>

                <div class="modal-footer">
                    <button type="button" id="btnDeleteConfirm" class="btn btn-danger">
                        <i class="fas fa-check"></i> Xóa
                    </button>
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                        Hủy
                    </button>
                </div>
            </div>
        </div>
    </div>
    <div id="bulkEditSuccessToast"
         class="toast align-items-center text-white bg-success border-0 position-fixed top-0 end-0 m-4"
         role="alert">
        <div class="d-flex">
            <div class="toast-body" id="bulkEditToastMsg">
            </div>
        </div>
    </div>
    <div id="deleteSuccessToast"
         class="toast align-items-center text-white bg-success border-0 position-fixed bottom-0 end-0 m-4"
         role="alert">
        <div class="d-flex">
            <div class="toast-body">
                <i class="fas fa-check-circle"></i> Xóa biến thể thành công!
            </div>
        </div>
    </div>
</div>
<script>
    const anhSP = "${sanPham.anh}";
    let PRODUCT_IMAGE_URL;
    const PRODUCT_NAME = "${sanPham.ten}";
    if (anhSP.startsWith("http://") || anhSP.startsWith("https://")) {
        PRODUCT_IMAGE_URL = anhSP;
    }
    else if (anhSP.startsWith("/uploads/")) {
        PRODUCT_IMAGE_URL = anhSP;
    }
    else {
        PRODUCT_IMAGE_URL = "/images/products/" + anhSP;
    }
    const GIA_SAN_PHAM = ${sanPham.gia_ban};
    console.log("Image URL:", PRODUCT_IMAGE_URL);
    function showBulkEditToast(colorName) {
        const toastEl = document.getElementById("bulkEditSuccessToast");
        const toastMsg = document.getElementById("bulkEditToastMsg");

        toastMsg.innerHTML = `
        <div class="fw-bold mb-1">Thành công</div>
        <i class="fas fa-check-circle"></i>
       Đã chỉnh số lượng cho toàn bộ biến thể
    `;

        const toast = new bootstrap.Toast(toastEl, { delay: 2500 });
        toast.show();
    }
    const btnBack = document.getElementById("btnBack");
    const backUrl = `/san-pham/spct?idSanPham=${idSanPham}`;

    btnBack.addEventListener("click", function () {
        new bootstrap.Modal(document.getElementById("confirmBackModal")).show();
    });

    document.getElementById("btnBackConfirm").addEventListener("click", function () {
        window.location.href = backUrl;
    });
    const sanPhamChiTietData = [
        <c:forEach var="spct" items="${sanPhamChiTietList}" varStatus="loop">
        {idKichCo: ${spct.kichCo.id_kich_co}, idMauSac: ${spct.mauSac.id_mau_sac}}<c:if test="${!loop.last}">,</c:if>
        </c:forEach>
    ];

</script>
<script src="/js/spct-variant.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<%--<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>--%>
<%--<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>--%>
<%--<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>--%>
</body>
</html>
