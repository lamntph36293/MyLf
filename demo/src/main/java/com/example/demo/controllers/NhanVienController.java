package com.example.demo.controllers;

import com.example.demo.entity.KhachHang;
import com.example.demo.entity.NhanVien;
import com.example.demo.repository.KhachHangRepository;
import com.example.demo.repository.NhanVienRepo;
import com.example.demo.service.NhanVienService;
import jakarta.servlet.http.HttpServletRequest;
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
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("nhan-vien")
public class NhanVienController {

    @Autowired
    NhanVienRepo repo;

    @Autowired
    NhanVienService nvService;

    @Autowired
    KhachHangRepository khRepo;

//    @GetMapping("search")
//    public String search(@RequestParam("maKhachHang") String maKhachHang, Model model) {
//        List<KhachHang> khachHangList = repo.findByMaKhachHangContaining(maKhachHang);
//        model.addAttribute("data", khachHangList);
//        return "khach_hang/index";
//    }
//
//    @GetMapping("/add")
//    public String showAddForm(Model model) {
//        model.addAttribute("khachHang", new KhachHang());
//        return "khach_hang/add";
//    }
//
//    @PostMapping("add")
//    public String saveKhachHang(KhachHang khachHang, Model model) {
//        if (repo.existsByMaKhachHang(khachHang.getMaKhachHang())) {
//            model.addAttribute("error", "Mã khách hàng đã tồn tại!");
//            return "khach_hang/add";
//        }
//        repo.save(khachHang);
//        return "redirect:/khach-hang/index";
//    }
//
//
//    // -- Xóa khách hàng --
//
//
//    @GetMapping("delete/{id}")
//    public String delete(@PathVariable("id") int id){
//        this.repo.deleteById(id);
//        return "redirect:/khach-hang/index";
//    }
//
//    // -- Chi tiết khách hàng
//
//
//    @GetMapping("/detail/{id}")
//    public String detail(@PathVariable("id") Integer id, Model model) {
//        KhachHang kh = repo.getById(id);
//        model.addAttribute("detail", kh);
//        return "khach_hang/detail";
//    }
//
//
//    // -- Cập nhật khách hàng --
//
//
//    @GetMapping("update/{id}")
//    public String update(@PathVariable("id") Integer id, Model model) {
//        KhachHang khachHang = repo.findById(id).orElse(null);
//        if (khachHang != null) {
//            model.addAttribute("khachHang", khachHang);
//        }
//        return "khach_hang/update";
//    }
//    @PostMapping("update/{id}")
//    public String updateCustomer(@PathVariable("id") Integer id, @ModelAttribute KhachHang khachHang) {
//        KhachHang existingKhachHang = repo.findById(id).orElse(null);
//        if (existingKhachHang != null) {
//            existingKhachHang.setTenKhachHang(khachHang.getTenKhachHang());
//            existingKhachHang.setNgaySinh(khachHang.getNgaySinh());
//            existingKhachHang.setGioiTinh(khachHang.getGioiTinh());
//            existingKhachHang.setSdt(khachHang.getSdt());
//            existingKhachHang.setDiaChi(khachHang.getDiaChi());
//            existingKhachHang.setEmail(khachHang.getEmail());
//            existingKhachHang.setTrangThai(khachHang.getTrangThai());
//            repo.save(existingKhachHang);
//        }
//        return "redirect:/khach-hang/index";
//    }

