package com.example.demo.controllers;

import com.example.demo.entity.HoaDon;
import com.example.demo.entity.SanPhamChiTiet;
import com.example.demo.repository.HoaDonChiTietRepo;
import com.example.demo.repository.HoaDonRepo;
import com.example.demo.repository.SanPhamChiTietRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.text.DecimalFormat;
import java.text.NumberFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

@Controller
@RequestMapping("/thong-ke")
public class ThongKeController {

    @Autowired
    HoaDonRepo hoaDonRepo;


    @Autowired
    SanPhamChiTietRepo sanPhamChiTietRepo;

    @Autowired
    HoaDonChiTietRepo hoaDonChiTietRepo;

    @GetMapping("/thong-ke")
    public String getThongKe(Model model) {
        List<String> tongTienTheoThang = new ArrayList<>();

        // Lấy năm hiện tại
        int currentYear = LocalDate.now().getYear();

        // Lấy tổng tiền cho từng tháng CỦA NĂM HIỆN TẠI
        for (int month = 1; month <= 12; month++) {
            BigDecimal tongTien = hoaDonRepo.findTotalAmountByTrangThaiAndMonth(month, currentYear);
            // Format BigDecimal thành chuỗi số không có dấu phẩy, thay thế null thành "0"
            tongTienTheoThang.add(tongTien != null ? tongTien.toPlainString() : "0");
        }

        model.addAttribute("currentYear", currentYear);

        BigDecimal tongTienTheoNam = hoaDonRepo.getTotalSumByYear(currentYear);
        model.addAttribute("tongTienTheoNam", tongTienTheoNam != null ? tongTienTheoNam : BigDecimal.ZERO);
        System.out.println("Tổng tiền theo năm: " + tongTienTheoNam);

        long donHangHoanThanh = hoaDonRepo.donHangHoanThanh();
        model.addAttribute("donHangHoanThanh", donHangHoanThanh);

        long donHangDangGiao = hoaDonRepo.donHangDangGiao();
        model.addAttribute("donHangDangGiao", donHangDangGiao);

        long donHangBiHuy = hoaDonRepo.donHangBiHuy();
        model.addAttribute("donHangBiHuy", donHangBiHuy);

        // In dữ liệu ra console để kiểm tra
        System.out.println("Tổng tiền theo tháng: " + tongTienTheoThang);

        // Truyền dữ liệu sang view
        model.addAttribute("tongTienTheoThang", tongTienTheoThang);

        long countLowStock = sanPhamChiTietRepo.countProductsLowInStock();
        model.addAttribute("countLowStock", countLowStock);

        // Lấy danh sách 5 sản phẩm sắp hết nhất
        List<SanPhamChiTiet> top5LowStock = sanPhamChiTietRepo.findProductsLowInStock(
                PageRequest.of(0, 5)
        ).getContent();
        model.addAttribute("top5LowStock", top5LowStock);

        // THÊM: Thống kê sản phẩm trong năm
        Long totalOrdersYear = hoaDonRepo.getTotalOrdersByYear(currentYear);
        model.addAttribute("totalOrdersYear", totalOrdersYear != null ? totalOrdersYear : 0);

        Long totalProductsSoldYear = hoaDonChiTietRepo.getTotalProductsSoldByYear(currentYear);
        model.addAttribute("totalProductsSoldYear", totalProductsSoldYear != null ? totalProductsSoldYear : 0);

        // Lấy top sản phẩm bán chạy trong năm
        List<Object[]> topProductsYear = hoaDonChiTietRepo.getTopSellingProductsByYear(currentYear);
        List<Map<String, Object>> topSellingProductsYear = new ArrayList<>();

        for (Object[] row : topProductsYear) {
            Map<String, Object> productMap = new HashMap<>();
            productMap.put("id", row[0]); // id_san_pham_ct
            productMap.put("tenSanPham", row[1]); // ten_sp
            productMap.put("mauSac", row[2]); // ten_mau_sac
            productMap.put("kichCo", row[3]); // ten_kich_co
            productMap.put("soLuongTon", row[4]); // so_luong_ton

            // Chuyển đổi kiểu dữ liệu
            Integer totalSold = ((Number) row[5]).intValue();
            productMap.put("totalSold", totalSold);

            Double totalRevenue = ((Number) row[6]).doubleValue();
            productMap.put("totalRevenue", totalRevenue);

            // Format tiền
            DecimalFormat formatter = new DecimalFormat("#,###");
            productMap.put("formattedRevenue", formatter.format(totalRevenue) + " Đ");

            topSellingProductsYear.add(productMap);
        }

        model.addAttribute("topSellingProductsYear", topSellingProductsYear);

        return "thong-ke/thong-ke"; // Tên file HTML
    }


