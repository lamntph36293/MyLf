package com.example.demo.controllers;

import com.example.demo.entity.KhachHang;
import com.example.demo.entity.NhanVien;
import com.example.demo.repository.KhachHangRepository;
import com.example.demo.repository.NhanVienRepo;
import com.example.demo.service.DangNhapService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Arrays;
import java.util.List;

@Controller
@RequestMapping("/dang-nhap")
public class DangNhapController {

    @Autowired
    private DangNhapService dangNhapService;

    @Autowired
    private KhachHangRepository khachHangRepository;

    @Autowired
    private NhanVienRepo nhanVienRepo;

    @GetMapping("/dang-ki")
    public String showRegistrationForm(Model model) {
        model.addAttribute("khachHang", new KhachHang());

        List<String> tinhThanhs = Arrays.asList(
                "TP Hà Nội", "TP Huế", "Quảng Ninh",
                "Đà Nẵng", "Cần Thơ", "An Giang",
                "Cao Bằng", "Lạng Sơn", "Lai Châu",
                "Điện Biên", "Sơn La", "Thanh Hóa", "Nghệ An",
                "Hà Tĩnh", "Tuyên Quang", "Lào Cai",
                "Thái Nguyên","Phú Thọ","Bắc Ninh",
                "Hưng Yên","TP Hải Phòng","Ninh Bình",
                "Quảng Trị","TP Đà Nẵng","Quảng Ngãi",
                "Gia Lai","Khánh Hòa","Lâm Đồng",
                "Đắk Lắk","TP HCM","Đồng Nai",
                "Tây Ninh","TP Cần Thơ","Vĩnh Long",
                "Đồng Tháp","Cà Mau","An Giang"
        );
        model.addAttribute("tinhThanhs", tinhThanhs);

        return "dang-nhap/dang-ki";
    }

    @PostMapping("/dang-ki")
    public String registerUser(@ModelAttribute KhachHang khachHang,
                               Model model) {

        List<String> tinhThanhs = Arrays.asList(
                "TP Hà Nội", "TP Huế", "Quảng Ninh", "Đà Nẵng", "Cần Thơ", "An Giang",
                "Cao Bằng", "Lạng Sơn", "Lai Châu", "Điện Biên", "Sơn La", "Thanh Hóa",
                "Nghệ An", "Hà Tĩnh", "Tuyên Quang", "Lào Cai", "Thái Nguyên", "Phú Thọ",
                "Bắc Ninh", "Hưng Yên", "TP Hải Phòng", "Ninh Bình", "Quảng Trị",
                "TP Đà Nẵng", "Quảng Ngãi", "Gia Lai", "Khánh Hòa", "Lâm Đồng",
                "Đắk Lắk", "TP HCM", "Đồng Nai", "Tây Ninh", "TP Cần Thơ", "Vĩnh Long",
                "Đồng Tháp", "Cà Mau", "An Giang"
        );
        model.addAttribute("tinhThanhs", tinhThanhs);

        boolean hasError = false;

        // Kiểm tra email trùng
        if (dangNhapService.isEmailExists(khachHang.getEmail())) {
            model.addAttribute("emailError", "Email đã tồn tại. Vui lòng sử dụng email khác.");
            hasError = true;
        }

        // Kiểm tra số điện thoại trùng
        if (dangNhapService.isPhoneExists(khachHang.getSdt())) {
            model.addAttribute("sdtError", "Số điện thoại đã tồn tại. Vui lòng sử dụng số khác.");
            hasError = true;
        }

        if (hasError) {
            model.addAttribute("khachHang", khachHang);
            model.addAttribute("thongBaoThatBai", "Đăng ký thất bại! Vui lòng kiểm tra lại thông tin.");
            return "dang-nhap/dang-ki";
        }

        // Đăng ký thành công
        dangNhapService.register(khachHang);
        model.addAttribute("thongBaoThanhCong", "Đăng ký thành công! Đang chuyển hướng...");
        return "dang-nhap/dang-ki"; //  ở lại trang đăng ký
    }

    @GetMapping("/login")
    public String showLoginForm() {
        return "dang-nhap/dang-nhap";
    }

    @PostMapping("/login")
    public String loginUser(@RequestParam String email, @RequestParam String matKhau, Model model, HttpSession session, RedirectAttributes redirectAttributes) {
        if (dangNhapService.loginKH(email, matKhau)) {
            KhachHang khachHang = khachHangRepository.findByEmail(email);

            if (khachHang.getTrangThai() != 1) {
                model.addAttribute("error", "Tài khoản của bạn đã bị vô hiệu hóa, vui lòng liên hệ quản trị viên!");
                return "dang-nhap/dang-nhap";
            }
            session.setAttribute("userRole", "khachHang");
            session.setAttribute("userEmail", email);
            redirectAttributes.addFlashAttribute("successMessage",
                    "Đăng nhập thành công!");
            return "redirect:/trang-chu/trang-chu";

        } else if (dangNhapService.loginNV(email, matKhau)) {
            NhanVien nhanVien = nhanVienRepo.findByEmail(email); //code them
            if (nhanVien.getTrang_thai() != 1) {
                model.addAttribute("error",
                        "Tài khoản nhân viên đã nghỉ việc, không thể đăng nhập!");
                return "dang-nhap/dang-nhap";
            }
            session.setAttribute("userRole", "nhanVien");
            session.setAttribute("userEmail", email);
            session.setAttribute("userName", nhanVien.getTen_nv()); //code thoi

            redirectAttributes.addFlashAttribute("success",
                    "Đăng nhập thành công!");
            return "redirect:/ban-hang/ban-hang";
        } else {
            model.addAttribute("error", "Email hoặc mật khẩu không đúng");
            return "dang-nhap/dang-nhap";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session, RedirectAttributes redirectAttributes) {
        session.invalidate();
        redirectAttributes.addFlashAttribute("successMessage",
                "Đăng xuất thành công!");
        return "redirect:/trang-chu/trang-chu";
    }

    @GetMapping("/quen-mat-khau")
    public String showForgotPasswordForm() {
        return "dang-nhap/quen-mat-khau";
    }

    @PostMapping("/quen-mat-khau")
    public String sendResetLink(@RequestParam String email, RedirectAttributes redirectAttributes) {
        KhachHang khachHang = khachHangRepository.findByEmail(email);
        NhanVien nhanVien = nhanVienRepo.findByEmail(email);

        if (khachHang != null || nhanVien != null) {
            if (khachHang != null) dangNhapService.sendResetEmail(khachHang);
            else dangNhapService.sendResetEmailForNhanVien(nhanVien);

            redirectAttributes.addFlashAttribute("message", "Gửi mật khẩu thành công! Vui lòng check mail.");
        } else {
            redirectAttributes.addFlashAttribute("error", "Email không tồn tại.");
        }


        return "redirect:/dang-nhap/quen-mat-khau";
    }

}