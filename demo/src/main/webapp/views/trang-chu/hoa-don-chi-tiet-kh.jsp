<%@page language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách hóa đơn chi tiết</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        /* Nền trắng và chữ đen */
        body {
            background-color: white;
            color: black;
        }

        /* Màu nền bảng */
        .table-dark {
            background-color: #f8f9fa; /* Thay nền bảng thành màu sáng */
            color: black;
        }

        /* Màu nền khi hover trên hàng bảng */
        .table-hover tbody tr:hover {
            background-color: #f1f1f1;
        }

        /* Màu cho các nút */
        .btn-custom {
            background-color: #4caf50;
            color: white;
        }
        .btn-custom:hover {
            background-color: #45a049;
        }

        /* Card với góc bo tròn */
        .card {
            border-radius: 15px;
            overflow: hidden;
        }

        /* Tiêu đề */
        .card-header {
            background-color: #17a2b8;
            color: white;
        }

        .pagination .page-item .page-link {
            color: black;
        }

        .pagination .page-item.active .page-link {
            background-color: #17a2b8;
            border-color: #17a2b8;
        }
    </style>

    <style>
        .order-tracking-container {
            width: 100%;
            margin: 30px auto;
        }

        .progressbar {
            counter-reset: step;
            display: flex;
            justify-content: space-between;
            padding: 0;
            margin: 0;
            list-style: none;
        }

        .progressbar li {
            text-align: center;
            position: relative;
            flex: 1;
            color: #999;
        }

        .progressbar li:before {
            content: counter(step);
            counter-increment: step;
            width: 35px;
            height: 35px;
            line-height: 35px;
            border: 2px solid #ddd;
            display: block;
            text-align: center;
            margin: 0 auto 10px auto;
            border-radius: 50%;
            background-color: #fff;
            font-weight: bold;
        }

        .progressbar li.active:before {
            border-color: #28a745;
            background: #28a745;
            color: #fff;
        }

        .progressbar li:after {
            content: '';
            position: absolute;
            width: 100%;
            height: 2px;
            background-color: #ddd;
            top: 17px;
            left: -50%;
            z-index: -1;
        }

        .progressbar li:first-child:after {
            content: none;
        }

        .progressbar li.active {
            color: #28a745;
        }

        .progressbar li.active + li:after {
            background-color: #28a745;
        }

        .progressbar li i {
            font-size: 20px;
            display: block;
            margin-bottom: 5px;
        }

        .progressbar li.cancelled,
        .progressbar li.cancelled:before {
            border-color: #dc3545 !important;
            background: #dc3545 !important;
            color: #fff !important;
        }
        .table-bill-info{
            max-width: 1000px;
            height: auto;
            margin: 24px 10px 15px 0px;
            background-color: white;
            border: 1px solid black;
        }
        .table-bill-info p{
            font-weight: bold;
        }
    </style>
