package com.example.demo.controllers;

import com.example.demo.entity.*;
import com.example.demo.repository.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import jakarta.transaction.Transactional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.repository.query.Param;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;


import java.sql.Date;
import java.text.DecimalFormat;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;

@Controller
@RequestMapping("trang-chu")
public class TrangChuController {
    @Autowired
    private HoaDonRepo hoaDonRepo;

    @Autowired
    private HoaDonChiTietRepo hoaDonChiTietRepo;

    @Autowired
    private SanPhamRepository sanPhamRepository;

    @Autowired
    private SanPhamChiTietRepo sanPhamChiTietRepo;

    @Autowired
    private KhachHangRepository khachHangRepository;

    @Autowired
    private GioHangRepository gioHangRepository;

    @Autowired
    private TrangThaiDonHangRepo trangThaiDonHangRepo;

    @Autowired
    private VoucherRepo voucherRepo;

    @Autowired
    private ThuongHieuRepo thuongHieuRepo;

    @Autowired
    private KichCoRepo kichCoRepo;

    @Autowired
    NhanVienRepo repo;

    @Autowired
    KhachHangRepository khRepo;

    @Autowired
    DanhGiaRepo danhGiaRepo;

    @GetMapping("/trang-chu")
    public String TrangChu(HttpSession session, Model model, RedirectAttributes redirectAttributes) {
        List<String> loai = sanPhamRepository.findDistinctLoai();
        model.addAttribute("loai", loai);

        List<SanPham> sanPham = sanPhamRepository.findByTrangThaiFalse();
        model.addAttribute("sanPham", sanPham);

        List<ThuongHieu> thuongHieu = thuongHieuRepo.findAll();
        model.addAttribute("thuongHieu", thuongHieu);

        String email = (String) session.getAttribute("userEmail");
        if (email != null) {
            KhachHang khachHang = khachHangRepository.findByEmail(email);

            if (khachHang == null || khachHang.getTrangThai() != 1) {
                session.invalidate();

                redirectAttributes.addFlashAttribute("error", "Tài khoản của bạn đã bị vô hiệu hóa, vui lòng liên hệ quản trị viên!");
                return "redirect:/dang-nhap/login";
            }else{
                model.addAttribute("customerName", khachHang.getTenKhachHang());
                model.addAttribute("isLoggedIn", true);
            }
        } else {
            model.addAttribute("customerName", "Bạn chưa đăng nhập");
            model.addAttribute("isLoggedIn", false);
        }

        return "/trang-chu/trang-chu";
    }

    @GetMapping("/trang-chu2")
    public String TrangChu2(HttpSession session, Model model) {
        List<String> loai = sanPhamRepository.findDistinctLoai();
        model.addAttribute("loai", loai);

        List<SanPham> sanPham = sanPhamRepository.findByTrangThaiFalse();
        model.addAttribute("sanPham", sanPham);

        List<ThuongHieu> thuongHieu = thuongHieuRepo.findAll();
        model.addAttribute("thuongHieu", thuongHieu);

        List<String> thuongHieu2 = sanPhamRepository.findDistinctThuongHieu();
        model.addAttribute("thuongHieu2", thuongHieu2);

        String email = (String) session.getAttribute("userEmail");

        if (email != null) {
            KhachHang khachHang = khachHangRepository.findByEmail(email);
            if (khachHang != null) {
                model.addAttribute("customerName", khachHang.getTenKhachHang());
                model.addAttribute("isLoggedIn", true);
            } else {
                model.addAttribute("customerName", "Bạn chưa đăng nhập");
                model.addAttribute("isLoggedIn", false);
            }
        } else {
            model.addAttribute("customerName", "Bạn chưa đăng nhập");
            model.addAttribute("isLoggedIn", false);
        }

        return "/trang-chu/trang-chu2";
    }

    @GetMapping("/san-pham-chi-tiet")
    public String timKiemSanPhamChiTiet(HttpSession session, @RequestParam("idSanPham") Integer idSanPham, Model model) {

        String email = (String) session.getAttribute("userEmail");

        if (email != null) {
            KhachHang khachHang = khachHangRepository.findByEmail(email);

            if (khachHang != null) {
                Integer idKhachHang = khachHang.getId();

                model.addAttribute("loggedInCustomerId", idKhachHang);
                model.addAttribute("customerName", khachHang.getTenKhachHang());
                model.addAttribute("isLoggedIn", true);
            } else {
                model.addAttribute("customerName", "Bạn chưa đăng nhập");
                model.addAttribute("isLoggedIn", false);
            }
        } else {
            model.addAttribute("customerName", "Bạn chưa đăng nhập");
            model.addAttribute("isLoggedIn", false);
        }


//        KhachHang khachHang = khachHangRepository.findByEmail(email);

        // lấy danh sách sản phẩm
        List<SanPham> sanPham = sanPhamRepository.findByTrangThaiFalse();
        model.addAttribute("sanPham", sanPham);

        model.addAttribute("idSanPham", idSanPham);

        List<String> tenKhongTrung = sanPhamRepository.findTenById(idSanPham);
        model.addAttribute("tenKhongTrung", tenKhongTrung);

        // lấy danh sách sản phẩm chi tiết
        List<SanPhamChiTiet> danhSachSanPhamChiTiet = sanPhamChiTietRepo.findBySanPhamId(idSanPham);
        model.addAttribute("danhSachSanPhamChiTiet", danhSachSanPhamChiTiet);
        boolean coSanPhamChiTiet = !danhSachSanPhamChiTiet.isEmpty();
        model.addAttribute("coSanPhamChiTiet", coSanPhamChiTiet);

        List<String> anhKhongTrung = sanPhamRepository.findAnhKhongTrung(idSanPham);
        model.addAttribute("anhKhongTrung", anhKhongTrung);

        List<KichCo> kichCoKhongTrung = sanPhamChiTietRepo.findKichCoKhongTrung(idSanPham);
        model.addAttribute("kichCoKhongTrung", kichCoKhongTrung);

        List<KichCo> tatCaKichCo = kichCoRepo.findAll();
        model.addAttribute("tatCaKichCo", tatCaKichCo);

// Tạo map lưu màu sắc theo từng kích cỡ
        Map<Integer, List<MauSac>> mauSacTheoKichCo = new HashMap<>();

        for (KichCo kc : tatCaKichCo) {
            List<MauSac> mauSac = sanPhamChiTietRepo.findMauTheoSize(idSanPham, kc.getId_kich_co());
            mauSacTheoKichCo.put(kc.getId_kich_co(), mauSac);

            // In ra id và tên màu để kiểm tra
            for (MauSac m : mauSac) {
                System.out.println("Size ID: " + kc.getId_kich_co() + " -> Mau ID: " + m.getId_mau_sac() + ", Ten: " + m.getTen_mau_sac());
            }
        }

// Lấy màu sắc mặc định (size đầu tiên nếu có)
        KichCo kichCoMacDinh = tatCaKichCo.isEmpty() ? null : tatCaKichCo.get(0);
        List<MauSac> mauSacMacDinh = new ArrayList<>();
        if (kichCoMacDinh != null) {
            mauSacMacDinh = mauSacTheoKichCo.get(kichCoMacDinh.getId_kich_co());
        }

        model.addAttribute("mauSacTheoKichCo", mauSacTheoKichCo);
        model.addAttribute("mauSacMacDinh", mauSacMacDinh);

        List<DanhGia> lstDanhGia = danhGiaRepo.findBySanPhamIdOrderByNgayTaoDesc(idSanPham);
        model.addAttribute("lstDanhGia",
                danhGiaRepo.findBySanPhamIdOrderByNgayTaoDesc(idSanPham));


        System.out.println("Số lượng sản phẩm chi tiết: " + danhSachSanPhamChiTiet.size());
        return "/trang-chu/trang-chu-spct";
    }

