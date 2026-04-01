package com.example.demo.controllers;

import com.example.demo.entity.*;
import com.example.demo.repository.*;
import com.itextpdf.text.*;
import com.itextpdf.text.pdf.BaseFont;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;
import com.itextpdf.text.pdf.draw.LineSeparator;
import jakarta.persistence.Id;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.sql.Date;
import java.text.DecimalFormat;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.List;

@Controller
@RequestMapping("ban-hang")
public class BanHangController {
    @Autowired
    private NhanVienRepo nhanVienRepo;

    @Autowired
    private KhachHangRepository khachHangRepository;

    @Autowired
    private HoaDonRepo hoaDonRepo;

    @Autowired
    private HoaDonChiTietRepo hoaDonChiTietRepo;

    @Autowired
    private SanPhamChiTietRepo sanPhamChiTietRepo;

    @Autowired
    private VoucherRepo voucherRepo;

    @Autowired
    private SanPhamRepository sanPhamRepository;

    @Autowired
    private KichCoRepo kichCoRepository;

    @Autowired
    private MauSacRepo mauSacRepository;
    @Autowired
    private ThuongHieuRepo thuongHieuRepository;

    @Autowired
    KhachHangRepository repo;

    @GetMapping("ban-hang")
    public String BanHang(Model model){

        LocalDate today = LocalDate.now();

        List<HoaDon> hoadon = hoaDonRepo.allHoaDonCho();
        model.addAttribute("hoadon", hoadon);

        List<KhachHang> khachHang = khachHangRepository.findAll();
        model.addAttribute("khachHang", khachHang);

        List<Voucher> allVouchers = voucherRepo.findAll();
        model.addAttribute("allVouchers", allVouchers);

        List<Voucher> todayVoucher = voucherRepo.findValidVouchers(today);
        model.addAttribute("todayVoucher", todayVoucher);


        return "ban-hang/sell";
    }

    @GetMapping("hoa-don")
    public String BanHang(@RequestParam Integer idHoaDon, Model model) {
        List<HoaDon> hoadon = hoaDonRepo.allHoaDonCho();
        model.addAttribute("hoadon", hoadon);

        // Lấy danh sách sản phẩm chi tiết
        List<SanPhamChiTiet> sanphamct = sanPhamChiTietRepo.findAllSP();
        model.addAttribute("sanphamct", sanphamct);

        LocalDate today = LocalDate.now();
        List<Voucher> todayVoucher = voucherRepo.findValidVouchers(today);
        model.addAttribute("todayVoucher", todayVoucher);

        // Lấy danh sách chi tiết hóa đơn
        List<HoaDonChiTiet> hoadonct = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);
        model.addAttribute("hoadonct", hoadonct);

        model.addAttribute("idHoaDon", idHoaDon);

        HoaDon hoadonNew = hoaDonRepo.findByIdHD(idHoaDon);
        model.addAttribute("maHoaDon", hoadonNew.getMa_hd());

        List<KhachHang> khachHang = khachHangRepository.findAll();
        model.addAttribute("khachHang", khachHang);

        // Lấy tổng tiền
        double tongTien = hoadonct.stream()
                .mapToDouble(hoaDonChiTiet -> hoaDonChiTiet.getThanh_tien())
                .sum();
        model.addAttribute("tongTien", tongTien);


        // Lấy tên khách hàng từ hóa đơn
        KhachHang khachHangg = hoadonNew.getKhachHang();
        if (khachHangg == null) {
            khachHangg = khachHangRepository.findByIdKH(19); // Khách lẻ ID = 19
            if (khachHangg != null) {
                hoadonNew.setKhachHang(khachHangg);
                hoaDonRepo.save(hoadonNew); // Lưu lại hóa đơn
            }
        }
        String tenKhachHang = (khachHangg != null) ? khachHangg.getTenKhachHang() : "Khách lẻ";
        model.addAttribute("khachHangg", khachHangg);
        model.addAttribute("tenKhachHang", tenKhachHang);

