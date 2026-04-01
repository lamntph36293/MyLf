package com.example.demo.controllers;

import com.example.demo.entity.*;
import com.example.demo.repository.*;
import com.example.demo.vnpay.Config;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.Date;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.text.DecimalFormat;

@Controller
@RequestMapping("/vnpay")
public class VnPayController {

    @Autowired
    private HoaDonRepo hoaDonRepo;

    @Autowired
    private HoaDonChiTietRepo hoaDonChiTietRepo;

    @Autowired
    private SanPhamChiTietRepo sanPhamChiTietRepo;

    @Autowired
    private KhachHangRepository khachHangRepository;

    @Autowired
    private VoucherRepo voucherRepo;

    @Autowired
    private GioHangRepository gioHangRepository;

    @PostMapping("/create-payment")
    @ResponseBody
    public String createPayment(HttpServletRequest request, @RequestParam Long amount, @RequestParam String orderId) {
        try {
            if (amount == null || amount <= 0) {
                return "error:Invalid amount";
            }
            if (orderId == null || orderId.trim().isEmpty()) {
                return "error:Invalid order ID";
            }
            String vnp_Version = "2.1.0";
            String vnp_Command = "pay";
            String orderType = "other";
            long amountInVnd = amount * 100;

            String vnp_TxnRef = orderId;
            String vnp_IpAddr = getClientIpAddress(request);
            String vnp_TmnCode = Config.vnp_TmnCode;

            Map<String, String> vnp_Params = new HashMap<>();
            vnp_Params.put("vnp_Version", vnp_Version);
            vnp_Params.put("vnp_Command", vnp_Command);
            vnp_Params.put("vnp_TmnCode", vnp_TmnCode);
            vnp_Params.put("vnp_Amount", String.valueOf(amountInVnd));
            vnp_Params.put("vnp_CurrCode", "VND");
            vnp_Params.put("vnp_TxnRef", vnp_TxnRef);
            vnp_Params.put("vnp_OrderInfo", "Thanh toan don hang:" + vnp_TxnRef);
            vnp_Params.put("vnp_OrderType", orderType);
            vnp_Params.put("vnp_Locale", "vn");
            vnp_Params.put("vnp_ReturnUrl", Config.vnp_ReturnUrl);
            vnp_Params.put("vnp_IpAddr", vnp_IpAddr);

            Calendar cld = Calendar.getInstance(TimeZone.getTimeZone("Etc/GMT+7"));
            SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMddHHmmss");
            String vnp_CreateDate = formatter.format(cld.getTime());
            vnp_Params.put("vnp_CreateDate", vnp_CreateDate);

            cld.add(Calendar.MINUTE, 15);
            String vnp_ExpireDate = formatter.format(cld.getTime());
            vnp_Params.put("vnp_ExpireDate", vnp_ExpireDate);

            List<String> fieldNames = new ArrayList<>(vnp_Params.keySet());
            Collections.sort(fieldNames);
            StringBuilder hashData = new StringBuilder();
            StringBuilder query = new StringBuilder();
            Iterator<String> itr = fieldNames.iterator();
            while (itr.hasNext()) {
                String fieldName = (String) itr.next();
                String fieldValue = (String) vnp_Params.get(fieldName);
                if ((fieldValue != null) && (fieldValue.length() > 0)) {
                    hashData.append(fieldName);
                    hashData.append('=');
                    hashData.append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII.toString()));
                    query.append(URLEncoder.encode(fieldName, StandardCharsets.US_ASCII.toString()));
                    query.append('=');
                    query.append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII.toString()));
                    if (itr.hasNext()) {
                        query.append('&');
                        hashData.append('&');
                    }
                }
            }
            String queryUrl = query.toString();
            String vnp_SecureHash = Config.hmacSHA512(Config.secretKey, hashData.toString());
            queryUrl += "&vnp_SecureHash=" + vnp_SecureHash;
            String paymentUrl = Config.vnp_PayUrl + "?" + queryUrl;

            return paymentUrl;
        } catch (Exception e) {
            e.printStackTrace();
            return "error";
        }
    }

    @GetMapping("/return")
    public String vnpayReturn(HttpServletRequest request, Model model) {
        Map<String, String> vnp_Params = new HashMap<>();
        Enumeration<String> params = request.getParameterNames();
        while (params.hasMoreElements()) {
            String fieldName = params.nextElement();
            String fieldValue = request.getParameter(fieldName);
            if (fieldName.startsWith("vnp_") && !fieldName.equals("vnp_SecureHash") && !fieldName.equals("vnp_SecureHashType")) {
                if ((fieldValue != null) && (fieldValue.length() > 0)) {
                    vnp_Params.put(fieldName, fieldValue);
                }
            }
        }

        String vnp_SecureHash = request.getParameter("vnp_SecureHash");
        String signValue = Config.hashAllFields(vnp_Params);

        String vnp_ResponseCode = request.getParameter("vnp_ResponseCode");
        String vnp_TransactionStatus = request.getParameter("vnp_TransactionStatus");
        String vnp_TxnRef = request.getParameter("vnp_TxnRef");
        String vnp_Amount = request.getParameter("vnp_Amount");

        // Chuyển đổi số tiền từ đơn vị nhỏ nhất (VND * 100) về VND
        String formattedAmount = "";
        if (vnp_Amount != null && !vnp_Amount.isEmpty()) {
            try {
                long amountInSmallestUnit = Long.parseLong(vnp_Amount);
                long actualAmount = amountInSmallestUnit / 100;
                DecimalFormat decimalFormat = new DecimalFormat("#,###");
                formattedAmount = decimalFormat.format(actualAmount);
            } catch (NumberFormatException e) {
                formattedAmount = vnp_Amount;
            }
        }

        model.addAttribute("vnp_ResponseCode", vnp_ResponseCode);
        model.addAttribute("vnp_TransactionStatus", vnp_TransactionStatus);
        model.addAttribute("vnp_TxnRef", vnp_TxnRef);
        model.addAttribute("vnp_Amount", formattedAmount);

        boolean isPaymentSuccess = "00".equals(vnp_ResponseCode) && "00".equals(vnp_TransactionStatus);

        if (isPaymentSuccess) {
            HttpSession session = request.getSession();
            String sessionKey = "pendingOrder_" + vnp_TxnRef;
            @SuppressWarnings("unchecked")
            Map<String, Object> orderInfo = (Map<String, Object>) session.getAttribute(sessionKey);

            if (orderInfo != null) {
                try {
                    String email = (String) session.getAttribute("userEmail");
                    KhachHang khachHang = khachHangRepository.findByEmail(email);

                    TrangThaiDonHang trangThaiDonHang = new TrangThaiDonHang();
                    trangThaiDonHang.setId_trang_thai_don_hang(2); // Sửa thành 2 để đồng nhất với MuaGioHang

                    HoaDon hoaDon = new HoaDon();
                    hoaDon.setMa_hd(taoMaHoaDon());
                    hoaDon.setKhachHang(khachHang);
                    hoaDon.setId_thanh_toan(2); // 2: VNPay
                    hoaDon.setTen_nguoi_nhan((String) orderInfo.get("tenNguoiNhan"));
                    hoaDon.setId_loai_hoa_don(2);
                    hoaDon.setNgay_tao(Date.valueOf(LocalDate.now()));
                    hoaDon.setThanh_pho((String) orderInfo.get("tinhThanhPho"));
                    hoaDon.setDiachi((String) orderInfo.get("diaChi"));
                    hoaDon.setEmail((String) orderInfo.get("email"));
                    hoaDon.setSdt((String) orderInfo.get("soDienThoai"));
                    hoaDon.setTrangThaiDonHang(trangThaiDonHang);
                    hoaDon.setTrangThai(0);
                    hoaDon.setTong_tien((Double) orderInfo.get("totalPrice"));
                    hoaDon.setPhi_van_chuyen((Double) orderInfo.get("phiVanChuyen"));
                    hoaDon.setGhi_chu((String) orderInfo.get("ghiChu"));

                    // Xử lý voucher nếu có
                    Integer voucherId = (Integer) orderInfo.get("voucherId");
                    if (voucherId != null && voucherId != 0) {
                        Voucher vc = voucherRepo.findById(voucherId).orElse(null);
                        if (vc != null) {
                            hoaDon.setVoucher(vc);
                            vc.setSo_luong(vc.getSo_luong() - 1);
                            voucherRepo.save(vc);
                        }
                    }

                    HoaDon savedHoaDon = hoaDonRepo.save(hoaDon);

                    // Kiểm tra xem đây là đơn từ giỏ hàng hay mua ngay
                    Boolean isCart = (Boolean) orderInfo.get("isCart");

                    if (isCart != null && isCart) {
                        // Xử lý đơn hàng từ giỏ hàng (nhiều sản phẩm)
                        @SuppressWarnings("unchecked")
                        List<Integer> idSanPhamChiTietList = (List<Integer>) orderInfo.get("idSanPhamChiTiet");
                        @SuppressWarnings("unchecked")
                        Map<Integer, Integer> sanPhamSoLuongMap = (Map<Integer, Integer>) orderInfo.get("sanPhamSoLuongMap");

                        for (Integer idSanPham : sanPhamSoLuongMap.keySet()) {
                            SanPhamChiTiet sanPhamChiTiet = sanPhamChiTietRepo.findBySanPhamChiTietId(idSanPham);
                            Integer soLuong = sanPhamSoLuongMap.get(idSanPham);

                            if (sanPhamChiTiet != null) {
                                // Cập nhật số lượng tồn
                                sanPhamChiTiet.setSo_luong_ton(sanPhamChiTiet.getSo_luong_ton() - soLuong);
                                sanPhamChiTietRepo.save(sanPhamChiTiet);

                                // Tạo hóa đơn chi tiết
                                HoaDonChiTiet hoaDonChiTiet = new HoaDonChiTiet();
                                hoaDonChiTiet.setMa_hdct(taoMaHoaDonChiTiet());
                                hoaDonChiTiet.setId_hoa_don(savedHoaDon.getId_hoa_don());
                                hoaDonChiTiet.setSanPhamChiTiet(sanPhamChiTiet);
                                hoaDonChiTiet.setSoluong(soLuong);
                                hoaDonChiTiet.setDon_gia(sanPhamChiTiet.getGia_ban());
                                hoaDonChiTiet.setThanh_tien(sanPhamChiTiet.getGia_ban() * soLuong);
                                hoaDonChiTietRepo.save(hoaDonChiTiet);
                            }
                        }

                        // Xóa sản phẩm khỏi giỏ hàng
                        List<GioHang> gioHangList = gioHangRepository.findByIdKhachHangAndIdSanPhamChiTietIn(
                                khachHang.getId(), idSanPhamChiTietList);
                        gioHangRepository.deleteAll(gioHangList);
                    } else {
                        // Xử lý đơn hàng mua ngay (1 sản phẩm)
                        Integer idSanPhamChiTiet = (Integer) orderInfo.get("idSanPhamChiTiet");
                        Integer soLuongBH = (Integer) orderInfo.get("soLuongBH");

                        SanPhamChiTiet sanPhamChiTiet = sanPhamChiTietRepo.findBySanPhamChiTietId(idSanPhamChiTiet);
                        if (sanPhamChiTiet != null) {
                            sanPhamChiTiet.setSo_luong_ton(sanPhamChiTiet.getSo_luong_ton() - soLuongBH);
                            sanPhamChiTietRepo.save(sanPhamChiTiet);

                            HoaDonChiTiet hoaDonChiTiet = new HoaDonChiTiet();
                            hoaDonChiTiet.setMa_hdct(taoMaHoaDonChiTiet());
                            hoaDonChiTiet.setId_hoa_don(savedHoaDon.getId_hoa_don());
                            hoaDonChiTiet.setSanPhamChiTiet(sanPhamChiTiet);
                            hoaDonChiTiet.setSoluong(soLuongBH);
                            hoaDonChiTiet.setDon_gia(sanPhamChiTiet.getGia_ban());
                            hoaDonChiTiet.setThanh_tien(sanPhamChiTiet.getGia_ban() * soLuongBH);
                            hoaDonChiTietRepo.save(hoaDonChiTiet);
                        }
                    }

                    session.removeAttribute(sessionKey);

                    model.addAttribute("message", "Thanh toán thành công! Đơn hàng đã được tạo.");
                    model.addAttribute("success", true);
                    model.addAttribute("idHoaDon", savedHoaDon.getId_hoa_don());
                } catch (Exception e) {
                    e.printStackTrace();
                    model.addAttribute("message", "Thanh toán thành công nhưng có lỗi khi tạo đơn hàng. Vui lòng liên hệ hỗ trợ!");
                    model.addAttribute("success", false);
                }
            } else {
                model.addAttribute("message", "Thanh toán thành công nhưng không tìm thấy thông tin đơn hàng!");
                model.addAttribute("success", false);
            }
        } else {
            model.addAttribute("message", "Thanh toán thất bại!");
            model.addAttribute("success", false);
        }

        return "vnpay/return";
    }

    private String getClientIpAddress(HttpServletRequest request) {
        String ipAddress = request.getHeader("X-FORWARDED-FOR");
        if (ipAddress == null || ipAddress.isEmpty() || "unknown".equalsIgnoreCase(ipAddress)) {
            ipAddress = request.getHeader("Proxy-Client-IP");
        }
        if (ipAddress == null || ipAddress.isEmpty() || "unknown".equalsIgnoreCase(ipAddress)) {
            ipAddress = request.getHeader("WL-Proxy-Client-IP");
        }
        if (ipAddress == null || ipAddress.isEmpty() || "unknown".equalsIgnoreCase(ipAddress)) {
            ipAddress = request.getRemoteAddr();
        }
        return ipAddress;
    }

    private String taoMaHoaDon() {
        String prefix = "HD";
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        return prefix + timestamp;
    }

    private String taoMaHoaDonChiTiet() {
        String prefix = "HDCT";
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        return prefix + timestamp;
    }
}