    @PostMapping("/danh-gia/add")
    public String addDanhGia(HttpSession session,
                             @RequestParam Integer idSanPham,
                             @RequestParam Integer soSao,
                             @RequestParam String noiDung,
                             RedirectAttributes redirectAttributes) {

        String email = (String) session.getAttribute("userEmail");
        if (email == null) {
            redirectAttributes.addFlashAttribute("error",
                    "Vui lòng đăng nhập và mua hàng để đánh giá!");
            return "redirect:/trang-chu/san-pham-chi-tiet?idSanPham=" + idSanPham;
        }

        KhachHang khachHang = khachHangRepository.findByEmail(email);
        if (khachHang == null) {
            redirectAttributes.addFlashAttribute("error",
                    "Tài khoản không hợp lệ!");
            return "redirect:/trang-chu/san-pham-chi-tiet?idSanPham=" + idSanPham;
        }

        if (noiDung.length() < 5) {
            redirectAttributes.addFlashAttribute("error",
                    "Nội dung đánh giá phải có ít nhất 5 ký tự!");
            return "redirect:/trang-chu/san-pham-chi-tiet?idSanPham=" + idSanPham;
        }

        if (noiDung.length() > 500) {
            redirectAttributes.addFlashAttribute("error",
                    "Nội dung đánh giá không được vượt quá 500 ký tự!");
            return "redirect:/trang-chu/san-pham-chi-tiet?idSanPham=" + idSanPham;
        }
        if (soSao < 1 || soSao > 5) {
            redirectAttributes.addFlashAttribute("error",
                    "Số sao không hợp lệ!");
            return "redirect:/trang-chu/san-pham-chi-tiet?idSanPham=" + idSanPham;
        }
        Integer idKhachHang = khachHang.getId();
        long daMua = hoaDonChiTietRepo.daMuaVaDaGiao(idKhachHang, idSanPham);
        if (daMua == 0) {
            redirectAttributes.addFlashAttribute("error",
                    "Bạn chỉ có thể đánh giá sau khi đã mua và nhận hàng!");
            return "redirect:/trang-chu/san-pham-chi-tiet?idSanPham=" + idSanPham;
        }

        Optional<DanhGia> danhGiaOpt =
                danhGiaRepo.findByKhachHangIdAndSanPhamId(idKhachHang, idSanPham);

        DanhGia danhGia;

        if (danhGiaOpt.isPresent()) {
            // 👉 UPDATE đánh giá cũ
            danhGia = danhGiaOpt.get();
            danhGia.setSoSao(soSao);
            danhGia.setNoiDung(noiDung);
            danhGia.setNgayTao(new java.sql.Date(System.currentTimeMillis()));

            redirectAttributes.addFlashAttribute("success",
                    "Cập nhật đánh giá thành công ✨");
        } else {
            danhGia = new DanhGia();

            SanPham sanPham = new SanPham();
            sanPham.setId(idSanPham);

            danhGia.setSanPham(sanPham);
            danhGia.setKhachHang(khachHang);
            danhGia.setSoSao(soSao);
            danhGia.setNoiDung(noiDung);
            danhGia.setNgayTao(new java.sql.Date(System.currentTimeMillis()));

            redirectAttributes.addFlashAttribute("success",
                    "Đánh giá thành công! Cảm ơn bạn đã đánh giá");
        }
        danhGiaRepo.save(danhGia);

        return "redirect:/trang-chu/san-pham-chi-tiet?idSanPham=" + idSanPham;
    }


    @GetMapping("/loc")
    public String listLoai(HttpSession session, @RequestParam String loaiSP, Model model) {

        // Lấy email từ session
        String email = (String) session.getAttribute("userEmail");

        if (email != null) {
            KhachHang khachHang = khachHangRepository.findByEmail(email);
            if (khachHang != null) {
                model.addAttribute("customerName", khachHang.getTenKhachHang());
                model.addAttribute("isLoggedIn", true);
            } else {
                model.addAttribute("customerName", "Bạn chưa đăng nhập");
                model.addAttribute("isLoggedIn", false);
            }
        } else {
            model.addAttribute("customerName", "Bạn chưa đăng nhập");
            model.addAttribute("isLoggedIn", false);
        }

        List<String> loai = sanPhamRepository.findDistinctLoai();
        model.addAttribute("loai", loai);

        List<SanPham> sanPham = sanPhamRepository.findByLoaiSP(loaiSP);
        model.addAttribute("sanPham", sanPham);
        return "trang-chu/trang-chu";
    }

