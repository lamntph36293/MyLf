package com.example.demo.API;

import com.example.demo.entity.*;
import com.example.demo.repository.*;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.sql.Date;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;


@RestController
@RequiredArgsConstructor
public class MuaGioHang {
    private final HoaDonRepo hoaDonRepo;
    private final HoaDonChiTietRepo hoaDonChiTietRepo;
    private final SanPhamChiTietRepo sanPhamChiTietRepo;
    private final KhachHangRepository khachHangRepository;
    private final GioHangRepository gioHangRepository;
    private final TrangThaiDonHangRepo trangThaiDonHangRepo;
    private final VoucherRepo voucherRepo;

    // API cho thanh toán COD (giữ nguyên logic cũ)
    @PostMapping("/api/addgiohang")
    public ResponseEntity<?> taoHoaDonGH(
            @RequestParam("tenNguoiNhan") String tenNguoiNhan,
            @RequestParam("soDienThoai") String soDienThoai,
            @RequestParam("email") String emaill,
            @RequestParam("diaChi") String diaChi,
            @RequestParam("tinhThanhPho") String tinhThanhPho,
            @RequestParam("idSanPhamChiTiet") List<Integer> idSanPhamChiTiet,
            @RequestParam Map<String, String> requestParams,
            @RequestParam("phiVanChuyen") Double phiVanChuyen,
            @RequestParam("totalPrice") Double totalPrice,
            @RequestParam(value = "voucherIdInput", required = false) Integer voucherId,
            @RequestParam(value = "ghiChuZ", required = false) String ghiChu,
            HttpSession session) {

        // Lấy email user từ session
        String email = (String) session.getAttribute("userEmail");
        KhachHang khachHang = khachHangRepository.findByEmail(email);

        // Kiểm tra và lấy số lượng từng sản phẩm
        Map<Integer, Integer> sanPhamSoLuongMap = new HashMap<>();
        for (Integer idSanPham : idSanPhamChiTiet) {
            String key = "soLuongBH_" + idSanPham;
            if (requestParams.containsKey(key)) {
                Integer soLuong = Integer.parseInt(requestParams.get(key));
                sanPhamSoLuongMap.put(idSanPham, soLuong);
            }
        }

        // Lấy trạng thái đơn hàng (đổi từ 1 sang 2 để khớp với logic ban đầu)
        TrangThaiDonHang trangThaiDonHang = new TrangThaiDonHang();
        trangThaiDonHang.setId_trang_thai_don_hang(2);

        // Tạo hóa đơn và xử lý chi tiết
        HoaDon hoaDon = new HoaDon();
        hoaDon.setMa_hd(taoMaHoaDon());
        hoaDon.setKhachHang(khachHang);
        hoaDon.setId_thanh_toan(1); // 1: COD, 2: VNPay
        hoaDon.setTen_nguoi_nhan(tenNguoiNhan);
        hoaDon.setId_loai_hoa_don(2);
        hoaDon.setTong_tien(totalPrice);
        hoaDon.setNgay_tao(Date.valueOf(LocalDate.now()));
        hoaDon.setThanh_pho(tinhThanhPho);
        hoaDon.setDiachi(diaChi);
        hoaDon.setEmail(emaill);
        hoaDon.setSdt(soDienThoai);
        hoaDon.setTrangThai(0);
        hoaDon.setPhi_van_chuyen(phiVanChuyen);
        hoaDon.setGhi_chu(ghiChu);
        hoaDon.setTrangThaiDonHang(trangThaiDonHang);

        // Xử lý voucher nếu có
        if (voucherId != null && voucherId != 0) {
            Voucher vc = voucherRepo.findById(voucherId).orElse(null);
            if (vc != null) {
                hoaDon.setVoucher(vc);
                vc.setSo_luong(vc.getSo_luong() - 1);
                voucherRepo.save(vc);
            }
        }

        HoaDon hoadonNew = hoaDonRepo.save(hoaDon);

        // Xử lý từng sản phẩm chi tiết
        for (Integer idSanPham : sanPhamSoLuongMap.keySet()) {
            SanPhamChiTiet spct = sanPhamChiTietRepo.findBySanPhamChiTietId(idSanPham);

            Integer soLuong = sanPhamSoLuongMap.get(idSanPham);

            HoaDonChiTiet hoaDonChiTiet = new HoaDonChiTiet();
            hoaDonChiTiet.setMa_hdct(taoMaHoaDonChiTiet());
            hoaDonChiTiet.setId_hoa_don(hoadonNew.getId_hoa_don());
            hoaDonChiTiet.setSanPhamChiTiet(spct);
            hoaDonChiTiet.setSoluong(soLuong);
            hoaDonChiTiet.setDon_gia(spct.getGia_ban());
            hoaDonChiTiet.setThanh_tien(spct.getGia_ban() * soLuong);

            // Cập nhật số lượng tồn kho
            spct.setSo_luong_ton(spct.getSo_luong_ton() - soLuong);
            sanPhamChiTietRepo.save(spct);
            hoaDonChiTietRepo.save(hoaDonChiTiet);
        }

        // Xóa sản phẩm khỏi giỏ hàng sau khi tạo hóa đơn thành công
        List<GioHang> gioHangList = gioHangRepository.findByIdKhachHangAndIdSanPhamChiTietIn(
                khachHang.getId(), idSanPhamChiTiet);
        gioHangRepository.deleteAll(gioHangList);

        Map<String, Object> response = new HashMap<>();
        response.put("idHoaDon", hoadonNew.getId_hoa_don());
        return ResponseEntity.ok(response);

    }