    @GetMapping("/thang-nay")
    public String getThangNay(@RequestParam("month") Integer month, Model model) {
        // Lấy năm hiện tại
        int year = java.time.Year.now().getValue();

        // Truyền cả month và year
        BigDecimal tongTien = hoaDonRepo.findTotalAmountByTrangThaiAndMonth(month, year);

        // Xác định số ngày trong tháng
        YearMonth yearMonth = YearMonth.of(year, month);
        int daysInMonth = yearMonth.lengthOfMonth();

        // Tạo danh sách các ngày trong tháng
        List<Integer> days = new ArrayList<>();
        for (int i = 1; i <= daysInMonth; i++) {
            days.add(i);
        }

        // Khởi tạo danh sách tổng tiền theo ngày
        List<Double> totalAmounts = new ArrayList<>();

        // Lặp qua các ngày và lấy tổng tiền với đủ tháng, năm
        for (int day = 1; day <= daysInMonth; day++) {
            Double totalAmount = hoaDonRepo.findTotalAmountByDayMonthYear(day, month, year);
            totalAmounts.add(totalAmount != null ? totalAmount : 0.0);
        }

        // Thống kê đơn hàng
        long donHangHoanThanh = hoaDonRepo.donHangHoanThanhThang(month, year);
        model.addAttribute("donHangHoanThanh", donHangHoanThanh);

        long donHangDangGiao = hoaDonRepo.donHangDangGiaoThang(month, year);
        model.addAttribute("donHangDangGiao", donHangDangGiao);

        long donHangBiHuy = hoaDonRepo.donHangBiHuyThang(month, year);
        model.addAttribute("donHangBiHuy", donHangBiHuy);

        // Thống kê sản phẩm trong tháng
        Long totalOrdersMonth = hoaDonRepo.getTotalOrdersByMonth(month, year);
        model.addAttribute("totalOrdersMonth", totalOrdersMonth != null ? totalOrdersMonth : 0);

        Long totalProductsSoldMonth = hoaDonChiTietRepo.getTotalProductsSoldByMonth(month, year);
        model.addAttribute("totalProductsSoldMonth", totalProductsSoldMonth != null ? totalProductsSoldMonth : 0);

        // Lấy top sản phẩm bán chạy trong tháng
        List<Object[]> topProductsMonth = hoaDonChiTietRepo.getTopSellingProductsByMonth(month, year);
        List<Map<String, Object>> topSellingProductsMonth = new ArrayList<>();

        for (Object[] row : topProductsMonth) {
            Map<String, Object> productMap = new HashMap<>();
            productMap.put("id", row[0]); // id_san_pham_ct
            productMap.put("tenSanPham", row[1]); // ten_sp
            productMap.put("mauSac", row[2]); // ten_mau_sac
            productMap.put("kichCo", row[3]); // ten_kich_co
            productMap.put("soLuongTon", row[4]); // so_luong_ton

            Integer totalSold = ((Number) row[5]).intValue();
            productMap.put("totalSold", totalSold);

            Double totalRevenue = ((Number) row[6]).doubleValue();
            productMap.put("totalRevenue", totalRevenue);

            // Format tiền
            DecimalFormat formatter = new DecimalFormat("#,###");
            productMap.put("formattedRevenue", formatter.format(totalRevenue) + " Đ");

            topSellingProductsMonth.add(productMap);
        }

        model.addAttribute("topSellingProductsMonth", topSellingProductsMonth);

        // Đưa thông tin vào Model
        model.addAttribute("month", month);
        model.addAttribute("year", year); // Thêm năm để hiển thị
        model.addAttribute("days", days);
        model.addAttribute("totalAmounts", totalAmounts);
        model.addAttribute("tongTien", tongTien != null ? tongTien : BigDecimal.ZERO);

        return "thong-ke/thong-ke-thang"; // Tên file JSP trả về
    }

    @GetMapping("/tuan-nay")
    public String getTongTienTuanNay(){
        // Lấy ngày hôm nay
        LocalDate currentDate = LocalDate.now();




        return "thong-ke/thong-ke-tuan";
    }