    @GetMapping("/gio-hang")
    public String gioHang(HttpSession session, Model model) {
        // Lấy email từ session
        String email = (String) session.getAttribute("userEmail");

        if (email != null) {
            KhachHang khachHang = khachHangRepository.findByEmail(email);
            if (khachHang != null) {
                model.addAttribute("customerName", khachHang.getTenKhachHang());
                model.addAttribute("isLoggedIn", true);
            } else {
                model.addAttribute("customerName", "Bạn chưa đăng nhập");
                model.addAttribute("isLoggedIn", false);
            }
        } else {
            model.addAttribute("customerName", "Bạn chưa đăng nhập");
            model.addAttribute("isLoggedIn", false);
        }

        // Tìm khách hàng theo email
        KhachHang khachHang = khachHangRepository.findByEmail(email);
        Integer khachHangID = khachHang.getId();

        // Lấy danh sách giỏ hàng theo ID khách hàng
        List<GioHang> gioHangs = gioHangRepository.findByKhachHang_Id(khachHangID);

        // Đưa danh sách giỏ hàng vào model để hiển thị trên view
        model.addAttribute("gioHangs", gioHangs);

        double total = 0;
        for (GioHang gh : gioHangs) {
            SanPhamChiTiet spct = gh.getSanPhamChiTiet();
            if (spct != null && spct.getGia_ban() != null) {
                total += spct.getGia_ban();
            } else {
                // Có thể log cảnh báo hoặc xử lý fallback
                System.out.println("SanPhamChiTiet hoặc Gia_ban bị null cho gioHang ID: " + gh.getId_gio_hang());
            }
        }

        // Đưa tổng thanh toán vào model
        model.addAttribute("totalPayment", total);

        return "trang-chu/gio-hang";
    }

    @PostMapping("/gio-hang/add")
    public String addGioHang(@RequestParam("idSanPhamChiTiet") Integer idSanPhamChiTiet,
                             @RequestParam("idSanPham") Integer idSanPham,
                             HttpSession session, Model model) {

        String email = (String) session.getAttribute("userEmail");

        if (email == null) {
            model.addAttribute("error", "Vui lòng đăng nhập để thêm sản phẩm vào giỏ hàng!");
            return "redirect:/dang-nhap/login";
        }

        KhachHang khachHang = khachHangRepository.findByEmail(email);

        if (khachHang == null) {
            model.addAttribute("error", "Vui lòng đăng nhập để thêm sản phẩm vào giỏ hàng!");
            return "redirect:/dang-nhap/login";
        }

        GioHang gioHangExisting = gioHangRepository
                .findByKhachHangAndSanPhamChiTiet(khachHang.getId(), idSanPhamChiTiet);

        if (gioHangExisting != null) {
            gioHangExisting.setSo_luong(gioHangExisting.getSo_luong() + 1);
            gioHangRepository.save(gioHangExisting);

            model.addAttribute("message", "Tăng số lượng sản phẩm trong giỏ hàng!");
            return "redirect:/trang-chu/san-pham-chi-tiet?idSanPham=" + idSanPham;
        }

        SanPhamChiTiet sanPhamChiTiet = new SanPhamChiTiet();
        sanPhamChiTiet.setId_san_pham_ct(idSanPhamChiTiet);

        GioHang gioHang = new GioHang();
        gioHang.setMa_gh(taoMaGioHang());
        gioHang.setSanPhamChiTiet(sanPhamChiTiet);
        gioHang.setKhachHang(khachHang);
        gioHang.setSo_luong(1); // 🔥 Set mặc định 1

        gioHangRepository.save(gioHang);

        model.addAttribute("message", "Thêm sản phẩm vào giỏ hàng thành công!");

        return "redirect:/trang-chu/san-pham-chi-tiet?idSanPham=" + idSanPham;
    }

    @GetMapping("/thanh-toan-gio-hang")
    public String ThanhToanGH(@RequestParam(value = "idGioHang", required = false) List<Integer> idGioHang,
                              Model model, HttpSession session) {
        if (idGioHang == null || idGioHang.isEmpty()) {
            model.addAttribute("error", "Bạn chưa chọn sản phẩm nào để thanh toán.");
            return "redirect:/trang-chu/gio-hang";
        }

        LocalDate today = LocalDate.now();
        List<Voucher> todayVoucher = voucherRepo.findValidVouchers(today);
        model.addAttribute("todayVoucher", todayVoucher);

        if (session.getAttribute("userEmail") == null) {
            model.addAttribute("redirectMessage", "Bạn chưa đăng nhập. Vui lòng đăng nhập để tiếp tục.");
            return "trang-chu/trang-chu";
        } else {

            String email = (String) session.getAttribute("userEmail");

            KhachHang khachHang = khachHangRepository.findByEmail(email);
            model.addAttribute("khachHang", khachHang);

            Integer idKhachHang = khachHang.getId();

            List<GioHang> gioHang = gioHangRepository.findByIdGioHangAndIdKhachHangIn(idKhachHang, idGioHang);

            model.addAttribute("gioHang", gioHang);


            List<String> tinhThanhs = Arrays.asList(
                    "Hà Nội", "Hồ Chí Minh", "Hải Phòng",
                    "Đà Nẵng", "Cần Thơ", "An Giang",
                    "Bà Rịa - Vũng Tàu", "Bình Dương", "Bình Định",
                    "Bình Phước", "Cà Mau", "Đắk Lắk", "Đắk Nông",
                    "Điện Biên", "Đồng Nai", "Đồng Tháp",
                    "Gia Lai","Hà Giang","Hà Nam",
                    "Hà Tĩnh","Hòa Bình","Hưng Yên",
                    "Khánh Hòa","Kiên Giang","Kon Tum",
                    "Lạng Sơn","Lào Cai","Long An",
                    "Nam Định","Nghệ An","Ninh Bình",
                    "Ninh Thuận","Phú Thọ","Phú Yên",
                    "Quảng Bình","Quảng Nam","Quảng Ngãi",
                    "Quảng Ninh","Sóc Trăng","Sơn La",
                    "Tây Ninh","Thái Bình","Thái Nguyên",
                    "Thanh Hóa","Thừa Thiên - Huế","Tiền Giang",
                    "Trà Vinh","Tuyên Quang","Vĩnh Long",
                    "Vĩnh Phúc","Yên Bái","Bến Tre",
                    "Bắc Giang","Bắc Kạn","Bạc Liêu",
                    "Bình Thuận","Cần Thơ","Đà Nẵng",
                    "Hải Dương","Hậu Giang","Hưng Yên",
                    "Khánh Hòa","Lâm Đồng"

            );
            model.addAttribute("tinhThanhs", tinhThanhs);

//            SanPhamChiTiet sanPhamChiTiet = sanPhamChiTietRepo.findBySanPhamChiTietId(idSanPhamChiTiet);
//        SanPham sanPham = sanPhamRepository.findById(idSanPhamChiTiet).orElse(null);
//        sanPhamChiTiet.setSo_luong_ton();
//            model.addAttribute("sanPhamChiTiet",sanPhamChiTiet);
            model.addAttribute("showSuccessModal", false);
            return "thanh_toan/ttgh";
        }
    }