    // API mới cho thanh toán VNPay từ giỏ hàng
    @PostMapping("/api/addgiohang-vnpay")
    public ResponseEntity<?> taoHoaDonGHVNPay(
            @RequestParam("tenNguoiNhan") String tenNguoiNhan,
            @RequestParam("soDienThoai") String soDienThoai,
            @RequestParam("email") String emaill,
            @RequestParam("diaChi") String diaChi,
            @RequestParam("tinhThanhPho") String tinhThanhPho,
            @RequestParam("idSanPhamChiTiet") List<Integer> idSanPhamChiTiet,
            @RequestParam Map<String, String> requestParams,
            @RequestParam("phiVanChuyen") Double phiVanChuyen,
            @RequestParam("totalPrice") Double totalPrice,
            @RequestParam(value = "voucherIdInput", required = false) Integer voucherId,
            @RequestParam(value = "ghiChuZ", required = false) String ghiChu,
            HttpSession session) {

        // Kiểm tra và lấy số lượng từng sản phẩm
        Map<Integer, Integer> sanPhamSoLuongMap = new HashMap<>();
        for (Integer idSanPham : idSanPhamChiTiet) {
            String key = "soLuongBH_" + idSanPham;
            if (requestParams.containsKey(key)) {
                Integer soLuong = Integer.parseInt(requestParams.get(key));
                sanPhamSoLuongMap.put(idSanPham, soLuong);
            }
        }

        // Lưu thông tin đơn hàng vào session để xử lý sau khi thanh toán thành công
        Map<String, Object> orderInfo = new HashMap<>();
        orderInfo.put("tenNguoiNhan", tenNguoiNhan);
        orderInfo.put("soDienThoai", soDienThoai);
        orderInfo.put("email", emaill);
        orderInfo.put("diaChi", diaChi);
        orderInfo.put("tinhThanhPho", tinhThanhPho);
        orderInfo.put("idSanPhamChiTiet", idSanPhamChiTiet);
        orderInfo.put("sanPhamSoLuongMap", sanPhamSoLuongMap);
        orderInfo.put("phiVanChuyen", phiVanChuyen);
        orderInfo.put("totalPrice", totalPrice);
        orderInfo.put("voucherId", voucherId);
        orderInfo.put("ghiChu", ghiChu);
        orderInfo.put("isCart", true); // Đánh dấu đây là đơn từ giỏ hàng

        String orderId = "VNPAY_CART_" + System.currentTimeMillis();
        orderInfo.put("orderId", orderId);

        session.setAttribute("pendingOrder_" + orderId, orderInfo);

        Map<String, Object> response = new HashMap<>();
        response.put("orderId", orderId);
        return ResponseEntity.ok(response);
    }

    public String taoMaHoaDon() {
        String prefix = "HD";
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        return prefix + timestamp;
    }

    public String taoMaHoaDonChiTiet() {
        String prefix = "HDCT";
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        return prefix + timestamp;
    }
}