        return "ban-hang/sell";
    }

    @PostMapping("/add")
    public String taoHoaDon(Model model, RedirectAttributes redirectAttributes, HttpSession session) {
        String email = (String) session.getAttribute("userEmail");
        if (email == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "Vui lòng đăng nhập trước khi tạo hóa đơn.");
            return "redirect:/dang-nhap/login";
        }

        NhanVien nhanVien = nhanVienRepo.findByEmail(email);
        if (nhanVien == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "Không tìm thấy nhân viên với email: " + email);
            return "redirect:/dang-nhap/login";
        }

        // Kiểm tra số lượng hóa đơn chờ
        List<HoaDon> soLuongHoaDon = hoaDonRepo.allHoaDonCho();
        if (soLuongHoaDon.size() >= 5) {
            redirectAttributes.addFlashAttribute("errorMessage", "Tối đa 5 hóa đơn chờ thanh toán.");
            return "redirect:/ban-hang/ban-hang";
        }

        // Tạo mới hóa đơn
        HoaDon hoaDon = new HoaDon();
        TrangThaiDonHang trangThaiDonHang = new TrangThaiDonHang();
        trangThaiDonHang.setId_trang_thai_don_hang(1);

        hoaDon.setMa_hd(taoMaHoaDon());
        hoaDon.setId_thanh_toan(2);
        hoaDon.setId_loai_hoa_don(1);
        hoaDon.setTong_tien(0.0);
        hoaDon.setDiachi("...");
        hoaDon.setEmail("...");
        hoaDon.setSdt("...");
        hoaDon.setNgay_tao(Date.valueOf(LocalDate.now()));
        hoaDon.setTrangThai(0);
        hoaDon.setTrangThaiDonHang(trangThaiDonHang);

        // Gán nhân viên vào hóa đơn
        hoaDon.setNhanVien(nhanVien); // Gán đối tượng NhanVien vào hóa đơn

        KhachHang khachLe = khachHangRepository.findByIdKH(19);
        if (khachLe != null) {
            hoaDon.setKhachHang(khachLe);
        }
        // Lưu hóa đơn
        HoaDon hoadonNew = hoaDonRepo.save(hoaDon);

        model.addAttribute("hoadonNew", hoadonNew);
        return "redirect:/ban-hang/ban-hang";
    }


    @PostMapping("/add-khach-hang")
    public String addKhachHang(
            @RequestParam Integer idHoaDon,
            @RequestParam(required = false) Integer idKhachHang,
            Model model) {
        HoaDon hoaDon = hoaDonRepo.findByIdHD(idHoaDon);

        if (hoaDon == null) {
            return "error"; // Có thể trả về trang lỗi nếu hóa đơn không tồn tại
        }

        KhachHang khachHang;

        if (idKhachHang != null) {
            khachHang = khachHangRepository.findByIdKH(idKhachHang);
        } else {
            khachHang = null;
        }

        if (khachHang == null) {
            // Tạo khách hàng mặc định là "khách lẻ"
            khachHang = new KhachHang();
            khachHang.setMaKhachHang("KHLE");
            khachHang.setTenKhachHang("Khách Lẻ");
            khachHang.setTrangThai(1); // Giá trị trạng thái mặc định, tùy ý
        }

        hoaDon.setKhachHang(khachHang);

        HoaDon hoadonNew = hoaDonRepo.save(hoaDon);

        model.addAttribute("hoadonNew", hoadonNew);

        return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
    }

    @PostMapping("/add-khach-hang-le")
    public String addKhachHangLe(
            @RequestParam Integer idHoaDon,
            @RequestParam(required = false) Integer idKhachHang,
            Model model) {
        HoaDon hoaDon = hoaDonRepo.findByIdHD(idHoaDon);

        if (hoaDon == null) {
            return "error"; // Có thể trả về trang lỗi nếu hóa đơn không tồn tại
        }

        hoaDon.setKhachHang(khachHangRepository.findByIdKH(19));

        HoaDon hoadonNew = hoaDonRepo.save(hoaDon);

        model.addAttribute("hoadonNew", hoadonNew);

        return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
    }
    @GetMapping("/download-hoa-don")
    public void downloadHoaDon(
            @RequestParam Integer idHoaDon,
            HttpServletResponse response
    ) throws Exception {

        HoaDon hoaDon = hoaDonRepo.findByIdHD(idHoaDon);
        if (hoaDon == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy hóa đơn");
            return;
        }

        byte[] pdfBytes = generateInvoicePDF(hoaDon);

        response.setContentType("application/pdf");
        response.setHeader(
                "Content-Disposition",
                "attachment; filename=hoa_don_" + hoaDon.getMa_hd() + ".pdf"
        );
        response.setContentLength(pdfBytes.length);

        response.getOutputStream().write(pdfBytes);
        response.getOutputStream().flush();
    }


    @PostMapping("/xac-nhan-mua-hang")
    public String xacNhanMuaHang(
            @RequestParam Integer idHoaDon,
            @RequestParam Double tongTien,
            @RequestParam Double phiVanChuyen,
            @RequestParam Boolean isShippingSelected,
            @RequestParam(required = false) String diaChi,
            @RequestParam(required = false) String email,
            @RequestParam(required = false) String sdt,
            @RequestParam(required = false) String thanhPho,
            @RequestParam(required = false) String tenNguoiNhan,
            @RequestParam Integer voucher,
            @RequestParam(required = false) String ghiChu,
            RedirectAttributes redirectAttributes) throws DocumentException, IOException {

        HoaDon hoaDon = hoaDonRepo.findByIdHD(idHoaDon);
        if (hoaDon == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "Không tìm thấy hóa đơn!");
            return "redirect:/ban-hang/ban-hang";
        }

        // ✅ VALIDATION 1: Kiểm tra có sản phẩm trong hóa đơn
        List<HoaDonChiTiet> chiTietList = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);
        if (chiTietList == null || chiTietList.isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMessage", "Vui lòng thêm ít nhất 1 sản phẩm vào hóa đơn!");
            return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
        }

        // ✅ VALIDATION 3: Kiểm tra tổng tiền > 0
        if (tongTien == null || tongTien <= 0) {
            redirectAttributes.addFlashAttribute("errorMessage", "Tổng tiền không hợp lệ!");
            return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
        }

        // ✅ VALIDATION 4: Nếu chọn giao hàng, kiểm tra đầy đủ thông tin
        if (isShippingSelected) {
            StringBuilder errors = new StringBuilder();

            if (tenNguoiNhan == null || tenNguoiNhan.trim().isEmpty()) {
                errors.append("Tên người nhận không được để trống. ");
            }

            if (sdt == null || sdt.trim().isEmpty()) {
                errors.append("Số điện thoại không được để trống. ");
            } else if (!sdt.matches("^0\\d{9}$")) {
                errors.append("Số điện thoại không hợp lệ (phải có 10 số và bắt đầu bằng 0). ");
            }

            if (email == null || email.trim().isEmpty()) {
                errors.append("Email không được để trống. ");
            } else if (!email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
                errors.append("Email không hợp lệ. ");
            }

            if (thanhPho == null || thanhPho.trim().isEmpty()) {
                errors.append("Vui lòng chọn Tỉnh/Thành phố. ");
            }

            if (diaChi == null || diaChi.trim().isEmpty()) {
                errors.append("Địa chỉ cụ thể không được để trống. ");
            }

            if (errors.length() > 0) {
                redirectAttributes.addFlashAttribute("errorMessage", errors.toString());
                return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
            }
        }

        // Tiếp tục xử lý thanh toán như cũ...
        TrangThaiDonHang trangThaiDonHang = new TrangThaiDonHang();
        if (!isShippingSelected) {
            trangThaiDonHang.setId_trang_thai_don_hang(5);
        } else {
            trangThaiDonHang.setId_trang_thai_don_hang(2);
        }

        hoaDon.setDiachi(diaChi != null ? diaChi : "...");
        hoaDon.setEmail(email != null ? email : "...");
        hoaDon.setSdt(sdt != null ? sdt : "...");
        hoaDon.setId_thanh_toan(1);
        hoaDon.setTrangThaiDonHang(trangThaiDonHang);
        hoaDon.setThanh_pho(thanhPho);

        if (voucher != null && voucher != 0) {
            Voucher vc = voucherRepo.findById(voucher).orElse(null);
            hoaDon.setVoucher(vc);
            if (vc != null) {
                vc.setSo_luong(vc.getSo_luong() - 1);
                voucherRepo.save(vc);
            }
        } else {
            hoaDon.setVoucher(null);
        }

        hoaDon.setTen_nguoi_nhan(tenNguoiNhan != null ? tenNguoiNhan : "");
        if (isShippingSelected) {
            hoaDon.setPhi_van_chuyen(phiVanChuyen);
            hoaDon.setTong_tien(tongTien);
        } else {
            hoaDon.setPhi_van_chuyen(0.0);
            hoaDon.setTong_tien(tongTien);
        }
        hoaDon.setGhi_chu(ghiChu != null ? ghiChu : "");
        hoaDonRepo.save(hoaDon);

        redirectAttributes.addFlashAttribute("successMessage", "Thanh toán thành công!");
        redirectAttributes.addFlashAttribute("hoaDonId", hoaDon.getId_hoa_don());
        return "redirect:/ban-hang/ban-hang";
    }

    //  PDF
    private byte[] generateInvoicePDF(HoaDon hoaDon) throws DocumentException, IOException {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        Document document = new Document();
        PdfWriter.getInstance(document, baos);

        document.open();

        // Sử dụng BaseFont cho tiếng Việt
        BaseFont bf = BaseFont.createFont(
                "c:/windows/fonts/arial.ttf",
                BaseFont.IDENTITY_H,
                BaseFont.EMBEDDED
        );

        // Định nghĩa các font sử dụng
        Font titleFont = new Font(bf, 18, Font.BOLD);
        Font normalFont = new Font(bf, 12, Font.NORMAL);
        Font boldFont = new Font(bf, 12, Font.BOLD);
        Font headerFont = new Font(bf, 11, Font.BOLD);
        Font smallFont = new Font(bf, 10, Font.NORMAL);
        Font italicFont = new Font(bf, 10, Font.ITALIC);

        // Tiêu đề
        Paragraph title = new Paragraph("HÓA ĐƠN BÁN HÀNG TẠI QUẦY", titleFont);
        title.setAlignment(Element.ALIGN_CENTER);
        title.setSpacingAfter(20);
        document.add(title);

        // Thông tin cửa hàng
        Paragraph shopInfo = new Paragraph();
        shopInfo.add(new Chunk("Omen Shop\n", new Font(bf, 12, Font.BOLD)));
        shopInfo.add(new Chunk("Địa chỉ: Phờ Bò Poly tếch líc\n", smallFont));
        shopInfo.add(new Chunk("Điện thoại: 0909 999 999\n", smallFont));
        shopInfo.add(new Chunk("Email: OmenShop.shop@gmail.com\n", smallFont));
        shopInfo.setAlignment(Element.ALIGN_CENTER);
        shopInfo.setSpacingAfter(20);
        document.add(shopInfo);

        // Đường kẻ ngang
        document.add(new Chunk("\n"));
        document.add(new LineSeparator());
        document.add(new Chunk("\n"));

        // Thông tin hóa đơn
        PdfPTable infoTable = new PdfPTable(2);
        infoTable.setWidthPercentage(100);
        infoTable.setSpacingBefore(10f);
        infoTable.setSpacingAfter(10f);

        float[] columnWidths = {1, 3};
        infoTable.setWidths(columnWidths);

        // Mã hóa đơn
        infoTable.addCell(new PdfPCell(new Phrase("Mã hóa đơn:", boldFont)));
        infoTable.addCell(new PdfPCell(new Phrase(hoaDon.getMa_hd(), normalFont)));

        // Ngày tạo
        infoTable.addCell(new PdfPCell(new Phrase("Ngày tạo:", boldFont)));
        infoTable.addCell(new PdfPCell(new Phrase(
                formatDate(hoaDon.getNgay_tao()),
                normalFont
        )));

        // Khách hàng
        infoTable.addCell(new PdfPCell(new Phrase("Khách hàng:", boldFont)));
        String tenKhachHang = hoaDon.getKhachHang() != null ?
                hoaDon.getKhachHang().getTenKhachHang() :
                (hoaDon.getTen_nguoi_nhan() != null ? hoaDon.getTen_nguoi_nhan() : "Khách lẻ");
        infoTable.addCell(new PdfPCell(new Phrase(tenKhachHang, normalFont)));

        // SĐT
        infoTable.addCell(new PdfPCell(new Phrase("Số điện thoại:", boldFont)));

        String soDienThoai = "";
        if (hoaDon.getKhachHang() != null && hoaDon.getKhachHang().getSdt() != null) {
            soDienThoai = hoaDon.getKhachHang().getSdt();
        }

        else if (hoaDon.getSdt() != null && !hoaDon.getSdt().trim().isEmpty()) {
            soDienThoai = hoaDon.getSdt();
        }
        // Nếu không có
        else {
            soDienThoai = "Thanh toán tại quầy";
        }

        //  nếu số điện thoại rỗng
        if (soDienThoai.trim().isEmpty()) {
            soDienThoai = "Thanh toán tại quầy";
        }

        infoTable.addCell(new PdfPCell(new Phrase(soDienThoai, normalFont)));

        // Loại thanh toán
        infoTable.addCell(new PdfPCell(new Phrase("Loại thanh toán:", boldFont)));
        infoTable.addCell(new PdfPCell(new Phrase(
                "Tại quầy",
                normalFont
        )));

        document.add(infoTable);

        // Danh sách sản phẩm
        document.add(new Chunk("\n"));
        Paragraph productTitle = new Paragraph("CHI TIẾT SẢN PHẨM", boldFont);
        productTitle.setSpacingAfter(10);
        document.add(productTitle);

        PdfPTable table = new PdfPTable(5);
        table.setWidthPercentage(100);
        table.setSpacingBefore(10f);
        table.setSpacingAfter(20f);

        // Đặt độ rộng cột
        float[] colWidths = {3, 1, 2, 2, 2};
        table.setWidths(colWidths);

        // Tiêu đề bảng
        table.addCell(new PdfPCell(new Phrase("Tên sản phẩm", headerFont)));
        table.addCell(new PdfPCell(new Phrase("SL", headerFont)));
        table.addCell(new PdfPCell(new Phrase("Đơn giá", headerFont)));
        table.addCell(new PdfPCell(new Phrase("Thành tiền", headerFont)));
        table.addCell(new PdfPCell(new Phrase("Ghi chú", headerFont)));

        // Lấy chi tiết hóa đơn
        List<HoaDonChiTiet> chiTietList = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(hoaDon.getId_hoa_don());

        double tongTienHang = 0;
        for (HoaDonChiTiet ct : chiTietList) {
            // Tên sản phẩm
            String tenSP = "Sản phẩm không xác định";
            if (ct.getSanPhamChiTiet() != null && ct.getSanPhamChiTiet().getSanPham() != null) {
                tenSP = ct.getSanPhamChiTiet().getSanPham().getTen();
            }
            table.addCell(new PdfPCell(new Phrase(tenSP, normalFont)));

            // Số lượng
            table.addCell(new PdfPCell(new Phrase(
                    String.valueOf(ct.getSoluong()),
                    normalFont
            )));

            // Đơn giá
            String donGia = formatCurrency(ct.getDon_gia());
            table.addCell(new PdfPCell(new Phrase(donGia, normalFont)));

            // Thành tiền
            double thanhTien = ct.getThanh_tien() != null ? ct.getThanh_tien() :
                    (ct.getDon_gia() != null ? ct.getDon_gia() * ct.getSoluong() : 0);
            String thanhTienStr = formatCurrency(thanhTien);
            table.addCell(new PdfPCell(new Phrase(thanhTienStr, normalFont)));

            // Ghi chú
            table.addCell(new PdfPCell(new Phrase("", normalFont)));

            tongTienHang += thanhTien;
        }

        document.add(table);

        // Tổng tiền
        PdfPTable totalTable = new PdfPTable(2);
        totalTable.setWidthPercentage(50);
        totalTable.setHorizontalAlignment(Element.ALIGN_RIGHT);
        totalTable.setSpacingBefore(10f);

        // Tổng tiền hàng
        totalTable.addCell(new PdfPCell(new Phrase("Tổng tiền hàng:", boldFont)));
        totalTable.addCell(new PdfPCell(new Phrase(
                formatCurrency(tongTienHang),
                normalFont
        )));

        // Phí vận chuyển
        double phiVanChuyen = hoaDon.getPhi_van_chuyen() != null ? hoaDon.getPhi_van_chuyen() : 0;
        if (phiVanChuyen > 0) {
            totalTable.addCell(new PdfPCell(new Phrase("Phí vận chuyển:", boldFont)));
            totalTable.addCell(new PdfPCell(new Phrase(
                    formatCurrency(phiVanChuyen),
                    normalFont
            )));
        }

        // Voucher giảm giá
        double giamGia = 0;
        if (hoaDon.getVoucher() != null && hoaDon.getVoucher().getGia_tri() != null) {
            giamGia = hoaDon.getVoucher().getGia_tri();
        }
        totalTable.addCell(new PdfPCell(new Phrase("Giảm giá:", boldFont)));
        totalTable.addCell(new PdfPCell(new Phrase(
                formatCurrency(giamGia),
                normalFont
        )));

        // Tổng thanh toán
        Font totalFont = new Font(bf, 13, Font.BOLD);
        double tongThanhToan = hoaDon.getTong_tien() != null ? hoaDon.getTong_tien() :
                (tongTienHang + phiVanChuyen - giamGia);

        totalTable.addCell(new PdfPCell(new Phrase("TỔNG THANH TOÁN:", totalFont)));
        totalTable.addCell(new PdfPCell(new Phrase(
                formatCurrency(tongThanhToan),
                totalFont
        )));

        document.add(totalTable);

        // Chân trang
        document.add(new Chunk("\n\n"));
        Paragraph footer = new Paragraph(
                "Cảm ơn quý khách đã mua hàng!\n" +
                        "Hóa đơn này có giá trị thanh toán và bảo hành theo quy định của cửa hàng.\n" +
                        "(Hóa đơn thanh toán tại quầy)",
                italicFont
        );
        footer.setAlignment(Element.ALIGN_CENTER);
        document.add(footer);

        document.close();

        return baos.toByteArray();
    }

    // Phương thức format tiền tệ
    private String formatCurrency(Double amount) {
        if (amount == null) return "0 đ";
        DecimalFormat formatter = new DecimalFormat("#,##0");
        return formatter.format(amount) + " đ";
    }

    // Phương thức format ngày tháng
    private String formatDate(java.util.Date date) {
        if (date == null) return "";
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        return sdf.format(date);
    }

    @PostMapping("/xoa-cthd")
    public String xoaChiTietHoaDon(@RequestParam Integer idHoaDonChiTiet,
                                   @RequestParam Integer idHoaDon,
                                   @RequestParam Integer idSanPhamCT,
                                   Model model) {


        // Tìm chi tiết hóa đơn theo id
        HoaDonChiTiet hoaDonChiTiet = hoaDonChiTietRepo.findById(idHoaDonChiTiet).orElse(null);

        SanPhamChiTiet sanPhamct = sanPhamChiTietRepo.findById(idSanPhamCT).orElse(null);
        sanPhamct.setSo_luong_ton(sanPhamct.getSo_luong_ton() + hoaDonChiTiet.getSoluong());
        if (hoaDonChiTiet != null) {
            // Xóa chi tiết hóa đơn
            hoaDonChiTietRepo.delete(hoaDonChiTiet);
        }

        // Lấy danh sách hóa đơn
        List<HoaDon> hoadon = hoaDonRepo.allHoaDonCho();
        model.addAttribute("hoadon", hoadon);

        // Lấy danh sách sản phẩm chi tiết
        List<SanPhamChiTiet> sanphamct = sanPhamChiTietRepo.findAllSP();
        model.addAttribute("sanphamct", sanphamct);

        List<KhachHang> khachHang = khachHangRepository.findAll();
        model.addAttribute("khachHang", khachHang);

        // Chuyển hướng về trang chi tiết hóa đơn sau khi xóa thành công
        return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
    }

    @GetMapping("/san-pham/page")
    @ResponseBody
    public Map<String, Object> getSanPhamPage( HttpServletRequest request,
                                               @RequestParam(defaultValue = "0") int page,
                                               @RequestParam(defaultValue = "10") int size) {

        Pageable pageable = PageRequest.of(page, size);
        Page<SanPhamChiTiet> sanPhamPage = sanPhamChiTietRepo.findAllAvailable(pageable);

        Map<String, Object> response = new HashMap<>();
        response.put("content", sanPhamPage.getContent());
        response.put("currentPage", sanPhamPage.getNumber());
        response.put("totalPages", sanPhamPage.getTotalPages());
        response.put("totalElements", sanPhamPage.getTotalElements());

        System.out.println("Returning page: " + sanPhamPage.getNumber()); // Debug log
        return response;
    }

    @PostMapping("/them-san-pham-ajax")
    @ResponseBody
    public Map<String, Object> themSanPhamAjax(
            @RequestParam Integer idSanPhamCT,
            @RequestParam Integer idHoaDon) {

        System.out.println("idSanPhamCT: " + idSanPhamCT); // Debug log
        System.out.println("idHoaDon: " + idHoaDon); // Debug log

        Map<String, Object> response = new HashMap<>();

        try {
            List<HoaDonChiTiet> hoadonct = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);
            SanPhamChiTiet sanPhamct = sanPhamChiTietRepo.findById(idSanPhamCT).orElse(null);

            if (sanPhamct == null) {
                response.put("success", false);
                response.put("message", "Không tìm thấy sản phẩm");
                return response;
            }

            if (sanPhamct.getSo_luong_ton() <= 0) {
                response.put("success", false);
                response.put("message", "Sản phẩm đã hết hàng");
                return response;
            }

            HoaDonChiTiet existingHoaDonChiTiet = hoadonct.stream()
                    .filter(ct -> ct.getSanPhamChiTiet().getId_san_pham_ct().equals(idSanPhamCT))
                    .findFirst()
                    .orElse(null);

            if (existingHoaDonChiTiet != null) {
                existingHoaDonChiTiet.setSoluong(existingHoaDonChiTiet.getSoluong() + 1);
                sanPhamct.setSo_luong_ton(sanPhamct.getSo_luong_ton() - 1);
                existingHoaDonChiTiet.setThanh_tien(
                        existingHoaDonChiTiet.getSoluong() * existingHoaDonChiTiet.getDon_gia()
                );
                hoaDonChiTietRepo.save(existingHoaDonChiTiet);
            } else {
                HoaDonChiTiet hoaDonChiTiet = new HoaDonChiTiet();
                hoaDonChiTiet.setMa_hdct(taoMaHoaDonChiTiet());
                hoaDonChiTiet.setSanPhamChiTiet(sanPhamct);
                hoaDonChiTiet.setId_hoa_don(idHoaDon);
                hoaDonChiTiet.setSoluong(1);
                hoaDonChiTiet.setDon_gia(sanPhamct.getGia_ban());
                hoaDonChiTiet.setThanh_tien(
                        hoaDonChiTiet.getSoluong() * hoaDonChiTiet.getDon_gia()
                );
                sanPhamct.setSo_luong_ton(sanPhamct.getSo_luong_ton() - 1);
                hoaDonChiTietRepo.save(hoaDonChiTiet);
            }

            sanPhamChiTietRepo.save(sanPhamct);

            response.put("success", true);
            response.put("message", "Thêm sản phẩm thành công");

        } catch (Exception e) {
            e.printStackTrace(); // Debug log
            response.put("success", false);
            response.put("message", "Lỗi: " + e.getMessage());
        }

        return response;
    }

    @PostMapping("/them-san-pham")
    public String themSanPham(@RequestParam Integer idSanPhamCT,
                              @RequestParam Integer idHoaDon, Model model) {

        // Lấy danh sách hóa đơn
        List<HoaDon> hoadon = hoaDonRepo.allHoaDonCho();
        model.addAttribute("hoadon", hoadon);

        // Lấy danh sách sản phẩm chi tiết
        List<SanPhamChiTiet> sanphamct = sanPhamChiTietRepo.findAllSP();
        model.addAttribute("sanphamct", sanphamct);


        // Lấy chi tiết hóa đơn theo idHoaDon
        List<HoaDonChiTiet> hoadonct = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);
        model.addAttribute("hoadonct", hoadonct);

        // Tìm sản phẩm chi tiết theo id
        SanPhamChiTiet sanPhamct = sanPhamChiTietRepo.findById(idSanPhamCT).orElse(null);

        // Kiểm tra sản phẩm chi tiết đã tồn tại trong hóa đơn hay chưa
        HoaDonChiTiet existingHoaDonChiTiet = hoadonct.stream()
                .filter(ct -> ct.getSanPhamChiTiet().getId_san_pham_ct().equals(idSanPhamCT))
                .findFirst()
                .orElse(null);

        if (existingHoaDonChiTiet != null) {
            // Nếu sản phẩm đã tồn tại, tăng số lượng
            existingHoaDonChiTiet.setSoluong(existingHoaDonChiTiet.getSoluong() + 1);
            sanPhamct.setSo_luong_ton(sanPhamct.getSo_luong_ton()-1);
            existingHoaDonChiTiet.setThanh_tien(existingHoaDonChiTiet.getSoluong() * existingHoaDonChiTiet.getDon_gia());
            hoaDonChiTietRepo.save(existingHoaDonChiTiet);
        } else {
            // Nếu sản phẩm chưa tồn tại, tạo mới chi tiết hóa đơn
            HoaDonChiTiet hoaDonChiTiet = new HoaDonChiTiet();
            hoaDonChiTiet.setMa_hdct(taoMaHoaDonChiTiet()); // Tạo mã hóa đơn chi tiết mới
            hoaDonChiTiet.setSanPhamChiTiet(sanPhamct);
            hoaDonChiTiet.setId_hoa_don(idHoaDon);
            hoaDonChiTiet.setSoluong(1); // Số lượng mặc định là 1
            hoaDonChiTiet.setDon_gia(sanPhamct.getGia_ban()); // Lấy giá bán từ sản phẩm
            hoaDonChiTiet.setThanh_tien(hoaDonChiTiet.getSoluong() * hoaDonChiTiet.getDon_gia());
            sanPhamct.setSo_luong_ton(sanPhamct.getSo_luong_ton()-1);
            // Lưu chi tiết hóa đơn vào cơ sở dữ liệu
            hoaDonChiTietRepo.save(hoaDonChiTiet);
        }

        // Tính tổng tiền
        double tongTien = hoadonct.stream()
                .mapToDouble(hoaDonChiTiet -> hoaDonChiTiet.getThanh_tien())
                .sum();

        // Gửi tổng tiền vào model để hiển thị
        model.addAttribute("tongTien", tongTien);
        System.out.println("Tổng Tiền: " + tongTien);

        // Chuyển hướng về trang danh sách hóa đơn chi tiết với idHoaDon
        return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
    }


    @GetMapping("/hoa-don/tim-kiem-khach-hang")
    public String timKiemKhachHang(@RequestParam(value = "sdt", required = false) String sdt,
                                   @RequestParam(value = "idHoaDon", required = false) Integer idHoaDon,
                                   @RequestParam(defaultValue = "0") int page,
                                   @RequestParam(defaultValue = "5") int size,
                                   @RequestParam(value = "modal", defaultValue = "false") boolean modal,
                                   Model model) {

        Pageable pageable = PageRequest.of(page, size);

        if (sdt != null && !sdt.trim().isEmpty()) {
            Page<KhachHang> khachHangPage = khachHangRepository.findBySdtContaining(sdt, pageable);

            if (khachHangPage.isEmpty()) {
                model.addAttribute("errorMessages", "Số điện thoại không tồn tại");
                model.addAttribute("khachHangList", new ArrayList<KhachHang>());
            } else {
                model.addAttribute("khachHangList", khachHangPage.getContent());
                model.addAttribute("totalPages", khachHangPage.getTotalPages());
                model.addAttribute("currentPage", khachHangPage.getNumber());
                model.addAttribute("totalItems", khachHangPage.getTotalElements());
            }
        } else {
            // Lấy tất cả khách hàng với phân trang
            Page<KhachHang> khachHangPage = khachHangRepository.findAll(pageable);
            model.addAttribute("khachHangList", khachHangPage.getContent());
            model.addAttribute("totalPages", khachHangPage.getTotalPages());
            model.addAttribute("currentPage", khachHangPage.getNumber());
            model.addAttribute("totalItems", khachHangPage.getTotalElements());
        }

        // Các thông tin khác
        List<HoaDon> hoadon = hoaDonRepo.allHoaDonCho();
        model.addAttribute("hoadon", hoadon);
        model.addAttribute("idHoaDon", idHoaDon);
        model.addAttribute("sdt", sdt);
        model.addAttribute("showModal", modal); // Chỉ mở modal khi có modal=true
        model.addAttribute("pageSize", size);

        return "ban-hang/sell";
    }