    @GetMapping("/thanh-toan-mua-ngay")
    public String ThanhToanNow(@RequestParam Integer idSanPhamChiTiet,
                               Model model, HttpSession session) {
        if (session.getAttribute("userEmail") == null) {
            model.addAttribute("redirectMessage", "Bạn chưa đăng nhập. Vui lòng đăng nhập để tiếp tục.");
            return "trang-chu/trang-chu";
        } else {

            String email = (String) session.getAttribute("userEmail");

            KhachHang khachHang = khachHangRepository.findByEmail(email);
            model.addAttribute("khachHang", khachHang);

            SanPhamChiTiet sanPhamChiTiet = sanPhamChiTietRepo.findBySanPhamChiTietId(idSanPhamChiTiet);
//        SanPham sanPham = sanPhamRepository.findById(idSanPhamChiTiet).orElse(null);
//        sanPhamChiTiet.setSo_luong_ton();
            model.addAttribute("sanPhamChiTiet",sanPhamChiTiet);

            List<String> tinhThanhs = Arrays.asList(
                    "Hà Nội", "Hồ Chí Minh", "Hải Phòng",
                    "Đà Nẵng", "Cần Thơ", "An Giang",
                    "Bà Rịa - Vũng Tàu", "Bình Dương", "Bình Định",
                    "Bình Phước", "Cà Mau", "Đắk Lắk", "Đắk Nông",
                    "Điện Biên", "Đồng Nai", "Đồng Tháp",
                    "Gia Lai","Hà Giang","Hà Nam",
                    "Hà Tĩnh","Hòa Bình","Hưng Yên",
                    "Khánh Hòa","Kiên Giang","Kon Tum",
                    "Lạng Sơn","Lào Cai","Long An",
                    "Nam Định","Nghệ An","Ninh Bình",
                    "Ninh Thuận","Phú Thọ","Phú Yên",
                    "Quảng Bình","Quảng Nam","Quảng Ngãi",
                    "Quảng Ninh","Sóc Trăng","Sơn La",
                    "Tây Ninh","Thái Bình","Thái Nguyên",
                    "Thanh Hóa","Thừa Thiên - Huế","Tiền Giang",
                    "Trà Vinh","Tuyên Quang","Vĩnh Long",
                    "Vĩnh Phúc","Yên Bái","Bến Tre",
                    "Bắc Giang","Bắc Kạn","Bạc Liêu",
                    "Bình Thuận","Cần Thơ","Đà Nẵng",
                    "Hải Dương","Hậu Giang","Hưng Yên",
                    "Khánh Hòa","Lâm Đồng"

            );
            model.addAttribute("tinhThanhs", tinhThanhs);

            LocalDate today = LocalDate.now();
            List<Voucher> todayVoucher = voucherRepo.findValidVouchers(today);
            model.addAttribute("todayVoucher", todayVoucher);

            return "thanh_toan/tt";
        }
    }
    @PostMapping("/add-mua-ngay")
    public String taoHoaDonNow(@RequestParam("tenNguoiNhan") String tenNguoiNhan,
                               @RequestParam("soDienThoai") String soDienThoai,
                               @RequestParam("email") String emaill,
                               @RequestParam("diaChi") String diaChi,
                               @RequestParam("tinhThanhPho") String tinhThanhPho,
                               @RequestParam(required = false) Integer voucher,
                               @RequestParam("idSanPhamChiTiet") Integer idSanPhamChiTiet,
                               @RequestParam("soLuongBH") Integer soLuongBH,
                               @RequestParam("phiVanChuyen") Double phiVanChuyen,
                               @RequestParam("totalPrice") Double totalPrice,
                               @RequestParam("totalPayPriceC") Double totalPayPrice,
                               @RequestParam(required = false) String ghiChu,
                               Model model, HttpSession session, RedirectAttributes redirectAttributes) {

        String email = (String) session.getAttribute("userEmail");

        KhachHang khachHang = khachHangRepository.findByEmail(email);
        TrangThaiDonHang trangThaiDonHang = new TrangThaiDonHang();
        trangThaiDonHang.setId_trang_thai_don_hang(1);

        SanPhamChiTiet sanPhamChiTiet = sanPhamChiTietRepo.findBySanPhamChiTietId(idSanPhamChiTiet);
        // Tạo và thiết lập đối tượng HoaDon
        HoaDon hoaDon = new HoaDon();
        hoaDon.setMa_hd(taoMaHoaDon());
        hoaDon.setKhachHang(khachHang);
        hoaDon.setId_thanh_toan(2);
        hoaDon.setTen_nguoi_nhan(tenNguoiNhan);
        hoaDon.setId_loai_hoa_don(2);
        hoaDon.setTong_tien(0.0);
        hoaDon.setNgay_tao(Date.valueOf(LocalDate.now()));
        hoaDon.setThanh_pho(tinhThanhPho);
        hoaDon.setDiachi(diaChi);
        if (voucher != null && voucher != 0) {
            Voucher vc = voucherRepo.findById(voucher).orElse(null);
            hoaDon.setVoucher(vc);
            vc.setSo_luong(vc.getSo_luong()-1);
            voucherRepo.save(vc);
        } else {
            hoaDon.setVoucher(null);
        }
        hoaDon.setEmail(emaill);
        hoaDon.setSdt(soDienThoai);
        hoaDon.setTrangThaiDonHang(trangThaiDonHang);
        hoaDon.setTrangThai(0);
        hoaDon.setTong_tien(totalPayPrice);
        hoaDon.setGhi_chu(ghiChu);
        hoaDon.setPhi_van_chuyen(phiVanChuyen);
//        sanPhamChiTiet.setSo_luong_ton(sanPhamChiTiet.getSo_luong_ton()-soLuongBH);

        // Gán idSanPhamChiTiet vào đối tượng HoaDon
//        hoaDon.setSanPhamChiTiet(sanPhamChiTiet);

        // Lưu vào database
        HoaDon hoadonNew = hoaDonRepo.save(hoaDon);

        SanPhamChiTiet sanPhamChiTietHDCT = sanPhamChiTietRepo.findBySanPhamChiTietId(idSanPhamChiTiet);

        HoaDonChiTiet hoaDonChiTiet = new HoaDonChiTiet();
        hoaDonChiTiet.setMa_hdct(taoMaHoaDonChiTiet());
        hoaDonChiTiet.setId_hoa_don(hoadonNew.getId_hoa_don());
        hoaDonChiTiet.setSanPhamChiTiet(sanPhamChiTietHDCT);
        hoaDonChiTiet.setSoluong(soLuongBH);
        hoaDonChiTiet.setDon_gia(sanPhamChiTietHDCT.getGia_ban());
        hoaDonChiTiet.setThanh_tien(totalPrice);

        HoaDonChiTiet hoaDonChiTietNew = hoaDonChiTietRepo.save(hoaDonChiTiet);

        // Truyền dữ liệu và thông báo thành công
        model.addAttribute("hoadonNew", hoadonNew);
        model.addAttribute("hoaDonChiTietNew", hoaDonChiTietNew);
        redirectAttributes.addFlashAttribute("successMessage",
                "Đặt hàng thành công!");

        return "redirect:/trang-chu/trang-chu";
//        redirectAttributes.addFlashAttribute("showSuccessModal", true);
//        redirectAttributes.addFlashAttribute("idHoaDon", hoadonNew.getId_hoa_don());
//        return "redirect:/trang-chu/thanh-toan-mua-ngay?idSanPhamChiTiet=" + idSanPhamChiTiet + "&success=true";
    }

