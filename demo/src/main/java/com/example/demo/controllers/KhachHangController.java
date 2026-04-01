package com.example.demo.controllers;

import com.example.demo.entity.KhachHang;
import com.example.demo.repository.KhachHangRepository;
import com.example.demo.repository.NhanVienRepo;
import com.example.demo.service.KhachHangService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("khach-hang")
public class KhachHangController {

    @Autowired
    KhachHangRepository repo;

    @Autowired
    NhanVienRepo nvRepo;

    @Autowired
    KhachHangService khachHangService;

    @GetMapping("search")
    public String search(
            @RequestParam(value = "maKhachHang", required = false) String maKhachHang,
            @RequestParam(value = "tenKhachHang", required = false) String tenKhachHang,
            @RequestParam(value = "email", required = false) String email,
            @RequestParam(value = "sdt", required = false) String sdt,
            @RequestParam(value = "gioiTinh", required = false) String gioiTinh,
            @RequestParam(value = "trangThai", required = false) Integer trangThai,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            Model model,
            RedirectAttributes redirectAttributes) {

        Pageable pageable = PageRequest.of(page - 1, size);

        Page<KhachHang> khachHangPage = repo.searchKhachHang(
                (maKhachHang == null || maKhachHang.trim().isEmpty()) ? null : maKhachHang.trim(),
                (tenKhachHang == null || tenKhachHang.trim().isEmpty()) ? null : tenKhachHang.trim(),
                (email == null || email.trim().isEmpty()) ? null : email.trim(),
                (sdt == null || sdt.trim().isEmpty()) ? null : sdt.trim(),
                (gioiTinh == null || gioiTinh.trim().isEmpty()) ? null : gioiTinh.trim(),
                trangThai,
                pageable
        );

        if (khachHangPage.isEmpty()) {
            redirectAttributes.addFlashAttribute("warningMessage", "Không tìm thấy kết quả phù hợp!");
            return "redirect:/khach-hang/index";
        }

        model.addAttribute("data", khachHangPage.getContent());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", khachHangPage.getTotalPages());
        model.addAttribute("size", size);

        model.addAttribute("maKhachHang", maKhachHang);
        model.addAttribute("tenKhachHang", tenKhachHang);
        model.addAttribute("email", email);
        model.addAttribute("sdt", sdt);
        model.addAttribute("gioiTinh", gioiTinh);
        model.addAttribute("trangThai", trangThai);

        return "khach_hang/index";
    }

    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("khachHang", new KhachHang());
        return "khach_hang/index";
    }

    @PostMapping("/add")
    public String saveKhachHang(
            @ModelAttribute KhachHang kh,
            @RequestParam String ngaySinhStr,
            RedirectAttributes ra) {

        try {
            SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy");
            sdf.setLenient(false);
            Date ngaySinh = sdf.parse(ngaySinhStr);

            if (ngaySinh.after(new Date())) {
                ra.addFlashAttribute("errorMessage", "Ngày sinh không hợp lệ");
                return "redirect:/khach-hang/index";
            }

            if (repo.existsByEmail(kh.getEmail())) {
                ra.addFlashAttribute("errorMessage", "Email đã tồn tại");
                return "redirect:/khach-hang/index";
            }

            if (repo.existsBySdt(kh.getSdt())) {
                ra.addFlashAttribute("errorMessage", "SĐT đã tồn tại");
                return "redirect:/khach-hang/index";
            }

            kh.setNgaySinh(ngaySinh);
            kh.setTrangThai(1);

            repo.save(kh);

            ra.addFlashAttribute("successMessage", "Thêm khách hàng thành công!");
            return "redirect:/khach-hang/index";

        } catch (Exception e) {
            ra.addFlashAttribute("errorMessage", "Dữ liệu không hợp lệ");
            return "redirect:/khach-hang/index";
        }
    }

    // -- Xóa khách hàng --
    @GetMapping("delete/{id}")
    public String delete(@PathVariable("id") int id){
        this.repo.deleteById(id);
        return "redirect:/khach-hang/index";
    }

    // -- Chi tiết khách hàng
    @GetMapping("/detail/{id}")
    public String detail(@PathVariable("id") Integer id, Model model) {
        KhachHang kh = repo.getById(id);
        model.addAttribute("detail", kh);
        return "khach_hang/detail";
    }


    // -- Cập nhật khách hàng --
