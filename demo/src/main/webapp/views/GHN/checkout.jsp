<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>GHN Checkout</title>
</head>
<body>

<h3>Chọn địa chỉ giao hàng</h3>

<select id="province">
    <option value="">-- Chọn tỉnh/thành phố --</option>
    <c:forEach var="p" items="${provinces}">
        <option value="${p.ProvinceID}">${p.ProvinceName}</option>
    </c:forEach>
</select>

<select id="ward">
    <option value="">-- Chọn xã/phường --</option>
</select>

<h3 id="fee"></h3>

<script>
    document.addEventListener("DOMContentLoaded", () => {
        const provinceSelect = document.getElementById("province");
        const wardSelect = document.getElementById("ward");
        const feeText = document.getElementById("fee");

        // Khi chọn tỉnh → load tất cả xã/phường
        provinceSelect.addEventListener("change", function () {
            if (!this.value) return;

            wardSelect.innerHTML = '<option>Đang tải xã/phường...</option>';

            fetch('${pageContext.request.contextPath}/GHN/wards-by-province?provinceId=' + this.value)
                .then(r => r.json())
                .then(res => {
                    wardSelect.innerHTML = '<option value="">-- Chọn xã/phường --</option>';
                    res.data.forEach(w => {
                        const opt = document.createElement("option");
                        // gắn DistrictID vào value để tính phí
                        opt.value = w.WardCode + "|" + w.DistrictID;
                        opt.textContent = w.WardName;
                        wardSelect.appendChild(opt);
                    });
                })
                .catch(err => {
                    console.error(err);
                    wardSelect.innerHTML = '<option>Lỗi tải xã/phường</option>';
                });
        });

        // Khi chọn xã → tự động tính phí ship
        wardSelect.addEventListener("change", function () {
            if (!this.value) return;

            const [wardCode, districtId] = this.value.split("|");

            feeText.innerText = "Đang tính phí ship...";

            fetch('${pageContext.request.contextPath}/GHN/fee', {
                method: 'POST',
                headers: {'Content-Type': 'application/json'},
                body: JSON.stringify({
                    service_id: 53321,
                    from_district_id: 1482, // id kho GHN của bạn
                    to_district_id: Number(districtId),
                    to_ward_code: wardCode,
                    height: 10,
                    length: 20,
                    weight: 500,
                    width: 15
                })
            })
                .then(r => r.json())
                .then(res => {
                    if (res.data && res.data.total) {
                        feeText.innerText =
                            "Phí ship: " + res.data.total.toLocaleString() + " đ";
                    } else {
                        feeText.innerText = "Không tính được phí ship";
                    }
                })
                .catch(err => {
                    console.error(err);
                    feeText.innerText = "Lỗi tính phí ship";
                });
        });
    });
</script>

</body>
</html>