    @GetMapping("/thong-tin-khach-hang")
    public String thongTinKhachHang(HttpSession session, Model model) {

        String email = (String) session.getAttribute("userEmail");
        KhachHang khachHang = khachHangRepository.findByEmail(email);

        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        String formattedDate = khachHang.getNgaySinh() != null ? dateFormat.format(khachHang.getNgaySinh()) : "";
        model.addAttribute("formattedNgaySinh", formattedDate);

        model.addAttribute("khachHang", khachHang);

        return "trang-chu/thong-tin-khach-hang";
    }

    @GetMapping("/hoa-don-khach-hang")
    public String hoaDonKhachHang(HttpSession session, Model model,
                                  @RequestParam(defaultValue = "1") int page,
                                  @RequestParam(defaultValue = "10") int size,
                                  @RequestParam(required = false) String maHd,
                                  @RequestParam(required = false) Long minTien,
                                  @RequestParam(required = false) Long maxTien,
                                  @RequestParam(required = false)
                                      @DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
                                      LocalDate fromDate,
                                  @RequestParam(required = false)
                                      @DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
                                      LocalDate toDate,
                                  @RequestParam(required = false) String sort) {
        if (maHd != null && maHd.length() > 20) {
            model.addAttribute("toastType", "error");
            model.addAttribute("toastTitle", "Mã hóa đơn không hợp lệ");
            model.addAttribute("toastMessage", "Mã hóa đơn không được vượt quá 20 ký tự");
            return "trang-chu/hoa-don-khach-hang";
        }

        if (minTien != null && maxTien != null && maxTien < minTien) {
            model.addAttribute("toastType", "error");
            model.addAttribute("toastTitle", "Thông báo");
            model.addAttribute("toastMessage", "Số tiền bạn nhập không hợp lệ. Hãy thử tìm kiếm lại!");
            return "trang-chu/hoa-don-khach-hang";
        }

        if (fromDate != null && toDate != null && toDate.isBefore(fromDate)) {
            model.addAttribute("toastType", "error");
            model.addAttribute("toastTitle", "Khoảng thời gian không hợp lệ");
            model.addAttribute("toastMessage", "Ngày kết thúc không được trước ngày bắt đầu");
            return "trang-chu/hoa-don-khach-hang";
        }
        LocalDate today = LocalDate.now();

        if (fromDate != null && fromDate.isAfter(today)) {
            model.addAttribute("toastType", "error");
            model.addAttribute("toastTitle", "Ngày không hợp lệ");
            model.addAttribute("toastMessage",
                    "Ngày bắt đầu không được lớn hơn ngày hiện tại. Hãy thử tìm kiếm lại!");
            return "trang-chu/hoa-don-khach-hang";
        }
        Pageable pageable = PageRequest.of(page - 1, size);
        String email = (String) session.getAttribute("userEmail");

        KhachHang khachHang = khachHangRepository.findByEmail(email);
        Double tongTienDaMua = hoaDonRepo.tongTienDaMua(email);

        model.addAttribute("tongTienDaMua", tongTienDaMua);

        Date from = fromDate == null ? null :
                java.sql.Date.valueOf(fromDate);
        Date to = toDate == null ? null :
                java.sql.Date.valueOf(toDate);
        Page<HoaDon> hoaDonPage;
        if ("oldest".equals(sort)) {
            hoaDonPage = hoaDonRepo.filterHoaDonKhachHangCuNhat(
                    email, maHd, minTien, maxTien, from, to, pageable
            );
        } else {
            hoaDonPage = hoaDonRepo.filterHoaDonKhachHangMoiNhat(
                    email, maHd, minTien, maxTien, from, to, pageable
            );
        }
        long tongHoaDon = hoaDonPage.getTotalElements();

        double tongTien = hoaDonPage.getContent()
                .stream()
                .mapToDouble(hd -> hd.getTong_tien() != null ? hd.getTong_tien() : 0)
                .sum();
        if (hoaDonPage.isEmpty()) {
            model.addAttribute("toastType", "warning");
            model.addAttribute("toastTitle", "Không có kết quả");
            model.addAttribute("toastMessage", "Không tìm thấy hóa đơn phù hợp với điều kiện đã chọn");
        }

        model.addAttribute("hoaDons", hoaDonPage.getContent());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", hoaDonPage.getTotalPages());
        model.addAttribute("size", size);

        model.addAttribute("maHd", maHd);
        model.addAttribute("minTien", minTien);
        model.addAttribute("maxTien", maxTien);
        model.addAttribute("fromDate", fromDate);
        model.addAttribute("toDate", toDate);
        model.addAttribute("sort", sort);
        model.addAttribute("tongHoaDon", tongHoaDon);
        model.addAttribute("tongTien", tongTien);
        return "trang-chu/hoa-don-khach-hang";
    }