</head>
<body>
<div class="container mt-5">
    <div class="card shadow">
        <div class="card-header text-center">
            <h2>Danh sách hóa đơn chi tiết</h2>
        </div>

        <div class="order-tracking-container">
            <ul class="progressbar">
                <li class="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang >= 1
            && hoaDon.trangThaiDonHang.id_trang_thai_don_hang != 6 ? 'active' : ''}">
                    <i class="fa fa-hourglass-start"></i>
                    <p>Chờ xác nhận</p>
                </li>
                <li class="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang >= 2
                && hoaDon.trangThaiDonHang.id_trang_thai_don_hang != 6 ? 'active' : ''}">
                    <i class="fa fa-check-circle"></i>
                    <p>Đã xác nhận</p>
                </li>
                <li class="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang >= 3
                && hoaDon.trangThaiDonHang.id_trang_thai_don_hang != 6 ? 'active' : ''}">
                    <i class="fa fa-truck"></i>
                    <p>Đang giao hàng</p>
                </li>
                <li class="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang >= 4
                && hoaDon.trangThaiDonHang.id_trang_thai_don_hang != 6 ? 'active' : ''}">
                    <i class="fa fa-box-open"></i>
                    <p>Đã giao hàng</p>
                </li>
                <li class="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang >= 5
                && hoaDon.trangThaiDonHang.id_trang_thai_don_hang != 6 ? 'active' : ''}">
                    <i class="fa fa-check-double"></i>
                    <p>Thành công</p>
                </li>
                <li class="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang == 6 ? 'active cancelled' : ''}">
                    <i class="fa fa-times-circle"></i>
                    <p>Hủy đơn hàng</p>
                </li>
            </ul>
        </div>
        <div class="card-body">
            <div>
                <strong style="font-size: 20px; color: red; margin-left: 20px">Mã hóa đơn: ${hoaDon.ma_hd}</strong>

                <form action="/trang-chu/huy-hd" method="post"
                      onsubmit="return confirmCancel(event)"
                      style="float:right; margin-right: 20px">

                    <input type="hidden" value="${hoaDon.id_hoa_don}" name="idHoaDon">

                    <button
                            class="btn btn-danger"
                            style="${hoaDon.trangThaiDonHang.id_trang_thai_don_hang >= 3 ? 'opacity:0.5; pointer-events:none;' : ''}"
                    ${hoaDon.trangThaiDonHang.id_trang_thai_don_hang >= 3 ? 'disabled' : ''}>
                        Hủy hóa đơn
                    </button>

                </form>
            </div>

            <div style="display: flex; width: 100%; gap: 3%">
                <div style="width: 24%; margin: 20px 0px 0px 20px">

                    <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                        <strong>Tên khách hàng: </strong>
                        ${hoaDon.khachHang.tenKhachHang}
                    </div>
                    <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                        <strong>Số điện thoại: </strong>
                        ${empty hoaDon.sdt ? "Thanh toán tại quầy" : hoaDon.sdt}
                    </div>
                    <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                        <strong>Email: </strong>
                        ${empty hoaDon.email ? "Thanh toán tại quầy" : hoaDon.email}
                    </div>
                    <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                        <strong>Địa chỉ: </strong>
                        ${empty hoaDon.diachi ? "Thanh toán tại quầy" : hoaDon.diachi}
                    </div>
                    <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                        <strong>Đơn giá: </strong>
                        <fmt:formatNumber value="${hoaDon.tong_tien - hoaDon.phi_van_chuyen + hoaDon.voucher.gia_tri}" type="number" groupingUsed="true" /> Đ
                    </div>
                    <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                        <strong>Mã giảm giá: </strong>
                        <c:choose>
                            <c:when test="${hoaDon.voucher != null and hoaDon.voucher.gia_tri > 0}">
                                <fmt:formatNumber value="${hoaDon.voucher.gia_tri}" type="number" groupingUsed="true" /> Đ
                            </c:when>
                            <c:otherwise>
                                Không áp dụng
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                        <strong>Phí vận chuyển: </strong>
                        <fmt:formatNumber value="${hoaDon.phi_van_chuyen}" type="number" groupingUsed="true" /> Đ
                    </div>
                    <div style="display: flex; justify-content: space-between; margin: 10px 10px 0px 10px">
                        <strong>Tổng tiền: </strong>
                        <fmt:formatNumber value="${hoaDon.tong_tien}" type="number" groupingUsed="true" /> Đ
                    </div>
                    <br>
                </div>

                <div>
                    <table class="table table-hover mt-4" id="customerTable">
                        <thead>
                        <tr>
                            <th scope="col">Tên sản phẩm</th>
                            <th scope="col">Kích cỡ</th>
                            <th scope="col">Màu sắc</th>
                            <th scope="col">Thương hiệu</th>
                            <th scope="col">Số lượng</th>
                            <th scope="col">Đơn giá</th>
                            <th scope="col">Thành tiền</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${hoaDonChiTietList}" var="hd">
                            <tr>

                                <td>${hd.sanPhamChiTiet.sanPham.ten}</td>
                                <td>${hd.sanPhamChiTiet.kichCo.ten_kich_co}</td>
                                <td>${hd.sanPhamChiTiet.mauSac.ten_mau_sac}</td>
                                <td>${hd.sanPhamChiTiet.sanPham.thuongHieu.ten_thuong_hieu}</td>
                                <td>${hd.soluong}</td>

                                <td><fmt:formatNumber value="${hd.don_gia}" type="number" groupingUsed="true" /> Đ</td>
                                <td><fmt:formatNumber value="${hd.thanh_tien}" type="number" groupingUsed="true" /> Đ</td>

                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
            <a href="/trang-chu/hoa-don-khach-hang" class="btn btn-warning" style="margin-left: 20px">Quay lại</a>
            <!-- Pagination -->
            <nav aria-label="Page navigation">
                <ul class="pagination justify-content-center">
                    <c:if test="${currentPage > 1}">
                        <li class="page-item">
                            <a class="page-link" href="?page=${currentPage - 1}&size=5">&laquo;</a>
                        </li>
                    </c:if>
                    <c:forEach var="i" begin="1" end="${totalPages}">
                        <li class="page-item ${i == currentPage ? 'active' : ''}">
                            <a class="page-link" href="?page=${i}&size=5">${i}</a>
                        </li>
                    </c:forEach>
                    <c:if test="${currentPage < totalPages}">
                        <li class="page-item">
                            <a class="page-link" href="?page=${currentPage + 1}&size=5">&raquo;</a>
                        </li>
                    </c:if>
                </ul>
            </nav>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
