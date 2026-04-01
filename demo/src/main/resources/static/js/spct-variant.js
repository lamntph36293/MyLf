// ================== DOM ELEMENTS ==================
const kichCoChecks = document.querySelectorAll(".chk-kichco");
const mauSacChecks = document.querySelectorAll(".chk-mausac");
const colorGroupsContainer = document.getElementById("colorGroupsContainer");
const btnThem = document.getElementById("btnThem");
const variantCount = document.getElementById("variantCount");

// const colorImagesMap = new Map();

// ================== Escape HTML ==================
function escapeHtml(text) {
    const map = { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#039;" };
    return String(text).replace(/[&<>"']/g, (m) => map[m]);
}

// ================== Preview ảnh theo màu ==================
// function previewColorImages(input, colorId) {
//     const previewContainer = document.getElementById(`preview_${colorId}`);
//     previewContainer.innerHTML = "";
//
//     const files = Array.from(input.files);
//     const MAX_IMAGES = 5;
//
//     if (files.length > MAX_IMAGES) {
//         alert(`Mỗi màu chỉ được chọn tối đa ${MAX_IMAGES} ảnh!`);
//         input.value = "";
//         colorImagesMap.delete(colorId);
//         validateInputs();
//         return;
//     }
//
//     if (files.length === 0) {
//         colorImagesMap.delete(colorId);
//         validateInputs();
//         return;
//     }

    // Lưu files vào Map
//     colorImagesMap.set(colorId, files);
//
//     files.forEach(file => {
//         const reader = new FileReader();
//         reader.onload = function (e) {
//             const imgWrapper = document.createElement("div");
//             imgWrapper.style.position = "relative";
//             imgWrapper.style.display = "inline-block";
//             imgWrapper.style.marginRight = "10px";
//             imgWrapper.style.marginBottom = "10px";
//
//             const img = document.createElement("img");
//             img.src = e.target.result;
//             img.style.width = "100px";
//             img.style.height = "100px";
//             img.style.objectFit = "cover";
//             img.style.border = "2px solid #007bff";
//             img.style.borderRadius = "8px";
//
//             imgWrapper.appendChild(img);
//             previewContainer.appendChild(imgWrapper);
//         };
//         reader.readAsDataURL(file);
//     });
//
//     validateInputs();
// }

function updateCheckboxStates() {
    const selectedSizes = Array.from(kichCoChecks).filter((chk) => chk.checked);
    const selectedColors = Array.from(mauSacChecks).filter((chk) => chk.checked);

    kichCoChecks.forEach(chk => {
        chk.disabled = false;
        chk.parentElement.style.opacity = '1';
    });

    mauSacChecks.forEach(chk => {
        chk.disabled = false;
        chk.parentElement.style.opacity = '1';
    });

    if (selectedColors.length > 0) {
        kichCoChecks.forEach(sizeChk => {
            if (sizeChk.checked) return;

            const sizeId = parseInt(sizeChk.value);
            
            const existsWithAllColors = selectedColors.every(colorChk => {
                const colorId = parseInt(colorChk.value);
                return sanPhamChiTietData.some(
                    sp => parseInt(sp.idKichCo) === sizeId && parseInt(sp.idMauSac) === colorId
                );
            });

            if (existsWithAllColors) {
                sizeChk.disabled = true;
                sizeChk.parentElement.style.opacity = '0.5';
                sizeChk.parentElement.style.cursor = 'not-allowed';
            }
        });
    }

    if (selectedSizes.length > 0) {
        mauSacChecks.forEach(colorChk => {
            if (colorChk.checked) return;

            const colorId = parseInt(colorChk.value);

            const existsWithAllSizes = selectedSizes.every(sizeChk => {
                const sizeId = parseInt(sizeChk.value);
                return sanPhamChiTietData.some(
                    sp => parseInt(sp.idKichCo) === sizeId && parseInt(sp.idMauSac) === colorId
                );
            });

            if (existsWithAllSizes) {
                colorChk.disabled = true;
                colorChk.parentElement.style.opacity = '0.5';
                colorChk.parentElement.style.cursor = 'not-allowed';
            }
        });
    }
}
// ================== Tạo nhóm màu với bảng biến thể ==================
function taoNhomMau() {
    const selectedSizes = Array.from(kichCoChecks).filter((chk) => chk.checked);
    const selectedColors = Array.from(mauSacChecks).filter((chk) => chk.checked);
    updateCheckboxStates();

    if (selectedSizes.length === 0 || selectedColors.length === 0) {
        colorGroupsContainer.innerHTML = "";
        variantCount.textContent = "0";
        btnThem.disabled = true;
        return;
    }

    let html = "";
    let totalVariants = 0;

    selectedColors.forEach((colorCheckbox) => {
        const colorId = parseInt(colorCheckbox.value);
        const colorName = colorCheckbox.dataset.colorName;

        // Đếm số biến thể cho màu này
        let colorVariantCount = 0;
        let tableRows = "";
        let stt = 1;

        selectedSizes.forEach((sizeCheckbox) => {
            const sizeId = parseInt(sizeCheckbox.value);
            const sizeName = sizeCheckbox.nextElementSibling.textContent.trim();

            // Kiểm tra đã tồn tại chưa
            const exists = sanPhamChiTietData.some(
                (sp) => parseInt(sp.idKichCo) === sizeId && parseInt(sp.idMauSac) === colorId
            );

            if (!exists) {
                tableRows += `
                <tr>
                    <td class="text-center"><input type="checkbox"class="chk-variant" data-color-id="${colorId}"></td>
                    <td class="text-center">${stt++}</td>
                    <td>
                        ${escapeHtml(sizeName)}
                        <input type="hidden" name="kichCoArr" value="${sizeId}">
                        <input type="hidden" name="mauSacArr" value="${colorId}">
                    </td>
                    <td>
                        <input type="number" 
                               name="giaArr" 
                               class="form-control" 
                              readonly
                               value="${GIA_SAN_PHAM}">
                    </td>
                    <td>
                        <input type="number" 
                               name="soLuongArr" 
                               class="form-control" 
                               required 
                               min="0" 
                               step="1"
                               max="10000" 
                               placeholder="Nhập số lượng">
                    </td>
                    <td class="text-center">
                        <button type="button" class="btn btn-danger btn-sm btn-delete-row">
                            <i class="fas fa-trash"></i>
                        </button>
                    </td>
                </tr>`;
                colorVariantCount++;
                totalVariants++;
            }
        });

        if (colorVariantCount > 0) {
            html += `
            <div class="card mb-4 shadow-sm color-group">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">
                        <i class="fas fa-palette"></i> Màu: ${escapeHtml(colorName)}
                        <span class="badge bg-light text-dark float-end">${colorVariantCount} biến thể</span>
                    </h5>
                </div>
                <div class="card-body">  
                    <div class="text-center mb-3">
                        <img src="${PRODUCT_IMAGE_URL}" 
                     alt="${escapeHtml(PRODUCT_NAME)}"
                     style="width: 150px; border-radius: 10px; border: 2px solid #ddd;" 
                     onerror="this.src='/images/no-image.png'">
                     <p class="mt-2 text-muted">(Ảnh)</p>
                    </div>

                    <div class="d-flex justify-content-end mb-3">
                        <button type="button" 
                                class="btn btn-warning btnEditGroup"
                                data-color-id="${colorId}">
                            <i class="fas fa-edit"></i> Chỉnh sửa
                        </button>
                    </div>   
                    
                    <!-- Bảng biến thể theo size -->
                    <div class="table-responsive">
                        <table class="table table-bordered table-hover">
                            <thead class="table-light">
                                <tr>
                                     <th width="5%" class="text-center">
                                        <input type="checkbox"
                                               class="chk-all-color"
                                               data-color-id="${colorId}">
                                    </th>
                                    <th width="8%" class="text-center">STT</th>
                                    <th width="25%">Kích cỡ</th>
                                    <th width="22%">Giá</th>
                                    <th width="22%">Số lượng</th>
                                    <th width="8%" class="text-center">Xóa</th>
                                </tr>
                            </thead>
                            <tbody>
                                ${tableRows}
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>`;
        }
    });

    if (totalVariants === 0) {
        html = `
        <div class="alert alert-warning">
            <i class="fas fa-exclamation-triangle"></i> 
            Tất cả biến thể đã tồn tại hoặc chưa chọn size/màu phù hợp!
        </div>`;
    }

    colorGroupsContainer.innerHTML = html;
    variantCount.textContent = totalVariants;
    btnThem.disabled = totalVariants === 0;

    validateInputs();
}

// ================== Validate input ==================
function validateInputs() {
    const numberInputs = document.querySelectorAll("#colorGroupsContainer input[type='number']");
    // const imageInputs = document.querySelectorAll(".color-image-input");
    const selectedColors = Array.from(mauSacChecks).filter((chk) => chk.checked);
    const total = parseInt(variantCount.textContent);

    if (total === 0) {
        btnThem.disabled = true;
        return;
    }

    let allValid = true;

    numberInputs.forEach((input) => {
        if (input.value.trim() === "" || parseFloat(input.value) < 0) {
            allValid = false;
        }
    });

    // selectedColors.forEach((color) => {
    //     const colorId = parseInt(color.value);
    //     const images = colorImagesMap.get(colorId);
    //     if (!images || images.length === 0) {
    //         allValid = false;
    //     }
    // });

    btnThem.disabled = !allValid;
}

document.addEventListener("input", function(e) {
    if (e.target.type === "number") {
        let val = parseInt(e.target.value);

        if (isNaN(val)) return;

        if (val < 0) e.target.value = 0;
        if (val > 10000) e.target.value = 10000;

        validateInputs();
    }
});

// ================== Gắn sự kiện cho checkbox ==================
kichCoChecks.forEach((chk) => chk.addEventListener("change", taoNhomMau));
mauSacChecks.forEach((chk) => chk.addEventListener("change", taoNhomMau));

// ================== Confirm khi submit ==================
document.getElementById("formSPCT").addEventListener("submit", function (e) {
    const count = parseInt(variantCount.textContent);

    if (btnThem.disabled) {
        e.preventDefault();
        alert("⚠️ Vui lòng kiểm tra lại thông tin!");
        return;
    }
    console.log("=== DEBUG BEFORE SUBMIT ===");
    console.log("Total variants:", count);
    // colorImagesMap.forEach((files, colorId) => {
    //     console.log(`Color ${colorId}: ${files.length} files`);
    // });
    if (!confirm(`✅ Bạn có chắc muốn thêm ${count} biến thể sản phẩm?`)) {
        e.preventDefault();
    }
});
let currentColorId = null;

// ================== CHECK ALL ==================
document.addEventListener("change", function(e) {
    if (e.target.classList.contains("chk-all-color")) {
        const colorId = e.target.dataset.colorId;

        document.querySelectorAll(`.chk-variant[data-color-id='${colorId}']`)
            .forEach(chk => chk.checked = e.target.checked);
        validateInputs();
    }if (e.target.classList.contains("chk-variant")) {
        validateInputs();
    }
});
document.addEventListener("click", function(e) {
    const btn = e.target.closest(".btnEditGroup");
    if (btn) {
        currentColorId = btn.dataset.colorId;

        let checked = document.querySelectorAll(
            `.chk-variant[data-color-id='${currentColorId}']:checked`
        );

        if (checked.length === 0) {
            alert("⚠ Vui lòng chọn ít nhất 1 biến thể!");
            return;
        }

        new bootstrap.Modal(document.getElementById('bulkEditModal')).show();
    }
});
// ================== ÁP DỤNG GIÁ & SỐ LƯỢNG ==================
document.getElementById("btnApplyBulk").addEventListener("click", function() {
    // const gia = document.getElementById("bulkGia").value.trim();
    let soLuong = document.getElementById("bulkSoLuong").value.trim();

    if (soLuong === "") {
        alert("⚠ Hãy nhập số lượng!");
        return;
    }

    soLuong = parseInt(soLuong);

    if (isNaN(soLuong)) {
        alert("⚠ Số lượng không hợp lệ!");
        return;
    }

    if (soLuong < 0) {
        alert("❌ Số lượng không được nhỏ hơn 0!");
        return;
    }

    if (soLuong > 10000) {
        alert("❌ Số lượng tối đa là 10.000!");
        return;
    }
    document.querySelectorAll(
        `.chk-variant[data-color-id='${currentColorId}']:checked`
    ).forEach(rowChk => {
        let row = rowChk.closest("tr");

        // if (gia !== "") row.querySelector("input[name='giaArr']").value = gia;
        if (soLuong !== "") row.querySelector("input[name='soLuongArr']").value = soLuong;
    });

    bootstrap.Modal.getInstance(document.getElementById('bulkEditModal')).hide();
    const colorCheckbox = document.querySelector(`.chk-mausac[value='${currentColorId}']`);
    const colorName = colorCheckbox.dataset.colorName;

    showBulkEditToast(colorName);
    validateInputs();
});

function updateVariantCount() {
    const rows = document.querySelectorAll("#colorGroupsContainer tbody tr");
    variantCount.textContent = rows.length;
    btnThem.disabled = rows.length === 0;
}
let rowToDelete = null;

document.addEventListener("click", function(e) {
    const btn = e.target.closest(".btn-delete-row");
    if (!btn) return;

    rowToDelete = btn.closest("tr");

    new bootstrap.Modal(document.getElementById("confirmDeleteModal")).show();
});

document.getElementById("btnDeleteConfirm").addEventListener("click", function() {
    if (!rowToDelete) return;

    const tbody = rowToDelete.parentElement;
    const colorGroup = rowToDelete.closest(".color-group");

    rowToDelete.remove();
    rowToDelete = null;

    updateColorGroupBadge(colorGroup);
    removeEmptyColorGroup(colorGroup);

    updateVariantCount();
    validateInputs();

    bootstrap.Modal.getInstance(document.getElementById("confirmDeleteModal")).hide();

    showDeleteSuccessToast();
});

function showDeleteSuccessToast() {
    const toastEl = document.getElementById("deleteSuccessToast");
    const toast = new bootstrap.Toast(toastEl, { delay: 2000 });
    toast.show();
}
function updateColorGroupBadge(colorGroup) {
    const count = colorGroup.querySelectorAll("tbody tr").length;
    const badge = colorGroup.querySelector(".badge");

    badge.textContent = count + " biến thể";
}
function removeEmptyColorGroup(colorGroup) {
    const count = colorGroup.querySelectorAll("tbody tr").length;
    if (count === 0) {
        colorGroup.remove();
    }
}