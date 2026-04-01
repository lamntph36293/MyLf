<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang Chủ</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }

        /* Navbar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: black;
            padding: 10px 20px;
            color: white;
            position: relative;
        }

        .navbar-left {
            display: flex;
            align-items: center;
        }

        .navbar-left img {
            height: 50px;
        }

        .navbar-center {
            display: flex;
            align-items: center;
            flex-grow: 1;
            justify-content: center;
        }

        .search-bar {
            display: flex;
        }

        .search-bar input {
            width: 400px;
            padding: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        .search-button {
            background-color: black;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-left: 10px;
            transition: background-color 0.3s, transform 0.2s;
        }
        .search-button:hover {
            background-color: red;
            transform: scale(1.05);
        }
        .navbar-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .navbar-right a {
            color: white;
            font-size: 20px;
            position: relative;
        }
        .navbar-right a:hover {
            background-color: rgba(255, 255, 255, 0.2);
            transform: scale(1.1);
        }
        .navbar-right a span {
            position: absolute;
            top: -10px;
            right: -10px;
            background-color: red;
            color: white;
            padding: 3px 6px;
            border-radius: 50%;
            font-size: 12px;
        }

        /*Thanh chạy ngang*/

        @keyframes slide {
            0% {
                transform: translateX(-100%);
            }
            100% {
                transform: translateX(120%);
            }
        }

        .discount-banner-container {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 40px;
            background-color: white;
            border-bottom: 1px solid #ddd;
            overflow: hidden;
            z-index: 9998;
        }

        .discount-banner {
            width: 100%;
            position: absolute;
            white-space: nowrap;
            font-size: 14px;
            color: black;
            padding: 10px 0;
            animation: slide 20s linear infinite;
        }

        @keyframes slide {
            0% {
                transform: translateX(-100%);
            }
            100% {
                transform: translateX(90%);
            }
        }


        .navbar {
            margin-top: 40px;
        }

        .main-content {
            display: flex;
            padding: 20px;
        }

        .sidebar {
            width: 20%;
            padding: 20px;
            border-right: 1px solid #ddd;
        }
        .filter-header {
            display: flex;
            align-items: center;
            font-size: 20px;
            color: #333;
            margin-bottom: 20px;
        }

        .filter-header i {
            margin-right: 10px;
            color: #333;
            font-size: 24px;
        }

        .filter-category h4 {
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .filter-category h4 i {
            margin-right: 10px;
        }

        .filter-options {
            display: none;
            padding-left: 20px;
            margin-top: 10px;
        }

        .filter-options input {
            margin-right: 10px;
        }

        .filter-options label {
            display: block;
            margin-bottom: 5px;
        }

        .product-card {
            margin-left: 10px;
            margin-top: 100px;
            width: 350px;
            height: 650px;
            /*border-radius: 20px;*/
            /*border: 1px solid #ddd;*/
            box-shadow: 0 4px 6px rgb   a(0, 0, 0, 0.1);
            /*padding: 15px;*/
            /*text-align: center;*/
            position: relative;
            transition: transform 0.3s, box-shadow 0.3s;
            background-color: #fff;
        }


        .product-card img {
            /*border-radius: 20px;*/
            width: 100%;
            height: 550px;
            object-fit: cover;
        }
        /*.product-card:hover {*/
        /*    transform: scale(1.05);*/
        /*}*/
        .product-name {
            color: black;
            transition: color 0.3s;
        }

        .product-card:hover {
            color: red;
        }
        .product-grid {
            width: 70%;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            /*gap: 10px;*/
            margin: 0 auto;
        }

        .product-discount {
            background-color: red;
            color: white;
            padding: 5px;
            position: absolute;
            top: 10px;
            right: 10px;
            font-size: 12px;
            border-radius: 5px;
        }

        .old-price {
            text-decoration: line-through;
            color: #888;
        }

        .new-price {
            color: red;
            font-weight: bold;
        }

        .product-buttons form {
            margin-top: 10px;
        }

        .product-card button {
            padding: 10px 15px;
            font-size: 1rem;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s;
        }

        .product-card button[type="submit"] {
            background-color: #007bff;
            color: white;
        }

        .product-card button:hover {
            background-color: #0056b3;
            transform: scale(1.05);
        }


        /*Mũi tên trỏ xuống (Bộ lọc)*/
        .dropdown-menu {
            display: none;
            position: absolute;
            top: 50px;
            right: 20px;
            background-color: white;
            border: 1px solid #ccc;
            padding: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            z-index: 1000;
            border-radius: 5px;
        }

        .dropdown-menu a {
            display: block;
            color: black;
            text-decoration: none;
            padding: 8px 0;
        }

        .dropdown-menu a:hover {
            background-color: #f1f1f1;
        }

        .dropdown-menu button {
            background-color: black;
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 5px;
            cursor: pointer;
            width: 100%;
            text-align: left;
            margin-bottom: 10px;
        }

        .dropdown-menu button:last-child {
            margin-bottom: 0;
        }


        .dropdown-menu button:hover {
            background-color: red;
        }


        #filter-section label {
            display: block;
            margin-bottom: 10px;
        }

        /*Button Apply*/
        #apply-filters {
            margin-top: 10px;
            padding: 5px 10px;
            background-color: #007bff;
            color: white;
            border: none;
            cursor: pointer;
        }

        #apply-filters:hover {
            background-color: #0056b3;
        }

        .pagination a {
            padding: 10px 15px;
            margin: 0;
            text-decoration: none;
            color: black;
            border: 1px solid #ddd;
            border-radius: 5px;
            transition: background-color 0.3s;
        }

        .pagination a.active {
            background-color: red;
            color: white;
            pointer-events: none;
        }

        .pagination a:hover {
            background-color: black;
            color: white;
        }


        @keyframes fadeIn {
            from { transform: scale(0.7); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }

        .product-card-link {
            text-decoration: none;
            color: inherit;
        }

    </style>
</head>
<body>
<!-- Thanh chạy ngang với mã giảm giá -->
<div class="discount-banner-container">
    <div class="discount-banner">
        FREESHIP NỘI THÀNH HÀ NỘI || ĐỒNG GIÁ VẬN CHUYỂN 30.000VNĐ 34 TỈNH THÀNH
    </div>
</div>

<!-- Navbar -->
<div class="navbar">
    <div class="navbar-left">
        <a href="trang-chu2"><img src="${pageContext.request.contextPath}/images/OMEN_TRANG.png" alt=""></a>
    </div>
    <div class="navbar-center">
        <form action="/trang-chu/tim2">
            <div style="display: flex">
                <div class="search-bar">
                    <input type="text" placeholder="Bạn cần tìm gì?" name="Search">
                </div>
                <button class="search-button" type="submit">Tìm Kiếm</button>
            </div>
        </form>
    </div>

    <c:if test="${not empty message}">
        <script>
            alert("${message}");
            window.location.href = '/trang-chu2/trang-chu2';
        </script>
    </c:if>
    <c:if test="${not empty messaage}">
        <script>
            alert("${messaage}");
        </script>
    </c:if>
    <div class="navbar-right">
        <p>Xin chào, ${customerName}</p>

        <!-- Conditionally set the href for the link -->
        <a href="<c:choose>
                 <c:when test="${isLoggedIn}">
                     /trang-chu/thong-tin-khach-hang
                 </c:when>
                 <c:otherwise>
                     #
                 </c:otherwise>
             </c:choose>" onclick="<c:if test='${not isLoggedIn}'>toggleDropdown()</c:if>">
            <i class="fas fa-user"></i>
        </a>

        <c:choose>
            <c:when test="${not isLoggedIn}">
                <!-- Show login dropdown menu if user is not logged in -->
                <div id="profile-dropdown" class="dropdown-menu">
                    <button onclick="window.location.href='/dang-nhap/login'">Đăng Nhập</button>
                    <button onclick="window.location.href='/dang-nhap/logout'">Đăng Xuất</button>
                </div>
            </c:when>
            <c:otherwise>
                <!-- Hide dropdown menu if user is logged in -->
                <div id="profile-dropdown" class="dropdown-menu" style="display:none;">
                    <button onclick="window.location.href='/dang-nhap/login'">Đăng Nhập</button>
                    <button onclick="window.location.href='/dang-nhap/logout'">Đăng Xuất</button>
                </div>
            </c:otherwise>
        </c:choose>


        <c:choose>
            <c:when test="${not isLoggedIn}">
                <!-- Show login dropdown menu if user is not logged in -->
                <button style="display: none" onclick="window.location.href='/dang-nhap/logout'">Đăng Xuất</button>

            </c:when>
            <c:otherwise>
                <a href="/trang-chu/gio-hang"><i class="fas fa-shopping-cart"></i></a>
                <a href=""></a>

                <!-- Nút Đăng Xuất đẹp hơn với các hiệu ứng -->
                <a href="/dang-nhap/logout">Đăng Xuất</a>

            </c:otherwise>
        </c:choose>
    </div>

</div>

<div style="display: flex">
    <div id="loai-container" style="margin: 70px 0px 0px 100px">
        <h2>Chọn loại áo</h2>

            <c:forEach var="l" items="${loai}">
                <label style="display: block; margin-top: 5px;">
                    <input type="radio" name="loaiAo" value="${l}">
                        ${l}
                </label>
            </c:forEach>
        <br>
        <hr>
        <br>
        <h2>Chọn thương hiệu</h2>
        <c:forEach var="th" items="${thuongHieu2}">
            <label style="display: block; margin-top: 5px;">
                <input type="radio" name="thuongHieu" value="${th}">
                    ${th}
            </label>
        </c:forEach>

    </div>
    <div class="product-grid" id="product-grid">
        <c:forEach var="spct" items="${sanPham}">
            <a href="/trang-chu/san-pham-chi-tiet?idSanPham=${spct.id}"
               class="product-card-link">

                <div class="product-card" data-loai="${spct.loai}">
                    <img src="${spct.anh}" alt="${spct.id}">
                    <p>${spct.ten}</p>
                    <p>${spct.thuongHieu.ten_thuong_hieu}</p>
                    <p style="font-size: 12px; opacity: 0.6;">Loại: ${spct.loai}</p>
                </div>

            </a>
        </c:forEach>
    </div>

</div>


<script>
    // Modal kích cỡ
    function openSizeGuide() {
        document.getElementById("sizeModal").style.display = "flex";
    }
    function closeSizeGuide() {
        document.getElementById("sizeModal").style.display = "none";
    }

    // Khi DOM load
    document.addEventListener('DOMContentLoaded', function() {
        // 1. Alert khi thêm giỏ hàng
        document.querySelectorAll('form').forEach(form => {
            console.log("Số lượng form: ", document.querySelectorAll('form').length);
            form.addEventListener('submit', e => {
                if(form.action.includes('/gio-hang/add')) {
                    alert("Sản phẩm đã được thêm vào giỏ hàng thành công!");
                }
            });
        });

        // 2. Chọn size và hiển thị màu tương ứng
        const sizeButtons = document.querySelectorAll('.btn-kich-co');
        const mauSacLists = document.querySelectorAll('.mau-sac-list');

        sizeButtons.forEach(btn => {
            btn.addEventListener('click', () => {
                const sizeId = btn.getAttribute('data-id');
                console.log("Click size button, data-id =", sizeId);

                // Ẩn tất cả màu sắc
                mauSacLists.forEach(list => list.style.display = 'none');

                // Tìm danh sách màu theo sizeId
                const listToShow = Array.from(mauSacLists).find(list => list.dataset.sizeId === sizeId);

                if (listToShow) {
                    listToShow.style.display = 'block';
                    console.log("Danh sách màu cho sizeId =", sizeId, "là:");
                    const mauButtons = listToShow.querySelectorAll('.btn-mau');
                    mauButtons.forEach(mauBtn => {
                        console.log(" - Màu:", mauBtn.textContent.trim(), " | id:", mauBtn.dataset.id);
                    });
                } else {
                    console.warn("Không tìm thấy danh sách màu cho sizeId =", sizeId);
                }

                // 1. Xóa class selected ở tất cả nút size
                sizeButtons.forEach(b => b.classList.remove('selected'));

                // 2. Thêm class selected cho nút vừa click
                btn.classList.add('selected');

                if (sizeButtons.length > 0) {
                    sizeButtons.forEach(b => b.classList.remove('selected'));
                    sizeButtons[0].classList.add('selected');

                    // Hiển thị màu tương ứng size đầu tiên
                    const firstSizeId = sizeButtons[0].getAttribute('data-id');
                    mauSacLists.forEach(list => {
                        list.style.display = (list.dataset.sizeId === firstSizeId) ? 'block' : 'none';
                    });
                }
            });
        });


        // 3. Toggle dropdown profile
        const profileDropdown = document.getElementById('profile-dropdown');
        window.addEventListener('click', event => {
            if(!event.target.matches('.fa-user') && profileDropdown.style.display === 'block') {
                profileDropdown.style.display = 'none';
            }
        });

        // 4. Apply filter
        document.getElementById('apply-filters')?.addEventListener('click', () => {
            const selectedTypes = Array.from(document.querySelectorAll('input[name="product-type"]:checked'))
                .map(cb => cb.value);
            document.querySelectorAll('.product').forEach(product => {
                const type = product.dataset.type;
                product.style.display = (!selectedTypes.length || selectedTypes.includes(type)) ? 'block' : 'none';
            });
        });
    });

    // 5. Toggle filter category
    function toggleFilter(id) {
        const el = document.getElementById(id);
        el.style.display = (!el.style.display || el.style.display === "none") ? "block" : "none";
    }

    // 6. Search sản phẩm
    function searchProducts() {
        const query = document.querySelector('.search-bar input').value.trim().replace(/\s+/g, ' ');
        window.location.href = '/home/search?query=' + encodeURIComponent(query);
    }

    function filterByCategory(category) {
        window.location.href = '/home/filter?loai=' + encodeURIComponent(category);
    }

    // 7. Hiển thị alert redirectMessage nếu có
    <% if (request.getAttribute("redirectMessage") != null) { %>
    alert("<%= request.getAttribute("redirectMessage") %>");
    window.location.href = "/dang-nhap/login";
    <% } %>

    // 8. Toggle dropdown profile khi click icon
    function toggleDropdown() {
        const dropdown = document.getElementById('profile-dropdown');
        dropdown.style.display = (dropdown.style.display === 'block') ? 'none' : 'block';
    }
</script>
<script>
    document.addEventListener("DOMContentLoaded", function () {

        const radios = document.querySelectorAll("input[name='loaiAo']");
        const products = document.querySelectorAll(".product-card");

        radios.forEach(radio => {
            radio.addEventListener("change", function () {

                const loaiChon = this.value; // lấy loại từ radio

                products.forEach(p => {
                    const loaiSanPham = p.getAttribute("data-loai");

                    if (loaiSanPham === loaiChon) {
                        p.parentElement.style.display = "block"; // hiện thẻ <a>
                    } else {
                        p.parentElement.style.display = "none";  // ẩn thẻ <a>
                    }
                });

            });
        });

    });
</script>
<script>
    // Lấy tất cả radio button
    const radios = document.querySelectorAll('input[name="thuongHieu"]');
    const productGrid = document.getElementById('product-grid');
    const allProducts = Array.from(productGrid.querySelectorAll('.product-card'));

    radios.forEach(radio => {
        radio.addEventListener('change', () => {
            const selectedThuongHieu = radio.value;

            allProducts.forEach(product => {
                // Lấy thương hiệu của sản phẩm
                const productThuongHieu = product.getAttribute('data-thuonghieu');

                if (productThuongHieu === selectedThuongHieu) {
                    product.parentElement.style.display = 'block'; // show
                } else {
                    product.parentElement.style.display = 'none'; // hide
                }
            });
        });
    });
</script>


<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>