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
import java.util.Map;

@RestController
@RequiredArgsConstructor
public class MuaNgay {
    private final HoaDonRepo hoaDonRepo;
    private final HoaDonChiTietRepo hoaDonChiTietRepo;
    private final SanPhamChiTietRepo sanPhamChiTietRepo;
    private final KhachHangRepository khachHangRepository;
    private final VoucherRepo voucherRepo;


    @PostMapping("/api/addonhang")
    public ResponseEntity<?> taoHoaDonNow(@RequestParam("tenNguoiNhan") String tenNguoiNhan,
                                          @RequestParam("soDienThoai") String soDienThoai,
                                          @RequestParam("email") String emaill,
                                          @RequestParam("diaChi") String diaChi,
                                          @RequestParam("tinhThanhPho") String tinhThanhPho,
                                          @RequestParam("idSanPhamChiTiet") Integer idSanPhamChiTiet,
                                          @RequestParam("soLuongBH") Integer soLuongBH,
                                          @RequestParam("phiVanChuyen") Double phiVanChuyen,
                                          @RequestParam(value = "voucherIdInput", required = false) Integer voucherZ,
                                          @RequestParam("totalPrice") Double totalPrice,
                                          @RequestParam(value = "ghiChuZ", required = false) String ghiChuZ,
                                          Model model, HttpSession session) {

        Map<String, Object> orderInfo = new HashMap<>();
        orderInfo.put("tenNguoiNhan", tenNguoiNhan);
        orderInfo.put("soDienThoai", soDienThoai);
        orderInfo.put("email", emaill);
        orderInfo.put("diaChi", diaChi);
        orderInfo.put("tinhThanhPho", tinhThanhPho);
        orderInfo.put("idSanPhamChiTiet", idSanPhamChiTiet);
        orderInfo.put("soLuongBH", soLuongBH);
        orderInfo.put("phiVanChuyen", phiVanChuyen);
        orderInfo.put("voucherId", voucherZ);
        orderInfo.put("totalPrice", totalPrice);
        orderInfo.put("ghiChu", ghiChuZ);
        orderInfo.put("isCart", false); // Đánh dấu đây là mua ngay (1 sản phẩm)

        String orderId = "VNPAY_" + System.currentTimeMillis();
        orderInfo.put("orderId", orderId);

        session.setAttribute("pendingOrder_" + orderId, orderInfo);

        Map<String, Object> response = new HashMap<>();
        response.put("orderId", orderId);
        return ResponseEntity.ok(response);
    }

    public String taoMaHoaDonChiTiet() {
        String prefix = "HDCT";
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        return prefix + timestamp;
    }

    public String taoMaHoaDon() {
        String prefix = "HD";
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        return prefix + timestamp;
    }
}