//    @GetMapping("update/{id}")
//    public String update(@PathVariable("id") Integer id, Model model) {
//        KhachHang khachHang = repo.findById(id).orElse(null);
//        if (khachHang != null) {
//            model.addAttribute("khachHang", khachHang);
//        } else {
//            model.addAttribute("errorUpdate", "Khách hàng không tồn tại.");
//        }
//        return "khach_hang/update";
//    }
    @PostMapping("/update")
    public String update(
            @RequestParam Integer id,
            @ModelAttribute KhachHang form,
            @RequestParam String ngaySinhStr,
            RedirectAttributes ra) {

        KhachHang kh = repo.findById(id).orElse(null);
        if (kh == null) {
            ra.addFlashAttribute("errorMessage", "Khách hàng không tồn tại");
            return "redirect:/khach-hang/index";
        }
        if (form.getTenKhachHang() == null || form.getTenKhachHang().trim().isEmpty()) {
            ra.addFlashAttribute("errorMessage", "Tên khách hàng không được để trống");
            return "redirect:/khach-hang/index";
        }

        if (form.getDiaChi() == null || form.getDiaChi().trim().isEmpty()) {
            ra.addFlashAttribute("errorMessage", "Địa chỉ không được để trống");
            return "redirect:/khach-hang/index";
        }

        if (form.getEmail() == null || form.getEmail().trim().isEmpty()) {
            ra.addFlashAttribute("errorMessage", "Email không được để trống");
            return "redirect:/khach-hang/index";
        }

        if (form.getSdt() == null || form.getSdt().trim().isEmpty()) {
            ra.addFlashAttribute("errorMessage", "SĐT không được để trống");
            return "redirect:/khach-hang/index";
        }
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy");
            sdf.setLenient(false);
            Date ngaySinh = sdf.parse(ngaySinhStr);

            if (ngaySinh.after(new Date())) {
                ra.addFlashAttribute("errorMessage", "Ngày sinh không hợp lệ");
                return "redirect:/khach-hang/index";
            }

            if (repo.existsByEmail(form.getEmail()) && !form.getEmail().equals(kh.getEmail())) {
                ra.addFlashAttribute("errorMessage", "Email đã tồn tại");
                return "redirect:/khach-hang/index";
            }

            if (repo.existsBySdt(form.getSdt()) && !form.getSdt().equals(kh.getSdt())) {
                ra.addFlashAttribute("errorMessage", "SĐT đã tồn tại");
                return "redirect:/khach-hang/index";
            }

            kh.setTenKhachHang(form.getTenKhachHang());
            kh.setNgaySinh(ngaySinh);
            kh.setGioiTinh(form.getGioiTinh());
            kh.setSdt(form.getSdt());
            kh.setEmail(form.getEmail());
            kh.setDiaChi(form.getDiaChi());
            kh.setTrangThai(form.getTrangThai());

            repo.save(kh);
            ra.addFlashAttribute("successMessage", "Cập nhật thành công");

        } catch (Exception e) {
            ra.addFlashAttribute("errorMessage", "Dữ liệu không hợp lệ");
        }

        return "redirect:/khach-hang/index";
    }


    @GetMapping("index")
    public String index(Model model,
                        @RequestParam(defaultValue = "1") int page,
                        @RequestParam(defaultValue = "10") int size) {
        Pageable pageable = PageRequest.of(page - 1, size);
        Page<KhachHang> khachHangPage = repo.findAll(pageable);

        int totalPages = khachHangPage.getTotalPages();

        model.addAttribute("data", khachHangPage.getContent());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("size", size);

        List<String> sdtt = nvRepo.findAllSdt();
        model.addAttribute("sdtt", sdtt);

        List<String> emaill = nvRepo.findAllEmail();
        model.addAttribute("emaill", emaill);

        List<String> sdtKhach = repo.findAllSdt();
        model.addAttribute("sdtKhach", sdtKhach);

        List<String> emaillKhach = repo.findAllEmail();
        model.addAttribute("emaillKhach", emaillKhach);

        long count = repo.countKhachHang();

        String maKh = "KH0" + (count + 1);
        model.addAttribute("maKh", maKh);

        return "khach_hang/index";
    }

    @GetMapping("/changeStatus/{id}")
    public String changeStatus(@PathVariable Integer id, @RequestParam(defaultValue = "1") int page,
                               @RequestParam(defaultValue = "10") int size,  RedirectAttributes redirectAttributes) {
        try {
            khachHangService.changeStatus(id);
            redirectAttributes.addFlashAttribute("successMessage", "Đổi trạng thái thành công!");
            redirectAttributes.addFlashAttribute("messageType", "success");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Đổi trạng thái thất bại: " + e.getMessage());
            redirectAttributes.addFlashAttribute("messageType", "error");
        }
        return "redirect:/khach-hang/index?page=" + page + "&size=" + size;
    }
}