    @GetMapping("/hom-nay")
    public String getDoanhThuHomNay(Model model) {
        try {
            // Lấy ngày hôm nay
            LocalDate currentDate = LocalDate.now();

            // Lấy tổng tiền hôm nay
            Double todayMoney = hoaDonRepo.findTongTienHomNay();
            model.addAttribute("todayMoney", todayMoney != null ? todayMoney : 0);

            model.addAttribute("donHangHoanThanh",
                    hoaDonRepo.demDonHangHoanThanhHomNay() != null ? hoaDonRepo.demDonHangHoanThanhHomNay() : 0);
            model.addAttribute("donHangDangGiao",
                    hoaDonRepo.demDonHangDangGiaoHomNay() != null ? hoaDonRepo.demDonHangDangGiaoHomNay() : 0);
            model.addAttribute("donHangBiHuy",
                    hoaDonRepo.demDonHangBiHuyHomNay() != null ? hoaDonRepo.demDonHangBiHuyHomNay() : 0);

            // Thống kê sản phẩm bán chạy
            List<Object[]> topProducts = new ArrayList<>();
            try {
                topProducts = hoaDonChiTietRepo.getTopSellingProductsToday();
            } catch (Exception e) {
                System.err.println("Lỗi khi lấy sản phẩm bán chạy: " + e.getMessage());
            }

            // Xử lý dữ liệu sản phẩm bán chạy
            List<Map<String, Object>> topSellingProducts = new ArrayList<>();
            for (Object[] row : topProducts) {
                try {
                    Map<String, Object> product = new HashMap<>();
                    product.put("id", row[0] != null ? row[0] : 0);
                    product.put("tenSanPham", row[1] != null ? row[1].toString() : "Không xác định");
                    product.put("mauSac", row[2] != null ? row[2].toString() : "N/A");
                    product.put("kichCo", row[3] != null ? row[3].toString() : "N/A");
                    product.put("soLuongTon", row[4] != null ? ((Number) row[4]).intValue() : 0);
                    product.put("totalSold", row[5] != null ? ((Number) row[5]).intValue() : 0);
                    product.put("totalRevenue", row[6] != null ? ((Number) row[6]).doubleValue() : 0.0);

                    // Format số tiền
                    DecimalFormat formatter = new DecimalFormat("#,##0");
                    product.put("formattedRevenue", formatter.format(product.get("totalRevenue")) + " Đ");

                    topSellingProducts.add(product);
                } catch (Exception e) {
                    System.err.println("Lỗi xử lý sản phẩm: " + e.getMessage());
                }
            }

            model.addAttribute("topSellingProducts", topSellingProducts);

            // Thống kê tổng quan
            Long totalOrdersToday = 0L;
            Long totalProductsSoldToday = 0L;

            try {
                totalOrdersToday = hoaDonChiTietRepo.getTotalOrdersToday();
                totalProductsSoldToday = hoaDonChiTietRepo.getTotalProductsSoldToday();
            } catch (Exception e) {
                System.err.println("Lỗi khi lấy thống kê tổng quan: " + e.getMessage());
            }

            model.addAttribute("totalOrdersToday", totalOrdersToday != null ? totalOrdersToday : 0);
            model.addAttribute("totalProductsSoldToday", totalProductsSoldToday != null ? totalProductsSoldToday : 0);

            // Định dạng ngày theo định dạng bạn muốn
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd-MM-yyyy");
            String formattedDate = currentDate.format(formatter);

            // Thêm ngày hôm nay vào model
            model.addAttribute("today", formattedDate);

            return "thong-ke/thong-ke-hom-nay";

        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "Có lỗi xảy ra khi tải thống kê: " + e.getMessage());
            return "thong-ke/thong-ke-hom-nay";
        }
    }

    @GetMapping("/san-pham-sap-het")
    public String getSanPhamSapHet(
            @RequestParam(value = "page", defaultValue = "0") int page,
            Model model) {

        int pageSize = 10;
        Pageable pageable = PageRequest.of(page, pageSize);

        Page<SanPhamChiTiet> sanPhamSapHet = sanPhamChiTietRepo.findProductsLowInStock(pageable);

        // Thêm các thống kê chi tiết
        long totalProducts = sanPhamChiTietRepo.countProductsLowInStock();
        long outOfStock = sanPhamChiTietRepo.countOutOfStockProducts();  // Hết hàng (0)
        long criticalStock = sanPhamChiTietRepo.countCriticalStockProducts();  // Sắp hết (1-2)
        long lowStock = sanPhamChiTietRepo.countLowStockProducts();  // Còn ít (3-4)

        model.addAttribute("sanPhamSapHet", sanPhamSapHet);
        model.addAttribute("totalProducts", totalProducts);
        model.addAttribute("outOfStock", outOfStock);  // Hết hàng
        model.addAttribute("criticalStock", criticalStock);  // Sắp hết
        model.addAttribute("lowStock", lowStock);  // Còn ít
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", sanPhamSapHet.getTotalPages());

        return "thong-ke/thong-ke-san-pham-sap-het";
    }

    @PostMapping("/update-stock")
    @ResponseBody
    public ResponseEntity<?> updateProductStock(
            @RequestParam("id") Integer productId,
            @RequestParam("quantity") Integer quantity) {

        try {
            Optional<SanPhamChiTiet> productOptional = sanPhamChiTietRepo.findById(productId);

            if (productOptional.isPresent()) {
                SanPhamChiTiet product = productOptional.get();
                product.setSo_luong_ton(quantity);
                sanPhamChiTietRepo.save(product);

                Map<String, Object> response = new HashMap<>();
                response.put("success", true);
                response.put("message", "Cập nhật số lượng thành công!");
                response.put("newQuantity", quantity);

                return ResponseEntity.ok().body(response);
            } else {
                Map<String, Object> response = new HashMap<>();
                response.put("success", false);
                response.put("message", "Không tìm thấy sản phẩm!");

                return ResponseEntity.badRequest().body(response);
            }
        } catch (Exception e) {
            Map<String, Object> response = new HashMap<>();
            response.put("success", false);
            response.put("message", "Lỗi khi cập nhật: " + e.getMessage());

            return ResponseEntity.internalServerError().body(response);
        }
    }

}