//    @GetMapping("/hoa-don/tim-kiem-khach-hang")
//    @ResponseBody
//    public ResponseEntity<KhachHang> timKiemKhachHang(@RequestParam String sdt) {
//        KhachHang khachHang = khachHangRepository.findBySdt(sdt);
//        if (khachHang == null) {
//            return ResponseEntity.status(HttpStatus.NOT_FOUND).build();
//        }
//        return ResponseEntity.ok(khachHang);
//    }


    //    @GetMapping("/tim-kiem-khach-hang")
//    public String timKiemKhachHang(@RequestParam(value = "idHoaDon", required = false) Integer idHoaDon,
//                                   @RequestParam(value = "sdt", required = false) String sdt, Model model) {
//        List<KhachHang> khachHang;
//
//        if (sdt != null && !sdt.isEmpty()) {
//            khachHang = khachHangRepository.findBySdt(sdt);  // Tìm kiếm theo số điện thoại
//            model.addAttribute("khachHang", khachHang);
//            System.out.println("khachHang"+khachHang);
//        } else {
//            khachHang = null;
//            System.out.println("ko");// Không tìm kiếm, hiển thị tất cả
//        }
////
////        model.addAttribute("khachHang", khachHangs);  // Gửi danh sách khách hàng đến JSP
//
//        // Nếu idHoaDon null, trả về trang mặc định
//        if (sdt == null) {
//            return null;
//        }
//        return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
//    }
    @PostMapping("/tang-so-luong")
    public String tangSoLuong(@RequestParam Integer idSanPhamCT,
                              @RequestParam Integer idHoaDon,
                              RedirectAttributes redirectAttributes,
                              HttpServletRequest request) {

        try {
            // Lấy sản phẩm chi tiết để kiểm tra tồn kho
            SanPhamChiTiet sanPhamct = sanPhamChiTietRepo.findById(idSanPhamCT).orElse(null);
            if (sanPhamct == null) {
                redirectAttributes.addFlashAttribute("error", "Sản phẩm không tồn tại");
                return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
            }

            if (sanPhamct.getSo_luong_ton() <= 0) {
                redirectAttributes.addFlashAttribute("error", "Đã hết hàng trong kho");
                return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
            }

            // Lấy danh sách chi tiết hóa đơn theo idHoaDon
            List<HoaDonChiTiet> hoadonct = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);

            // Tìm sản phẩm chi tiết theo idSanPhamCT trong hóa đơn
            HoaDonChiTiet existingHoaDonChiTiet = hoadonct.stream()
                    .filter(ct -> ct.getSanPhamChiTiet().getId_san_pham_ct().equals(idSanPhamCT))
                    .findFirst()
                    .orElse(null);

            if (existingHoaDonChiTiet != null) {
                // Giảm số lượng tồn kho
                sanPhamct.setSo_luong_ton(sanPhamct.getSo_luong_ton() - 1);
                sanPhamChiTietRepo.save(sanPhamct);

                // Tăng số lượng sản phẩm
                int soLuongMoi = existingHoaDonChiTiet.getSoluong() + 1;
                existingHoaDonChiTiet.setSoluong(soLuongMoi);

                // Cập nhật thành tiền
                double thanhTienMoi = soLuongMoi * existingHoaDonChiTiet.getDon_gia();
                existingHoaDonChiTiet.setThanh_tien(thanhTienMoi);

                // Lưu lại thay đổi
                hoaDonChiTietRepo.save(existingHoaDonChiTiet);

                redirectAttributes.addFlashAttribute("success", "Đã tăng số lượng");
            } else {
                redirectAttributes.addFlashAttribute("error", "Không tìm thấy sản phẩm trong hóa đơn");
            }

        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("error", "Lỗi khi tăng số lượng: " + e.getMessage());
        }

        return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
    }

    @PostMapping("/huy-hd")
    public String huyHoaDon(@RequestParam Integer idHoaDon, Model model) {

        TrangThaiDonHang trangThaiDonHang = new TrangThaiDonHang();
        trangThaiDonHang.setId_trang_thai_don_hang(6);

        HoaDon hoaDon = hoaDonRepo.findByIdHD(idHoaDon);
        hoaDon.setTrangThaiDonHang(trangThaiDonHang);
        // Tìm chi tiết hóa đơn theo id
        List<HoaDonChiTiet> hoaDonChiTiet = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);

        if(!hoaDonChiTiet.isEmpty()){
            for (HoaDonChiTiet hdct : hoaDonChiTiet){
                Integer idSanPhamCT = hdct.getSanPhamChiTiet().getId_san_pham_ct();

                SanPhamChiTiet sanPhamct = sanPhamChiTietRepo.findById(idSanPhamCT).orElse(null);
                if(sanPhamct != null){
                    sanPhamct.setSo_luong_ton(sanPhamct.getSo_luong_ton() + hdct.getSoluong());
                }
                sanPhamChiTietRepo.save(sanPhamct);
                hoaDonChiTietRepo.delete(hdct);
            }
        }

        hoaDonRepo.delete(hoaDon);


        return "redirect:/ban-hang/ban-hang";
    }


    @PostMapping("/giam-so-luong")
    public String giamSoLuong(@RequestParam Integer idSanPhamCT,
                              @RequestParam Integer idHoaDon,
                              RedirectAttributes redirectAttributes,
                              HttpServletRequest request) {

        try {
            // Lấy sản phẩm chi tiết
            SanPhamChiTiet sanPhamct = sanPhamChiTietRepo.findById(idSanPhamCT).orElse(null);
            if (sanPhamct == null) {
                redirectAttributes.addFlashAttribute("error", "Sản phẩm không tồn tại");
                return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
            }

            // Lấy danh sách chi tiết hóa đơn theo idHoaDon
            List<HoaDonChiTiet> hoadonct = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);

            // Tìm sản phẩm chi tiết theo idSanPhamCT trong hóa đơn
            HoaDonChiTiet existingHoaDonChiTiet = hoadonct.stream()
                    .filter(ct -> ct.getSanPhamChiTiet().getId_san_pham_ct().equals(idSanPhamCT))
                    .findFirst()
                    .orElse(null);

            if (existingHoaDonChiTiet != null) {
                // Kiểm tra nếu số lượng > 1 mới cho giảm
                if (existingHoaDonChiTiet.getSoluong() > 1) {
                    // Tăng số lượng tồn kho
                    sanPhamct.setSo_luong_ton(sanPhamct.getSo_luong_ton() + 1);
                    sanPhamChiTietRepo.save(sanPhamct);

                    // Giảm số lượng sản phẩm
                    int soLuongMoi = existingHoaDonChiTiet.getSoluong() - 1;
                    existingHoaDonChiTiet.setSoluong(soLuongMoi);

                    // Cập nhật thành tiền
                    double thanhTienMoi = soLuongMoi * existingHoaDonChiTiet.getDon_gia();
                    existingHoaDonChiTiet.setThanh_tien(thanhTienMoi);

                    // Lưu lại thay đổi
                    hoaDonChiTietRepo.save(existingHoaDonChiTiet);

                    redirectAttributes.addFlashAttribute("success", "Đã giảm số lượng");
                } else {
                    redirectAttributes.addFlashAttribute("error", "Số lượng không thể nhỏ hơn 1");
                }
            } else {
                redirectAttributes.addFlashAttribute("error", "Không tìm thấy sản phẩm trong hóa đơn");
            }

        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("error", "Lỗi khi giảm số lượng: " + e.getMessage());
        }

        return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
    }


    @GetMapping("/san-pham-chi-tiet-qr")
    @ResponseBody
    public List<SanPhamChiTiet> getSanPhamChiTiet(@RequestParam("maSanPham") String maSanPham) {
        return sanPhamChiTietRepo.findBySanPhamIdd(maSanPham);
    }


    public String taoMaHoaDon() {
        String prefix = "HD";
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        return prefix + timestamp; // Ví dụ: HD20241115123045
    }

    public String taoMaHoaDonChiTiet() {
        String prefix = "HDCT";
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
        return prefix + timestamp; // Ví dụ: HD20241115123045
    }

    @PostMapping("/cap-nhat-so-luong")
    public String capNhatSoLuong(@RequestParam Integer idSanPhamCT,
                                 @RequestParam Integer idHoaDon,
                                 @RequestParam Integer soLuongMoi,
                                 RedirectAttributes redirectAttributes,
                                 HttpServletRequest request) {

        try {

            if (soLuongMoi == null || soLuongMoi <= 0) {
                redirectAttributes.addFlashAttribute("error", "Số lượng phải lớn hơn 0");
                return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
            }

            // Lấy sản phẩm chi tiết
            SanPhamChiTiet sanPhamct = sanPhamChiTietRepo.findById(idSanPhamCT).orElse(null);
            if (sanPhamct == null) {
                redirectAttributes.addFlashAttribute("error", "Sản phẩm không tồn tại");
                return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
            }

            // Lấy danh sách chi tiết hóa đơn
            List<HoaDonChiTiet> hoadonct = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);


            HoaDonChiTiet existingHoaDonChiTiet = hoadonct.stream()
                    .filter(ct -> ct.getSanPhamChiTiet().getId_san_pham_ct().equals(idSanPhamCT))
                    .findFirst()
                    .orElse(null);

            if (existingHoaDonChiTiet != null) {
                int soLuongHienTai = existingHoaDonChiTiet.getSoluong();

                if (soLuongMoi == soLuongHienTai) {
                    return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
                }


                int soLuongThayDoi = soLuongMoi - soLuongHienTai;


                if (soLuongThayDoi > 0) {
                    if (sanPhamct.getSo_luong_ton() < soLuongThayDoi) {
                        redirectAttributes.addFlashAttribute("error",
                                "Không đủ tồn kho. Tồn kho hiện có: " + sanPhamct.getSo_luong_ton());
                        return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
                    }

                    sanPhamct.setSo_luong_ton(sanPhamct.getSo_luong_ton() - soLuongThayDoi);
                } else if (soLuongThayDoi < 0) {
                    sanPhamct.setSo_luong_ton(sanPhamct.getSo_luong_ton() + Math.abs(soLuongThayDoi));
                }

                // Lưu thay đổi số lượng tồn kho
                sanPhamChiTietRepo.save(sanPhamct);

                // Cập nhật số lượng mới
                existingHoaDonChiTiet.setSoluong(soLuongMoi);

                // Cập nhật thành tiền
                double thanhTienMoi = soLuongMoi * existingHoaDonChiTiet.getDon_gia();
                existingHoaDonChiTiet.setThanh_tien(thanhTienMoi);

                // Lưu lại thay đổi
                hoaDonChiTietRepo.save(existingHoaDonChiTiet);

                redirectAttributes.addFlashAttribute("success", "Đã cập nhật số lượng thành công");
            } else {
                redirectAttributes.addFlashAttribute("error", "Không tìm thấy sản phẩm trong hóa đơn");
            }

        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("error", "Lỗi khi cập nhật số lượng: " + e.getMessage());
        }

        return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
    }
    @GetMapping("/hoa-don/tim-kiem-san-pham")
    public String timKiemSanPham(
            @RequestParam(value = "maSanPham", required = false) String maSanPham,
            @RequestParam(value = "tenSanPham", required = false) String tenSanPham,
            @RequestParam(value = "thuongHieuId", required = false) Integer thuongHieuId,
            @RequestParam(value = "kichCoId", required = false) Integer kichCoId,
            @RequestParam(value = "mauSacId", required = false) Integer mauSacId,
            @RequestParam(value = "giaMin", defaultValue = "100000") Double giaMin,
            @RequestParam(value = "giaMax", defaultValue = "5000000") Double giaMax,
            @RequestParam(value = "idHoaDon", required = false) Integer idHoaDon,
            @RequestParam(value = "page", defaultValue = "0") int page,
            @RequestParam(value = "size", defaultValue = "5") int size,
            Model model) {

        Pageable pageable = PageRequest.of(page, size);

        if (maSanPham != null && !maSanPham.trim().isEmpty()) {
            Page<SanPhamChiTiet> sanPhamCTPage;

            if (kichCoId != null || mauSacId != null) {
                sanPhamCTPage = sanPhamChiTietRepo.findByMaSanPhamWithAllFilters(
                        maSanPham, kichCoId, mauSacId, giaMin, giaMax, pageable);
            } else {
                sanPhamCTPage = sanPhamChiTietRepo.findByMaSanPhamWithFilters(
                        maSanPham, giaMin, giaMax, pageable);
            }
            if (sanPhamCTPage.isEmpty()) {
                model.addAttribute("errorMessagesSP", "Không tìm thấy sản phẩm chi tiết phù hợp");
            }

            model.addAttribute("sanphamct", sanPhamCTPage.getContent());
            model.addAttribute("currentPage", page);
            model.addAttribute("totalPages", sanPhamCTPage.getTotalPages());
            model.addAttribute("totalItems", sanPhamCTPage.getTotalElements());
            model.addAttribute("maSanPham", maSanPham);

            List<KichCo> kichCos = kichCoRepository.findKichCosBySanPhamMa(maSanPham);
            List<MauSac> mauSacs = mauSacRepository.findMauSacsBySanPhamMa(maSanPham);
            model.addAttribute("kichCos", kichCos);
            model.addAttribute("mauSacs", mauSacs);
            model.addAttribute("kichCoId", kichCoId);
            model.addAttribute("mauSacId", mauSacId);
        } else {
            Page<SanPham> sanPhamPage ;
            if ((tenSanPham != null && !tenSanPham.trim().isEmpty()) || thuongHieuId != null) {
                sanPhamPage = sanPhamRepository.findByFilters(
                        tenSanPham != null ? tenSanPham.trim() : null,
                        thuongHieuId,
                        giaMin,
                        giaMax,
                        pageable
                );
            } else {
                sanPhamPage = sanPhamRepository.findByGiaBanBetween(giaMin, giaMax, pageable);
            }
            if (sanPhamPage.isEmpty()) {
                model.addAttribute("errorMessagesSP", "Không tìm thấy sản phẩm phù hợp với tiêu chí tìm kiếm");
            }
            model.addAttribute("sanpham", sanPhamPage.getContent());
            model.addAttribute("currentPage", page);
            model.addAttribute("totalPages", sanPhamPage.getTotalPages());
            model.addAttribute("totalItems", sanPhamPage.getTotalElements());
//            model.addAttribute("isSearchMode", false);
            model.addAttribute("tenSanPham", tenSanPham);
            model.addAttribute("thuongHieuId", thuongHieuId);
        }

        model.addAttribute("pageSize", size);
        model.addAttribute("maSanPham", maSanPham);
        model.addAttribute("giaMin", giaMin);
        model.addAttribute("giaMax", giaMax);
        List<ThuongHieu> thuongHieus = thuongHieuRepository.findAll();
        model.addAttribute("thuongHieus", thuongHieus);
        List<HoaDon> hoadon = hoaDonRepo.allHoaDonCho();
        model.addAttribute("hoadon", hoadon);

        if (idHoaDon != null) {
            List<HoaDonChiTiet> hoadonct = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);
            model.addAttribute("hoadonct", hoadonct);
            model.addAttribute("idHoaDon", idHoaDon);

            HoaDon hoadonNew = hoaDonRepo.findByIdHD(idHoaDon);
            model.addAttribute("maHoaDon", hoadonNew.getMa_hd());

            double tongTien = hoadonct.stream()
                    .mapToDouble(HoaDonChiTiet::getThanh_tien)
                    .sum();
            model.addAttribute("tongTien", tongTien);
        }

        model.addAttribute("showModalSP", true);

        return "ban-hang/sell";
    }
    @PostMapping("/them-san-pham-qr")
    public String themSanPhamTuQR(
            @RequestParam String maSanPham,
            @RequestParam Integer idHoaDon,
            RedirectAttributes redirectAttributes) {

        System.out.println("Quét QR: " + maSanPham + " cho hóa đơn: " + idHoaDon);

        // Tìm sản phẩm theo mã
        List<SanPhamChiTiet> sanPhamCTList = sanPhamChiTietRepo.findBySanPhamIdd(maSanPham);

        if (sanPhamCTList == null || sanPhamCTList.isEmpty()) {
            redirectAttributes.addFlashAttribute("qrError", "Không tìm thấy sản phẩm với mã: " + maSanPham);
            return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
        }

        // Lấy sản phẩm đầu tiên (hoặc bạn có thể cho người dùng chọn)
        SanPhamChiTiet sanPhamCT = sanPhamCTList.get(0);

        // Kiểm tra tồn kho
        if (sanPhamCT.getSo_luong_ton() <= 0) {
            redirectAttributes.addFlashAttribute("qrError", "Sản phẩm đã hết hàng!");
            return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
        }

        // Kiểm tra sản phẩm đã có trong hóa đơn chưa
        List<HoaDonChiTiet> hoadonct = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);
        HoaDonChiTiet existingHoaDonChiTiet = hoadonct.stream()
                .filter(ct -> ct.getSanPhamChiTiet().getId_san_pham_ct().equals(sanPhamCT.getId_san_pham_ct()))
                .findFirst()
                .orElse(null);

        if (existingHoaDonChiTiet != null) {
            // Tăng số lượng nếu đã có
            existingHoaDonChiTiet.setSoluong(existingHoaDonChiTiet.getSoluong() + 1);
            sanPhamCT.setSo_luong_ton(sanPhamCT.getSo_luong_ton() - 1);
            existingHoaDonChiTiet.setThanh_tien(
                    existingHoaDonChiTiet.getSoluong() * existingHoaDonChiTiet.getDon_gia()
            );
            hoaDonChiTietRepo.save(existingHoaDonChiTiet);
        } else {
            // Thêm mới vào hóa đơn
            HoaDonChiTiet hoaDonChiTiet = new HoaDonChiTiet();
            hoaDonChiTiet.setMa_hdct(taoMaHoaDonChiTiet());
            hoaDonChiTiet.setSanPhamChiTiet(sanPhamCT);
            hoaDonChiTiet.setId_hoa_don(idHoaDon);
            hoaDonChiTiet.setSoluong(1);
            hoaDonChiTiet.setDon_gia(sanPhamCT.getGia_ban());
            hoaDonChiTiet.setThanh_tien(sanPhamCT.getGia_ban());
            sanPhamCT.setSo_luong_ton(sanPhamCT.getSo_luong_ton() - 1);
            hoaDonChiTietRepo.save(hoaDonChiTiet);
        }

        sanPhamChiTietRepo.save(sanPhamCT);

        redirectAttributes.addFlashAttribute("qrSuccess", "Đã thêm sản phẩm từ QR code!");
        return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
    }

    // show modal sp sau khi qr(Note: dang dinh chinh sua them giao dien voi logic)
    @GetMapping("/qr-san-pham")
    public String hienThiSanPhamQR(
            @RequestParam String maSanPham,
            @RequestParam Integer idHoaDon,
            Model model) {

        List<SanPhamChiTiet> sanPhamCTList = sanPhamChiTietRepo.findBySanPhamIdd(maSanPham);

        model.addAttribute("qrProducts", sanPhamCTList);
        model.addAttribute("maSanPhamQR", maSanPham);
        model.addAttribute("idHoaDon", idHoaDon);
        model.addAttribute("showQRModal", true);

        List<HoaDon> hoadon = hoaDonRepo.allHoaDonCho();
        model.addAttribute("hoadon", hoadon);

        if (idHoaDon != null) {
            List<HoaDonChiTiet> hoadonct = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);
            model.addAttribute("hoadonct", hoadonct);

            HoaDon hoadonNew = hoaDonRepo.findByIdHD(idHoaDon);
            model.addAttribute("maHoaDon", hoadonNew.getMa_hd());

            double tongTien = hoadonct.stream()
                    .mapToDouble(HoaDonChiTiet::getThanh_tien)
                    .sum();
            model.addAttribute("tongTien", tongTien);
        }

        return "ban-hang/sell";
    }

    @PostMapping("/them-khach-hang-nhanh")
    public String themKhachHangNhanh(
            @RequestParam String tenKhachHang,
            @RequestParam String email,  // Thay sdt bằng email
            @RequestParam Integer idHoaDon,
            RedirectAttributes redirectAttributes,
            Model model,
            HttpSession session) {

        try {
            System.out.println("=== THÊM KH NHANH ===");
            System.out.println("tenKhachHang: " + tenKhachHang);
            System.out.println("email: " + email);  // Thay sdt bằng email
            System.out.println("idHoaDon: " + idHoaDon);

            // Validate dữ liệu bắt buộc
            if (tenKhachHang == null || tenKhachHang.trim().isEmpty()) {
                redirectAttributes.addFlashAttribute("errorMessage", "Vui lòng nhập tên khách hàng!");
                redirectAttributes.addFlashAttribute("messageType", "error");
                redirectAttributes.addFlashAttribute("keepModalOpen", true);
                redirectAttributes.addFlashAttribute("formDataThemNhanh", Map.of(
                        "tenKhachHang", tenKhachHang != null ? tenKhachHang : "",
                        "email", email != null ? email : ""  // Thay sdt bằng email
                ));
                return "redirect:/ban-hang/hoa-don/tim-kiem-khach-hang?idHoaDon=" + idHoaDon + "&page=0&size=5&modal=true";
            }

            if (email == null || email.trim().isEmpty()) {
                redirectAttributes.addFlashAttribute("errorMessage", "Vui lòng nhập email!");
                redirectAttributes.addFlashAttribute("messageType", "error");
                redirectAttributes.addFlashAttribute("keepModalOpen", true);
                redirectAttributes.addFlashAttribute("formDataThemNhanh", Map.of(
                        "tenKhachHang", tenKhachHang != null ? tenKhachHang : "",
                        "email", email != null ? email : ""  // Thay sdt bằng email
                ));
                return "redirect:/ban-hang/hoa-don/tim-kiem-khach-hang?idHoaDon=" + idHoaDon + "&page=0&size=5&modal=true";
            }

            // Validate email
            String emailRegex = "^[A-Za-z0-9+_.-]+@(.+)$";
            if (!email.matches(emailRegex)) {
                redirectAttributes.addFlashAttribute("errorMessage", "Email không hợp lệ!");
                redirectAttributes.addFlashAttribute("messageType", "error");
                redirectAttributes.addFlashAttribute("keepModalOpen", true);
                redirectAttributes.addFlashAttribute("formDataThemNhanh", Map.of(
                        "tenKhachHang", tenKhachHang != null ? tenKhachHang : "",
                        "email", email != null ? email : ""  // Thay sdt bằng email
                ));
                return "redirect:/ban-hang/hoa-don/tim-kiem-khach-hang?idHoaDon=" + idHoaDon + "&page=0&size=5&modal=true";
            }

            // Kiểm tra email đã tồn tại
            if (khachHangRepository.existsByEmail(email)) {
                redirectAttributes.addFlashAttribute("errorMessage", "Email đã tồn tại trong hệ thống!");
                redirectAttributes.addFlashAttribute("messageType", "error");
                return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
            }

            // Tạo mã khách hàng tự động
            String maKhachHang = generateMaKhachHangFromCount();
            System.out.println("Tạo mã KH: " + maKhachHang);

            // Tạo khách hàng mới
            KhachHang khachHang = new KhachHang();
            khachHang.setMaKhachHang(maKhachHang);
            khachHang.setTenKhachHang(tenKhachHang.trim());
            khachHang.setEmail(email.trim());  // Thay sdt bằng email
            khachHang.setMatKhau("1");
            khachHang.setTrangThai(1);

            // Lưu khách hàng
            KhachHang savedKhachHang = khachHangRepository.save(khachHang);
            System.out.println("Đã lưu KH với ID: " + savedKhachHang.getId() + ", Mã: " + savedKhachHang.getMaKhachHang());

            // Tự động chọn khách hàng vào hóa đơn
            HoaDon hoaDon = hoaDonRepo.findByIdHD(idHoaDon);
            if (hoaDon != null) {
                hoaDon.setKhachHang(savedKhachHang);
                hoaDonRepo.save(hoaDon);

                // Lưu thông tin khách hàng vào session để hiển thị
                session.setAttribute("selectedKhachHangId", savedKhachHang.getId());
                session.setAttribute("selectedKhachHangTen", savedKhachHang.getTenKhachHang());
                session.setAttribute("selectedKhachHangEmail", savedKhachHang.getEmail());  // Thay sdt bằng email

                redirectAttributes.addFlashAttribute("successMessage", "Thêm khách hàng thành công!");
                redirectAttributes.addFlashAttribute("messageType", "success");

                return "redirect:/ban-hang/hoa-don?idHoaDon=" + idHoaDon;
            }

            redirectAttributes.addFlashAttribute("errorMessage", "Không tìm thấy hóa đơn!");
            redirectAttributes.addFlashAttribute("messageType", "error");
            redirectAttributes.addFlashAttribute("keepModalOpen", true);
            return "redirect:/ban-hang/hoa-don/tim-kiem-khach-hang?idHoaDon=" + idHoaDon + "&page=0&size=5&modal=true";

        } catch (Exception e) {
            System.out.println("LỖI: " + e.getMessage());
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("errorMessageThemNhanh", "Có lỗi xảy ra: " + e.getMessage());
            redirectAttributes.addFlashAttribute("messageType", "error");
            redirectAttributes.addFlashAttribute("modalError", true);

            return "redirect:/ban-hang/hoa-don/tim-kiem-khach-hang?idHoaDon=" + idHoaDon +
                    "&page=0&size=5&modal=true&errorModal=themNhanh";
        }
    }

    private String generateMaKhachHangFromCount() {
        try {
            long count = khachHangRepository.countKhachHang();
            System.out.println("Tổng số KH hiện tại: " + count);

            long nextNumber = count + 1;
            return String.format("KH%03d", nextNumber);

        } catch (Exception e) {
            System.out.println("Lỗi khi đếm KH: " + e.getMessage());
            return "KH001";
        }
    }
}