<script>
    function confirmNextStatus(event) {
        event.preventDefault();
        const form = event.target;
        const idHoaDon = form.querySelector('input[name="idHoaDon"]').value;
        const idTrangThai = form.querySelector('input[name="idTrangThai"]').value;

        // Chỉ kiểm tra khi ở trạng thái "Chờ xác nhận" (id = 1)
        if (idTrangThai == 1) {
            // Gọi API kiểm tra số lượng
            fetch('/hoa-don/kiem-tra-so-luong?idHoaDon=' + idHoaDon)
                .then(response => response.json())
                .then(data => {
                    if (data.hetHang) {
                        // Hiển thị thông báo sản phẩm hết hàng
                        let danhSachHTML = '<ul style="text-align: left; margin: 10px 0;">';
                        data.danhSach.forEach(sp => {
                            danhSachHTML += '<li style="margin: 5px 0;">' + sp + '</li>';
                        });
                        danhSachHTML += '</ul>';

                        Swal.fire({
                            title: '⚠️ Sản phẩm đã hết hàng!',
                            html: '<p>Các sản phẩm sau không đủ số lượng trong kho:</p>' + danhSachHTML +
                                '<p style="margin-top: 10px; color: #d33;">Vui lòng hủy đơn hàng hoặc liên hệ khách hàng.</p>',
                            icon: 'error',
                            showCancelButton: true,
                            confirmButtonColor: '#d33',
                            cancelButtonColor: '#6c757d',
                            cancelButtonText: '<i class="fas fa-arrow-left"></i> Quay lại',
                            confirmButtonText: '<i class="fas fa-times-circle"></i> Hủy đơn hàng',
                            customClass: {
                                confirmButton: 'btn-lg',
                                cancelButton: 'btn-lg'
                            }
                        }).then((result) => {
                            if (result.isConfirmed) {
                                // Chuyển sang form hủy đơn
                                huyDonHangTrucTiep(idHoaDon);
                            }
                        });
                    } else {
                        // Số lượng đủ, hiển thị xác nhận bình thường
                        Swal.fire({
                            title: 'Xác nhận chuyển trạng thái?',
                            text: "Bạn có chắc chắn muốn chuyển sang trạng thái tiếp theo không?",
                            icon: 'question',
                            showCancelButton: true,
                            confirmButtonColor: '#28a745',
                            cancelButtonColor: '#6c757d',
                            cancelButtonText: 'Quay lại',
                            confirmButtonText: 'Chuyển trạng thái',
                        }).then((result) => {
                            if (result.isConfirmed) {
                                Swal.fire({
                                    icon: 'success',
                                    title: 'Chuyển trạng thái thành công!',
                                    confirmButtonText: 'OK'
                                }).then(() => {
                                    form.submit();
                                });
                            }
                        });
                    }
                })
                .catch(error => {
                    console.error('Lỗi kiểm tra số lượng:', error);
                    Swal.fire({
                        icon: 'error',
                        title: 'Lỗi hệ thống',
                        text: 'Không thể kiểm tra số lượng sản phẩm. Vui lòng thử lại!',
                        confirmButtonText: 'OK'
                    });
                });
        } else {
            // Các trạng thái khác, xác nhận bình thường
            Swal.fire({
                title: 'Xác nhận chuyển trạng thái?',
                text: "Bạn có chắc chắn muốn chuyển sang trạng thái tiếp theo không?",
                icon: 'question',
                showCancelButton: true,
                confirmButtonColor: '#28a745',
                cancelButtonColor: '#6c757d',
                cancelButtonText: 'Quay lại',
                confirmButtonText: 'Chuyển trạng thái',
            }).then((result) => {
                if (result.isConfirmed) {
                    Swal.fire({
                        icon: 'success',
                        title: 'Chuyển trạng thái thành công!',
                        confirmButtonText: 'OK'
                    }).then(() => {
                        form.submit();
                    });
                }
            });
        }

        return false;
    }

    // Thêm function hủy đơn hàng trực tiếp khi hết hàng
    function huyDonHangTrucTiep(idHoaDon) {
        Swal.fire({
            title: 'Hủy đơn hàng',
            input: 'textarea',
            inputValue: 'Sản phẩm hết hàng',
            inputPlaceholder: 'Nhập lý do hủy hóa đơn...',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#d33',
            cancelButtonColor: '#3085d6',
            cancelButtonText: 'Quay lại',
            confirmButtonText: 'Đồng ý hủy',
            inputValidator: (value) => {
                if (!value) {
                    return 'Vui lòng nhập lý do trước khi hủy!';
                }
            }
        }).then((result) => {
            if (result.isConfirmed) {
                Swal.fire({
                    icon: 'success',
                    title: 'Đơn hàng đã bị hủy',
                    confirmButtonText: 'OK'
                }).then(() => {
                    // Tạo form tạm để submit
                    const form = document.createElement('form');
                    form.method = 'POST';
                    form.action = '/hoa-don/huy-trang-thai';

                    const inputIdHoaDon = document.createElement('input');
                    inputIdHoaDon.type = 'hidden';
                    inputIdHoaDon.name = 'idHoaDon';
                    inputIdHoaDon.value = idHoaDon;

                    const inputIdTrangThai = document.createElement('input');
                    inputIdTrangThai.type = 'hidden';
                    inputIdTrangThai.name = 'idTrangThai';
                    inputIdTrangThai.value = '1';

                    const inputLyDo = document.createElement('input');
                    inputLyDo.type = 'hidden';
                    inputLyDo.name = 'lyDoHuy';
                    inputLyDo.value = result.value;

                    form.appendChild(inputIdHoaDon);
                    form.appendChild(inputIdTrangThai);
                    form.appendChild(inputLyDo);

                    document.body.appendChild(form);
                    form.submit();
                });
            }
        });
    }
    function confirmCancel(event) {
        event.preventDefault();

        Swal.fire({
            title: 'Bạn lại muốn hủy đơn hàng?',
            input: 'textarea',
            inputPlaceholder: 'Nhập lý do hủy hóa đơn...',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#d33',
            cancelButtonColor: '#3085d6',
            confirmButtonText: 'Đồng ý hủy',
            cancelButtonText: 'Quay lại',
            inputValidator: (value) => {
                if (!value) {
                    return 'Vui lòng nhập lý do trước khi hủy!';
                }
            }
        }).then((result) => {
            if (result.isConfirmed) {
                Swal.fire({
                    icon: 'success',
                    title: 'Đơn hàng đã bị hủy',
                    // text: 'Lý do: ' + result.value,
                    confirmButtonText: 'OK'
                }).then(() => {
                    const form = event.target;

                    // Tạo input hidden chứa lý do hủy
                    const hiddenInput = document.createElement("input");
                    hiddenInput.type = "hidden";
                    hiddenInput.name = "lyDoHuy";
                    hiddenInput.value = result.value;

                    form.appendChild(hiddenInput);
                    form.submit();
                });
            }
        });

        return false;
    }


</script>
</body>
</html>
