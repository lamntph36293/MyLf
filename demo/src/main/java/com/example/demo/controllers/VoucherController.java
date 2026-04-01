package com.example.demo.controllers;

import com.example.demo.entity.KhachHang;
import com.example.demo.entity.NhanVien;
import com.example.demo.entity.Voucher;
import com.example.demo.repository.VoucherRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;

@Controller
@RequestMapping("voucher")
public class VoucherController {
    @Autowired
    VoucherRepo voucherRepo;

    @GetMapping("/search")
    public String searchVoucher(
            RedirectAttributes redirectAttributes,
            @RequestParam(value = "query", required = false) String query,
            @RequestParam(value = "trang_thai", required = false) Integer trangThai,
            @RequestParam(value = "gia_tri", required = false) Integer giaTri,
            @RequestParam(value = "dieu_kien_ap_dung", required = false) Integer dieuKien,
            @RequestParam(value = "startDate", required = false)
            @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate startDate,
            @RequestParam(value = "endDate", required = false)
            @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate endDate,
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "size", defaultValue = "5") int size,
            Model model
    ) {
        if (startDate != null && endDate != null && startDate.isAfter(endDate)) {
            redirectAttributes.addFlashAttribute("errorMessage", "Ngày bắt đầu không được lớn hơn ngày kết thúc!");
            return "redirect:/voucher/voucher";
        }
        if (giaTri != null && giaTri < 0) {
            redirectAttributes.addFlashAttribute("errorMessage", "Giá trị không được âm!");
            return "redirect:/voucher/voucher";
        }
        if (dieuKien != null && dieuKien < 0) {
            redirectAttributes.addFlashAttribute("errorMessage", "Điều kiện áp dụng không được âm!");
            return "redirect:/voucher/voucher";
        }
        if (giaTri != null && giaTri > 100000000) {
            redirectAttributes.addFlashAttribute("errorMessage", "Giá trị quá lớn! Vui lòng nhập giá trị hợp lý.");
            return "redirect:/voucher/voucher";
        }
        if (dieuKien != null && dieuKien > 100000000) {
            redirectAttributes.addFlashAttribute("errorMessage", "Điều kiện áp dụng quá lớn! Vui lòng nhập giá trị hợp lý.");
            return "redirect:/voucher/voucher";
        }
        Pageable pageable = PageRequest.of(page - 1, size);
        String keyword = (query == null || query.isBlank()) ? null : query.trim();
        Page<Voucher> result = voucherRepo.searchVoucher(
                keyword,
                trangThai,
                giaTri,
                dieuKien,
                startDate,
                endDate,
                pageable
        );
        if (result.isEmpty()) {
            redirectAttributes.addFlashAttribute("warningMessage", "Không tìm thấy voucher nào phù hợp!");
            return "redirect:/voucher/voucher";
        }
        LocalDate today = LocalDate.now();

        for (Voucher v : result.getContent()) {
            if (v.getNgay_bat_dau() != null && v.getNgay_ket_thuc() != null) {
                if (v.getSo_luong() != null && v.getSo_luong() == 0) {
                    v.setTrang_thai(0); // Hết số lượng
                } else if (v.getSo_luong() != null && v.getSo_luong() > 0) {
                    if (today.isBefore(v.getNgay_bat_dau())) {
                        v.setTrang_thai(2); // Sắp bắt đầu
                    } else if ((today.isEqual(v.getNgay_bat_dau()) || today.isAfter(v.getNgay_bat_dau()))
                            && (today.isEqual(v.getNgay_ket_thuc()) || today.isBefore(v.getNgay_ket_thuc()))) {
                        v.setTrang_thai(1); // Đang hoạt động
                    } else if (today.isAfter(v.getNgay_ket_thuc())) {
                        v.setTrang_thai(0); // Hết hạn
                    }
                }
            }
        }

        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd-MM-yyyy");
        List<Map<String, Object>> voucherList = new ArrayList<>();

        for (Voucher v : result.getContent()) {
            Map<String, Object> map = new HashMap<>();
            map.put("id_voucher", v.getId_voucher());
            map.put("ma", v.getMa());
            map.put("ten", v.getTen());
            map.put("ngay_bat_dau", v.getNgay_bat_dau() != null ? v.getNgay_bat_dau().format(formatter) : "");
            map.put("ngay_ket_thuc", v.getNgay_ket_thuc() != null ? v.getNgay_ket_thuc().format(formatter) : "");
            map.put("gia_tri", v.getGia_tri());
            map.put("dieu_kien_ap_dung", v.getDieu_kien_ap_dung());
            map.put("trang_thai", v.getTrang_thai());
            map.put("so_luong", v.getSo_luong());
            voucherList.add(map);
        }

        model.addAttribute("vouchers", voucherList);

        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", result.getTotalPages());
        model.addAttribute("size", size);

        model.addAttribute("query", query);
        model.addAttribute("trang_thai", trangThai);
        model.addAttribute("gia_tri", giaTri);
        model.addAttribute("dieu_kien_ap_dung", dieuKien);
        model.addAttribute("startDate", startDate);
        model.addAttribute("endDate", endDate);

        return "voucher/voucher";
    }