    @GetMapping("/hoa-don-chi-tiet-kh")
    public String hoaDonCTKhachHang(@RequestParam("idHoaDon") Integer idHoaDon,
                                    HttpSession session, Model model) {
        // Lấy email từ session
        String email = (String) session.getAttribute("userEmail");

        // Tìm khách hàng từ email
        KhachHang khachHang = khachHangRepository.findByEmail(email);
        Integer idKhachHang = khachHang.getId();

        // Lấy danh sách hóa đơn chi tiết
        List<HoaDonChiTiet> hoaDonChiTietList = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);
        model.addAttribute("hoaDonChiTietList", hoaDonChiTietList);

        HoaDon hoaDon = hoaDonRepo.findByIdHD(idHoaDon);
        model.addAttribute("hoaDon", hoaDon);

        return "trang-chu/hoa-don-chi-tiet-kh";
    }

    @GetMapping("/sua-thong-tin")
    public String suaThongTinKhachHang(HttpSession session, Model model) {

        String email = (String) session.getAttribute("userEmail");
        KhachHang khachHang = khachHangRepository.findByEmail(email);

        List<String> sdt = repo.findAllSdt();
        model.addAttribute("sdt", sdt);

        List<String> emaill = repo.findAllEmail();
        model.addAttribute("emaill", emaill);
        List<String> sdtKhach = khRepo.findAllSdt();
        model.addAttribute("sdtKhach", sdtKhach);

        List<String> emaillKhach = khRepo.findAllEmail();
        model.addAttribute("emaillKhach", emaillKhach);

        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        String formattedDate = khachHang.getNgaySinh() != null ? dateFormat.format(khachHang.getNgaySinh()) : "";
        model.addAttribute("formattedNgaySinh", formattedDate);

        model.addAttribute("khachHang", khachHang);

        return "trang-chu/sua-thong-tin-khach-hang";
    }

    @PostMapping("/sua")
    public String sua(@RequestParam String tenKhachHang,
                      @RequestParam String ngaySinh,
                      @RequestParam String gioiTinh,
                      @RequestParam String sdt,
                      @RequestParam String diaChi,
                      @RequestParam String matKhau,
                      HttpSession session, RedirectAttributes redirectAttributes) {

        String email = (String) session.getAttribute("userEmail");
        KhachHang khachHang = khachHangRepository.findByEmail(email);

        java.sql.Date sqlDate = java.sql.Date.valueOf(ngaySinh);

        khachHang.setTenKhachHang(tenKhachHang);
        khachHang.setNgaySinh(sqlDate);
        khachHang.setGioiTinh(gioiTinh);
        khachHang.setSdt(sdt);
        khachHang.setDiaChi(diaChi);
        khachHang.setMatKhau(matKhau);

        khachHangRepository.save(khachHang);

        redirectAttributes.addFlashAttribute("successMessage", "Cập nhật thông tin thành công!");

        return "redirect:/trang-chu/thong-tin-khach-hang";
    }

    @PostMapping("/add-mua-gio-hang")
    public String taoHoaDonGH(
            @RequestParam("tenNguoiNhan") String tenNguoiNhan,
            @RequestParam("soDienThoai") String soDienThoai,
            @RequestParam("email") String emaill,
            @RequestParam("diaChi") String diaChi,
            @RequestParam("tinhThanhPho") String tinhThanhPho,
            @RequestParam("voucher") Integer voucher,
            @RequestParam("idSanPhamChiTiet") List<Integer> idSanPhamChiTiet,
            @RequestParam Map<String, String> requestParams,
            @RequestParam("phiVanChuyen") Double phiVanChuyen,
            @RequestParam("totalPayPriceC") Double totalPrice,
            @RequestParam("ghiChu") String ghiChu,
            Model model, HttpSession session, RedirectAttributes redirectAttributes) {

        String email = (String) session.getAttribute("userEmail");
        KhachHang khachHang = khachHangRepository.findByEmail(email);

        Map<Integer, Integer> sanPhamSoLuongMap = new HashMap<>();
        for (Integer idSanPham : idSanPhamChiTiet) {
            String key = "soLuongBH_" + idSanPham;
            if (requestParams.containsKey(key)) {
                Integer soLuong = Integer.parseInt(requestParams.get(key));
                sanPhamSoLuongMap.put(idSanPham, soLuong);
            }
        }

        TrangThaiDonHang trangThaiDonHang = new TrangThaiDonHang();
        trangThaiDonHang.setId_trang_thai_don_hang(1);

//        Voucher voucher1 = new Voucher();
//        voucher1.setId_voucher(voucher);

        // Tạo hóa đơn
        HoaDon hoaDon = new HoaDon();
        hoaDon.setMa_hd(taoMaHoaDon());
        hoaDon.setKhachHang(khachHang);
        hoaDon.setId_thanh_toan(1); // 1: VNPay, 2: COD
        hoaDon.setTen_nguoi_nhan(tenNguoiNhan);
        hoaDon.setId_loai_hoa_don(2);
        hoaDon.setTong_tien(totalPrice);
        hoaDon.setNgay_tao(Date.valueOf(LocalDate.now()));
        hoaDon.setThanh_pho(tinhThanhPho);
        if (voucher != null && voucher != 0) {
            Voucher voucher1 = voucherRepo.findById(voucher).orElse(null);
            hoaDon.setVoucher(voucher1);
            if (voucher1 != null) {
                voucher1.setSo_luong(voucher1.getSo_luong() - 1);
                voucherRepo.save(voucher1);
            }
        } else {
            hoaDon.setVoucher(null);
        }
        hoaDon.setDiachi(diaChi);
        hoaDon.setEmail(emaill);
        hoaDon.setSdt(soDienThoai);
        hoaDon.setTrangThai(0);
        hoaDon.setPhi_van_chuyen(phiVanChuyen);
        hoaDon.setTrangThaiDonHang(trangThaiDonHang);
        hoaDon.setGhi_chu(ghiChu);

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
//            spct.setSo_luong_ton(spct.getSo_luong_ton() - soLuong);
            sanPhamChiTietRepo.save(spct);
            hoaDonChiTietRepo.save(hoaDonChiTiet);
        }

        // Xóa sản phẩm khỏi giỏ hàng sau khi tạo hóa đơn
        List<GioHang> gioHangList = gioHangRepository.findByIdKhachHangAndIdSanPhamChiTietIn(
                khachHang.getId(), idSanPhamChiTiet);
        gioHangRepository.deleteAll(gioHangList);

        model.addAttribute("hoadonNew", hoadonNew);
        redirectAttributes.addFlashAttribute("successMessage", "Đặt hàng thành công!");

        return "redirect:/trang-chu/trang-chu";
    }

    @PostMapping("/bo-chon")
    public String deleteGioHang(@RequestParam("idGioHang") Integer idGioHang, Model model) {
        // Kiểm tra xem giỏ hàng với idGioHang có tồn tại không
        Optional<GioHang> optionalGioHang = gioHangRepository.findById(idGioHang);

        if (optionalGioHang.isPresent()) {
            // Xóa giỏ hàng
            gioHangRepository.deleteById(idGioHang);
            model.addAttribute("message", "Xóa giỏ hàng thành công!");
        } else {
            // Nếu không tồn tại, thêm thông báo lỗi
            model.addAttribute("error", "Giỏ hàng không tồn tại!");
        }

        // Chuyển hướng về trang danh sách giỏ hàng hoặc trang chủ
        return "redirect:/trang-chu/gio-hang";
    }

    @PostMapping("/huy-hd")
    @Transactional
    public String huyHoaDon(@RequestParam("idHoaDon") Integer idHoaDon, RedirectAttributes redirectAttributes,Model model) {

        HoaDon hoaDon = hoaDonRepo.findByIdHD(idHoaDon);

        if (hoaDon == null) {
            redirectAttributes.addFlashAttribute("error", "Hóa đơn không tồn tại!");
            return "redirect:/trang-chu/hoa-don-khach-hang";
        }
        int trangThaiHienTai = hoaDon.getTrangThaiDonHang()
                .getId_trang_thai_don_hang();

        if (trangThaiHienTai == 6) {
            redirectAttributes.addFlashAttribute("error", "Hóa đơn đã bị huỷ trước đó!");
            return "redirect:/trang-chu/hoa-don-khach-hang";
        }
        if (trangThaiHienTai >= 2) {
            List<HoaDonChiTiet> listHDCT =
                    hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);

            for (HoaDonChiTiet hdct : listHDCT) {
                SanPhamChiTiet spct = hdct.getSanPhamChiTiet();

                spct.setSo_luong_ton(
                        spct.getSo_luong_ton() + hdct.getSoluong()
                );

                sanPhamChiTietRepo.save(spct);
            }
        }
        TrangThaiDonHang trangThaiMoi = new TrangThaiDonHang();
        trangThaiMoi.setId_trang_thai_don_hang(6);
        hoaDon.setTrangThaiDonHang(trangThaiMoi);