    @GetMapping("/index")
    public String index(Model model,
                        @RequestParam(defaultValue = "1") int page,
                        @RequestParam(defaultValue = "5") int size) {
        Pageable pageable = PageRequest.of(page - 1, size);
        Page<NhanVien> nhanVienPage = repo.findAll(pageable);

        int totalPages = nhanVienPage.getTotalPages();

        model.addAttribute("data", nhanVienPage.getContent());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("size", size);

        List<String> sdt = repo.findAllSdt();
        model.addAttribute("sdt", sdt);

        List<String> emaill = repo.findAllEmail();
        model.addAttribute("emaill", emaill);

        List<String> sdtKhach = khRepo.findAllSdt();
        model.addAttribute("sdtKhach", sdtKhach);

        List<String> emaillKhach = khRepo.findAllEmail();
        model.addAttribute("emaillKhach", emaillKhach);

        long count = repo.countNhanVien();

        String maNv = "NV00" + (count + 1);
        model.addAttribute("maNv", maNv);

        return "nhan-vien/index";
    }
    @GetMapping("search")
    public String search(
            @RequestParam(value = "ma_nv", required = false) String ma_nv,
            @RequestParam(value = "ten_nv", required = false) String ten_nv,
            @RequestParam(value = "email", required = false) String email,
            @RequestParam(value = "sdt", required = false) String sdt,
            @RequestParam(value = "chuc_vu", required = false) String chuc_vu,
            @RequestParam(value = "trang_thai", required = false) Integer trang_thai,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            Model model,
            RedirectAttributes redirectAttributes) {

        Pageable pageable = PageRequest.of(page - 1, size);

        Page<NhanVien> nvPage = repo.searchNhanVien(
                (ma_nv == null || ma_nv.trim().isEmpty()) ? null : ma_nv.trim(),
                (ten_nv == null || ten_nv.trim().isEmpty()) ? null : ten_nv.trim(),
                (email == null || email.trim().isEmpty()) ? null : email.trim(),
                (sdt == null || sdt.trim().isEmpty()) ? null : sdt.trim(),
                (chuc_vu == null || chuc_vu.trim().isEmpty()) ? null : chuc_vu.trim(),
                trang_thai,
                pageable
        );
        if (nvPage.isEmpty()) {
            redirectAttributes.addFlashAttribute("warningMessage", "Không tìm thấy kết quả phù hợp!");
            return "redirect:/nhan-vien/index";
        } 
        model.addAttribute("data", nvPage.getContent());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", nvPage.getTotalPages());
        model.addAttribute("size", size);

        model.addAttribute("ma_nv", ma_nv);
        model.addAttribute("ten_nv", ten_nv);
        model.addAttribute("email", email);
        model.addAttribute("sdt");
        model.addAttribute("chuc_vu", chuc_vu);
        model.addAttribute("trang_thai", trang_thai);

        return "nhan-vien/index";
    }

    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("nv", new NhanVien());
        return "nhan-vien/add";
    }

    @PostMapping("/add")
    public String addNhanVien(
            @ModelAttribute NhanVien nv,
            @RequestParam("ngaySinhStr") String ngaySinhStr,
            RedirectAttributes redirectAttributes
    ) {
        try {
            SimpleDateFormat dateFormat = new SimpleDateFormat("dd-MM-yyyy");
            dateFormat.setLenient(false);
            Date ngaySinh = dateFormat.parse(ngaySinhStr);
            nv.setNgay_sinh(ngaySinh);
            nv.setChuc_vu("Nhân viên");
            if (repo.existsByEmail(nv.getEmail())) {
                throw new RuntimeException("Email đã tồn tại!");
            }
            if (khRepo.existsByEmail(nv.getEmail())) {
                throw new RuntimeException("Email đã tồn tại!");
            }

            if (repo.existsBySdt(nv.getSdt())) {
                throw new RuntimeException("Số điện thoại đã tồn tại!");
            }
            if (khRepo.existsBySdt(nv.getSdt())) {
                throw new RuntimeException("Số điện thoại đã tồn tại!");
            }
            repo.save(nv);

            redirectAttributes.addFlashAttribute("successMessage", "Thêm nhân viên thành công!");
            return "redirect:/nhan-vien/index";

        } catch (ParseException e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Ngày sinh không hợp lệ!");
            return "redirect:/nhan-vien/index";
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
            return "redirect:/nhan-vien/index";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Có lỗi xảy ra, vui lòng thử lại!");
            return "redirect:/nhan-vien/index";
        }
    }
    @PostMapping("/update")
    public String updateNhanVien(
            @RequestParam("id") Integer id,
            @ModelAttribute NhanVien nv,
            @RequestParam("ngaySinhStr") String ngaySinhStr,
            RedirectAttributes redirectAttributes
    ) {
        try {
            NhanVien existingNV = repo.findById(id)
                    .orElseThrow(() -> new RuntimeException("Nhân viên không tồn tại"));

            SimpleDateFormat dateFormat = new SimpleDateFormat("dd-MM-yyyy");
            dateFormat.setLenient(false);
            Date ngaySinh = dateFormat.parse(ngaySinhStr);

            if (!nv.getEmail().equals(existingNV.getEmail())) {
                if (repo.existsByEmail(nv.getEmail())) {
                    throw new RuntimeException("Email đã được nhân viên khác sử dụng!");
                }
                if (khRepo.existsByEmail(nv.getEmail())) {
                    throw new RuntimeException("Email đã được khách hàng sử dụng!");
                }
            }

            if (!nv.getSdt().equals(existingNV.getSdt())) {
                if (repo.existsBySdt(nv.getSdt())) {
                    throw new RuntimeException("Số điện thoại đã được nhân viên khác sử dụng!");
                }
                if (khRepo.existsBySdt(nv.getSdt())) {
                    throw new RuntimeException("Số điện thoại đã được khách hàng sử dụng!");
                }
            }

            existingNV.setTen_nv(nv.getTen_nv());
            existingNV.setNgay_sinh(ngaySinh);
            existingNV.setGioi_tinh(nv.getGioi_tinh());
            existingNV.setSdt(nv.getSdt());
            existingNV.setDia_chi(nv.getDia_chi());
            existingNV.setEmail(nv.getEmail());
            existingNV.setTrang_thai(nv.getTrang_thai());
            repo.save(existingNV);

            redirectAttributes.addFlashAttribute("successMessage", "Cập nhật nhân viên thành công!");
            return "redirect:/nhan-vien/index";

        } catch (ParseException e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Ngày sinh không hợp lệ!");
            return "redirect:/nhan-vien/index";
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
            return "redirect:/nhan-vien/index";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Có lỗi xảy ra, vui lòng thử lại!");
            return "redirect:/nhan-vien/index";
        }
    }

    @GetMapping("/changeStatus/{id}")
    public String changeStatus(@PathVariable Integer id, @RequestParam(defaultValue = "1") int page,
                               @RequestParam(defaultValue = "5") int size,
                               RedirectAttributes redirectAttributes) {
        try {
            nvService.changeStatus(id);
            redirectAttributes.addFlashAttribute("successMessage", "Đổi trạng thái thành công!");
            redirectAttributes.addFlashAttribute("messageType", "success");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Đổi trạng thái thất bại: " + e.getMessage());
            redirectAttributes.addFlashAttribute("messageType", "error");
        }
        return "redirect:/nhan-vien/index?page=" + page + "&size=" + size;
    }

}