//    @GetMapping("/voucher")
//    public String getAllVoucher(@RequestParam(defaultValue = "0") int page,
//                                Model model) {
//        Pageable pageable = PageRequest.of(page, 50);
//        Page<Voucher> voucherPage = voucherRepo.findAll(pageable);
//
//        // 🔥 Cập nhật trạng thái tự động
//        LocalDate today = LocalDate.now();
//
//        for (Voucher v : voucherPage.getContent()) {
//            if (v.getNgay_bat_dau() != null && v.getNgay_ket_thuc() != null) {
//
//                // Nếu số lượng = 0 thì tự động hết hạn
//                if (v.getSo_luong() != null && v.getSo_luong() == 0) {
//                    v.setTrang_thai(0); // 0 = đã kết thúc
//                } else {
//                    // Nếu số lượng > 0
//                    if (v.getSo_luong() != null && v.getSo_luong() > 0) {
//                        // Nếu chưa tới ngày bắt đầu
//                        if (today.isBefore(v.getNgay_bat_dau())) {
//                            v.setTrang_thai(2); // 2 = sắp bắt đầu
//                        }
//                        // Nếu đang trong khoảng ngày
//                        else if ((today.isEqual(v.getNgay_bat_dau()) || today.isAfter(v.getNgay_bat_dau()))
//                                && (today.isEqual(v.getNgay_ket_thuc()) || today.isBefore(v.getNgay_ket_thuc()))) {
//                            v.setTrang_thai(1); // 1 = đang hoạt động
//                        }
//                        // Nếu đã quá ngày kết thúc
//                        else if (today.isAfter(v.getNgay_ket_thuc())) {
//                            v.setTrang_thai(0); // 0 = đã kết thúc
//                        }
//                    }
//                }
//
//                voucherRepo.save(v);
//            }
//        }
//
//
//
//        // format ngày sang String để truyền ra JSP
//        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd-MM-yyyy");
//        List<Map<String, Object>> voucherList = new ArrayList<>();
//
//        for (Voucher v : voucherPage.getContent()) {
//            Map<String, Object> map = new HashMap<>();
//            map.put("id_voucher", v.getId_voucher());
//            map.put("ma", v.getMa());
//            map.put("ten", v.getTen());
//            map.put("ngay_bat_dau", v.getNgay_bat_dau() != null ? v.getNgay_bat_dau().format(formatter) : "");
//            map.put("ngay_ket_thuc", v.getNgay_ket_thuc() != null ? v.getNgay_ket_thuc().format(formatter) : "");
//            map.put("gia_tri", v.getGia_tri());
//            map.put("dieu_kien_ap_dung", v.getDieu_kien_ap_dung());
//            map.put("trang_thai", v.getTrang_thai());
//            map.put("so_luong", v.getSo_luong());
//            voucherList.add(map);
//        }
//
//        model.addAttribute("vouchers", voucherList);
//        model.addAttribute("currentPage", page);
//        model.addAttribute("totalPages", voucherPage.getTotalPages());
//
//
//        long total = voucherRepo.count() + 1;
//        String vc = "VC00" + total;
//        model.addAttribute("vc", vc);
//
//        return "voucher/voucher"; // trỏ tới JSP
//    }

    @GetMapping("/voucher")
    public String getAllVoucher(@RequestParam(defaultValue = "1") int page,
                                @RequestParam(defaultValue = "5") int size,
                                Model model) {
        Pageable pageable = PageRequest.of(page-1, size);
        Page<Voucher> voucherPage = voucherRepo.findAll(pageable);

        LocalDate today = LocalDate.now();

        for (Voucher v : voucherPage.getContent()) {
            if (v.getNgay_bat_dau() != null && v.getNgay_ket_thuc() != null) {

                if (v.getSo_luong() != null && v.getSo_luong() == 0) {
                    v.setTrang_thai(0); // 0 = đã kết thúc
                } else {
                    if (v.getSo_luong() != null && v.getSo_luong() > 0) {
                        if (today.isBefore(v.getNgay_bat_dau())) {
                            v.setTrang_thai(2); // 2 = sắp bắt đầu
                        }
                        // Nếu đang trong khoảng ngày
                        else if ((today.isEqual(v.getNgay_bat_dau()) || today.isAfter(v.getNgay_bat_dau()))
                                && (today.isEqual(v.getNgay_ket_thuc()) || today.isBefore(v.getNgay_ket_thuc()))) {
                            v.setTrang_thai(1); // 1 = đang hoạt động
                        }
                        // Nếu đã quá ngày kết thúc
                        else if (today.isAfter(v.getNgay_ket_thuc())) {
                            v.setTrang_thai(0); // 0 = đã kết thúc
                        }
                    }
                }

            }

        }

        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd-MM-yyyy");
        List<Map<String, Object>> voucherList = new ArrayList<>();

        for (Voucher v : voucherPage.getContent()) {
            Map<String, Object> map = new HashMap<>();
            map.put("id_voucher", v.getId_voucher());
            map.put("ma", v.getMa());
            map.put("ten", v.getTen());
            map.put("ngay_bat_dau", v.getNgay_bat_dau() != null ? v.getNgay_bat_dau().format(formatter) : "");
            map.put("ngay_ket_thuc", v.getNgay_ket_thuc() != null ? v.getNgay_ket_thuc().format(formatter) : "");
            map.put("gia_tri", v.getGia_tri());
            map.put("dieu_kien_ap_dung", v.getDieu_kien_ap_dung());
            map.put("trang_thai", v.getTrang_thai());
            map.put("so_luong", v.getSo_luong());
            voucherList.add(map);
        }

        model.addAttribute("vouchers", voucherList);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", voucherPage.getTotalPages());
        model.addAttribute("size", size);


        long total = voucherRepo.count() + 1;
        String vc = "VC00" + total;
        model.addAttribute("vc", vc);

        return "voucher/voucher";
    }

    private Integer calculateTrangThai(Voucher voucher, LocalDate today) {
        if (voucher.getNgay_bat_dau() == null || voucher.getNgay_ket_thuc() == null) {
            return 0;
        }

        if (voucher.getSo_luong() != null && voucher.getSo_luong() == 0) {
            return 0;
        }

        if (today.isAfter(voucher.getNgay_ket_thuc())) {
            return 0;
        }

        if (today.isBefore(voucher.getNgay_bat_dau())) {
            return 2;
        }

        if ((today.isEqual(voucher.getNgay_bat_dau()) || today.isAfter(voucher.getNgay_bat_dau()))
                && (today.isEqual(voucher.getNgay_ket_thuc()) || today.isBefore(voucher.getNgay_ket_thuc()))
                && (voucher.getSo_luong() != null && voucher.getSo_luong() > 0)) {
            return 1;
        }

        return 0;
    }
    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("vc", new Voucher());
        return "voucher/voucher";
    }
    @PostMapping("/add")
    public String addVoucher(@ModelAttribute Voucher vc, RedirectAttributes redirectAttributes) {
        try {
            if (vc.getTen() == null || vc.getTen().trim().isEmpty() ||
                    vc.getNgay_bat_dau() == null ||
                    vc.getNgay_ket_thuc() == null ||
                    vc.getGia_tri() == null ||
                    vc.getDieu_kien_ap_dung() == null || vc.getDieu_kien_ap_dung().trim().isEmpty() ||
                    vc.getSo_luong() == null) {
                redirectAttributes.addFlashAttribute("errorMessage", "Vui lòng điền đầy đủ thông tin!");
                redirectAttributes.addFlashAttribute("openAddModal", true);
                redirectAttributes.addFlashAttribute("oldVoucher", vc);
                return "redirect:/voucher/voucher";
            }
            if (vc.getTen().length() > 50) {
                redirectAttributes.addFlashAttribute("errorMessage", "Tên voucher không được quá 50 ký tự!");
                redirectAttributes.addFlashAttribute("openAddModal", true);
                redirectAttributes.addFlashAttribute("oldVoucher", vc);
                return "redirect:/voucher/voucher";
            }
            if (vc.getDieu_kien_ap_dung().length() > 50) {
                redirectAttributes.addFlashAttribute("errorMessage", "Điều kiện áp dụng không được quá 50 ký tự!");
                redirectAttributes.addFlashAttribute("openAddModal", true);
                redirectAttributes.addFlashAttribute("oldVoucher", vc);
                return "redirect:/voucher/voucher";
            }
            if (vc.getGia_tri() <= 0) {
                redirectAttributes.addFlashAttribute("errorMessage", "Giá trị phải lớn hơn 0!");
                redirectAttributes.addFlashAttribute("openAddModal", true);
                redirectAttributes.addFlashAttribute("oldVoucher", vc);
                return "redirect:/voucher/voucher";
            }
            if (vc.getSo_luong() <= 0) {
                redirectAttributes.addFlashAttribute("errorMessage", "Số lượng phải lớn hơn 0!");
                redirectAttributes.addFlashAttribute("openAddModal", true);
                redirectAttributes.addFlashAttribute("oldVoucher", vc);
                return "redirect:/voucher/voucher";
            }
            if (vc.getNgay_ket_thuc().isBefore(vc.getNgay_bat_dau())) {
                redirectAttributes.addFlashAttribute("errorMessage", "Ngày kết thúc phải sau ngày bắt đầu!");
                redirectAttributes.addFlashAttribute("openAddModal", true);
                redirectAttributes.addFlashAttribute("oldVoucher", vc);
                return "redirect:/voucher/voucher";
            }

            try {
                int dk = Integer.parseInt(vc.getDieu_kien_ap_dung());

                if (vc.getGia_tri() > dk) {
                    redirectAttributes.addFlashAttribute("errorMessage",
                            "Giá trị voucher không được lớn hơn điều kiện áp dụng!");
                    redirectAttributes.addFlashAttribute("openAddModal", true);
                    redirectAttributes.addFlashAttribute("oldVoucher", vc);
                    return "redirect:/voucher/voucher";
                }
            } catch (NumberFormatException e) {
                redirectAttributes.addFlashAttribute("errorMessage", "Điều kiện áp dụng phải là số!");
                redirectAttributes.addFlashAttribute("openAddModal", true);
                redirectAttributes.addFlashAttribute("oldVoucher", vc);
                return "redirect:/voucher/voucher";
            }

            LocalDate today = LocalDate.now();
            Integer trangThai = calculateTrangThai(vc, today);
            vc.setTrang_thai(trangThai);

            voucherRepo.save(vc);
            redirectAttributes.addFlashAttribute("successMessage", "Thêm voucher thành công!");
            redirectAttributes.addFlashAttribute("messageType", "success");

            return "redirect:/voucher/voucher";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Thêm thất bại, đã có lỗi xảy ra: " + e.getMessage());
            redirectAttributes.addFlashAttribute("messageType", "error");
            return "redirect:/voucher/voucher";
        }
    }
    @GetMapping("update/{id}")
    public String update(@PathVariable("id") Integer id, Model model) {
        Voucher vc = voucherRepo.findById(id).orElse(null);
        if (vc != null) {
            model.addAttribute("vc", vc);
        } else {
            model.addAttribute("errorUpdate", "Voucher không tồn tại.");
        }
        return "voucher/update";
    }
    @PostMapping("update/{id}")
    public String updateCustomer(@PathVariable("id") Integer id, @ModelAttribute Voucher vc, Model model,RedirectAttributes redirectAttributes ){
        Voucher existingVoucher = voucherRepo.findById(id).orElse(null);
        if (vc.getTen() == null || vc.getTen().isEmpty() ||
                vc.getNgay_bat_dau() == null ||
                vc.getNgay_ket_thuc() == null ||
                vc.getGia_tri() == null ||
                vc.getSo_luong() == null) {
            vc.setId_voucher(id);
            model.addAttribute("errorUpdate", "Vui lòng nhập đầy đủ thông tin!");
            model.addAttribute("vc", vc);
            return "voucher/update";
        }
        if (vc.getGia_tri() <= 0) {
            vc.setId_voucher(id);
            model.addAttribute("errorUpdate", "Giá trị phải lớn hơn 0!");
            model.addAttribute("vc", vc);
            return "voucher/update";
        }

        if (vc.getSo_luong() < 0) {
            vc.setId_voucher(id);
            model.addAttribute("errorUpdate", "Số lượng không được!");
            model.addAttribute("vc", vc);
            return "voucher/update";
        }
        if (vc.getTen() .length() > 50) {
            vc.setId_voucher(id);
            model.addAttribute("errorUpdate", "Tên voucher không được quá 50 ký tự!");
            model.addAttribute("vc", vc);
            return "voucher/update";
        }

        if (vc.getDieu_kien_ap_dung().length() > 50) {
            vc.setId_voucher(id);
            model.addAttribute("errorUpdate", "Điều kiện áp dụng không được quá 50 ký tự!");
            model.addAttribute("vc", vc);
            return "voucher/update";
        }
        if (vc.getNgay_ket_thuc().isBefore(vc.getNgay_bat_dau())) {
            vc.setId_voucher(id);
            model.addAttribute("errorUpdate", "Ngày kết thúc phải sau ngày bắt đầu!");
            model.addAttribute("vc", vc);
            return "voucher/update";
        }
        Integer dieuKien;
        try {
            dieuKien = Integer.parseInt(vc.getDieu_kien_ap_dung());
        } catch (NumberFormatException e) {
            vc.setId_voucher(id);
            model.addAttribute("errorUpdate", "Điều kiện áp dụng phải là số!");
            model.addAttribute("vc", vc);
            return "voucher/update";
        }
        if (vc.getGia_tri() > dieuKien) {
            vc.setId_voucher(id);
            model.addAttribute("errorUpdate", "Giá trị voucher không được lớn hơn điều kiện áp dụng!");
            model.addAttribute("vc", vc);
            return "voucher/update";
        }
        if (existingVoucher != null) {
            existingVoucher.setTen(vc.getTen());
            existingVoucher.setNgay_bat_dau(vc.getNgay_bat_dau());
            existingVoucher.setNgay_ket_thuc(vc.getNgay_ket_thuc());
            existingVoucher.setGia_tri(vc.getGia_tri());
            existingVoucher.setDieu_kien_ap_dung(vc.getDieu_kien_ap_dung());
            existingVoucher.setSo_luong(vc.getSo_luong());
            voucherRepo.save(existingVoucher);
        }
        redirectAttributes.addFlashAttribute("successMessage", "Cập nhật voucher thành công!");
        return "redirect:/voucher/voucher";
    }

}