//        // Tìm chi tiết hóa đơn theo id
//        List<HoaDonChiTiet> hoaDonChiTiet = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);
//
//        if(!hoaDonChiTiet.isEmpty()){
//            for (HoaDonChiTiet hdct : hoaDonChiTiet){
//                Integer idSanPhamCT = hdct.getSanPhamChiTiet().getId_san_pham_ct();
//
//                SanPhamChiTiet sanPhamct = sanPhamChiTietRepo.findById(idSanPhamCT).orElse(null);
//                if(sanPhamct != null){
//                    sanPhamct.setSo_luong_ton(sanPhamct.getSo_luong_ton() + hdct.getSoluong());
//                }
//                sanPhamChiTietRepo.save(sanPhamct);
////                hoaDonChiTietRepo.delete(hdct);
//            }
//        }

        hoaDonRepo.save(hoaDon);
        return "redirect:/trang-chu/hoa-don-khach-hang";
    }

    @GetMapping("/tim")
    public String timKiem(@RequestParam(value = "Search", required = false) String search, Model model) {
        // Lấy danh sách loại sản phẩm để hiển thị
        List<String> loai = sanPhamRepository.findDistinctLoai();
        model.addAttribute("loai", loai);

        // Nếu tìm kiếm rỗng hoặc null, trả về trang chủ với danh sách sản phẩm mặc định
        if (search == null || search.trim().isEmpty()) {
            List<SanPham> sanPham = sanPhamRepository.findByTrangThaiFalse();
            model.addAttribute("sanPham", sanPham);
            model.addAttribute("messaage", "Hãy nhập từ khóa trước khi tìm kiếm!");
            return "trang-chu/trang-chu";
        }

        // Tìm kiếm sản phẩm theo tên
        List<SanPham> sanPham = sanPhamRepository.findByTenSp(search);

        // Nếu không tìm thấy sản phẩm, thêm thông báo lỗi
        if (sanPham.isEmpty()) {
            model.addAttribute("message", "Sản phẩm bạn tìm không tồn tại!");
        } else {
            model.addAttribute("sanPham", sanPham);
        }

        // Trả về trang chủ với kết quả tìm kiếm hoặc thông báo lỗi
        return "trang-chu/trang-chu";
    }

    @GetMapping("/tim2")
    public String timKiem2(@RequestParam(value = "Search", required = false) String search, Model model) {
        // Lấy danh sách loại sản phẩm để hiển thị
        List<String> loai = sanPhamRepository.findDistinctLoai();
        model.addAttribute("loai", loai);

        // Nếu tìm kiếm rỗng hoặc null, trả về trang chủ với danh sách sản phẩm mặc định
        if (search == null || search.trim().isEmpty()) {
            List<SanPham> sanPham = sanPhamRepository.findByTrangThaiFalse();
            model.addAttribute("sanPham", sanPham);
            model.addAttribute("messaage", "Hãy nhập từ khóa trước khi tìm kiếm!");
            return "trang-chu/trang-chu2";
        }

        // Tìm kiếm sản phẩm theo tên
        List<SanPham> sanPham = sanPhamRepository.findByTenSp(search);

        // Nếu không tìm thấy sản phẩm, thêm thông báo lỗi
        if (sanPham.isEmpty()) {
            model.addAttribute("message", "Sản phẩm bạn tìm không tồn tại!");
        } else {
            model.addAttribute("sanPham", sanPham);
        }

        // Trả về trang chủ với kết quả tìm kiếm hoặc thông báo lỗi
        return "trang-chu/trang-chu2";
    }

    //tạo mã hóa đơn
    public String taoMaHoaDon() {
        String prefix = "HD";
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        return prefix + timestamp; // Ví dụ: HD20241115123045
    }
    //tạo mã hóa đơn chi tiết
    public String taoMaHoaDonChiTiet() {
        String prefix = "HDCT";
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        return prefix + timestamp; // Ví dụ: HD20241115123045
    }

    //tạo mã giỏ hàng
    public String taoMaGioHang() {
        String prefix = "GH";
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        return prefix + timestamp; // Ví dụ: HD20241115123045
    }
//    @GetMapping("/trang-chu")
//    public String trangChu(HttpSession session) {
//        String userRole = (String) session.getAttribute("userRole");
//        String userEmail = (String) session.getAttribute("userEmail");
//
//        if (userEmail == null) {
//            return "redirect:/dang-nhap/login"; // Chuyển đến trang đăng nhập nếu không tìm thấy email trong session
//        }
//
//        // Sử dụng userRole và userEmail để xử lý logic cho trang chủ
//        return "trang-chu"; // Trả về trang chủ nếu người dùng đã đăng nhập
//    }

    @GetMapping("/mua-ngay")
    public String muaNgay(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "4") int size,
            @RequestParam(required = false) String search,
            @RequestParam(required = false) String loai,
            @RequestParam(required = false) String thuongHieu,
            HttpSession session,
            Model model) {

        Pageable pageable = PageRequest.of(page - 1, size);
        Page<SanPham> sanPhamPage;


        if (search != null && !search.trim().isEmpty()) {
            sanPhamPage = sanPhamRepository.findByTenContainingAndTrangThaiFalse(search, pageable);
        } else if (loai != null && !loai.equals("all")) {
            sanPhamPage = sanPhamRepository.findByLoaiAndTrangThaiFalse(loai, pageable);
        } else if (thuongHieu != null && !thuongHieu.equals("all")) {
            sanPhamPage = sanPhamRepository.findByThuongHieuNameAndTrangThaiFalse(thuongHieu, pageable);
        } else {
            sanPhamPage = sanPhamRepository.findByTrangThaiFalse(pageable);
        }

        // Thêm vào model
        model.addAttribute("sanPham", sanPhamPage.getContent());
        model.addAttribute("currentPage", sanPhamPage.getNumber() + 1);
        model.addAttribute("totalPages", sanPhamPage.getTotalPages());
        model.addAttribute("totalItems", sanPhamPage.getTotalElements());
        model.addAttribute("pageSize", size);

        if (search != null && !search.trim().isEmpty()) {
            model.addAttribute("search", search);
        }
        if (loai != null && !loai.equals("all")) {
            model.addAttribute("loai", loai);
        }
        if (thuongHieu != null && !thuongHieu.equals("all")) {
            model.addAttribute("thuongHieu", thuongHieu);
        }
        int startItem = (page - 1) * size + 1;
        int endItem = Math.min(page * size, (int) sanPhamPage.getTotalElements());
        model.addAttribute("startItem", startItem);
        model.addAttribute("endItem", endItem);


        List<String> loaiList = sanPhamRepository.findDistinctLoai();
        model.addAttribute("loai", loaiList);
        List<ThuongHieu> thuongHieuList = thuongHieuRepo.findAll();
        model.addAttribute("thuongHieu", thuongHieuList);

        // Xử lý đăng nhập
        String email = (String) session.getAttribute("userEmail");
        if (email != null) {
            KhachHang khachHang = khachHangRepository.findByEmail(email);
            if (khachHang != null) {
                model.addAttribute("customerName", khachHang.getTenKhachHang());
                model.addAttribute("isLoggedIn", true);
            } else {
                model.addAttribute("customerName", "Bạn chưa đăng nhập");
                model.addAttribute("isLoggedIn", false);
            }
        } else {
            model.addAttribute("customerName", "Bạn chưa đăng nhập");
            model.addAttribute("isLoggedIn", false);
        }

        return "/trang-chu/mua-ngay";
    }

}
