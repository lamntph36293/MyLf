package com.example.demo.controllers;

import com.example.demo.entity.KichCo;
import com.example.demo.entity.MauSac;
import com.example.demo.repository.KichCoRepo;
import com.example.demo.repository.MauSacRepo;
import com.example.demo.repository.SanPhamChiTietRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/kich-co")
public class KichCoController {
    @Autowired
    private KichCoRepo kichCoRepo;

    @Autowired
    private SanPhamChiTietRepo sanPhamChiTietRepo;

    @GetMapping("/index")
    public String mauSac(Model model) {
        List<KichCo> kichCo = kichCoRepo.findAll();
        model.addAttribute("kichCo", kichCo);
        return "size/size";
    }

    @PostMapping("/xoa")
    public String xoaMauSac(@RequestParam("id") Integer id,
                            RedirectAttributes redirectAttributes) {
        // kiểm tra có đang được sử dụng trong sản phẩm chi tiết không
        if (sanPhamChiTietRepo.existsByKichCo(id)) {
            redirectAttributes.addFlashAttribute("errorMessage", "Không thể xóa kích cỡ vì đang được sử dụng trong sản phẩm chi tiết!");
            return "redirect:/kich-co/index";
        }

        kichCoRepo.deleteById(id);
        redirectAttributes.addFlashAttribute("errorMessage", "Xóa kích cỡ thành công!");
        return "redirect:/kich-co/index";
    }

    @PostMapping("/them")
    public String them(@RequestParam("SizeN") String SizeN,
                       RedirectAttributes redirectAttributes) {
        SizeN = SizeN.trim();
        if (SizeN.isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMessage", "Kích cỡ không được để trống!");
            return "redirect:/kich-co/index";
        }

        if (SizeN.length() > 10) {
            redirectAttributes.addFlashAttribute("errorMessage", "Kích cỡ tối đa 10 ký tự!");
            return "redirect:/kich-co/index";
        }

        if (!SizeN.matches("^[a-zA-Z0-9]+$")) {
            redirectAttributes.addFlashAttribute("errorMessage", "Kích cỡ chỉ được chứa chữ và số!");
            return "redirect:/kich-co/index";
        }
        if (kichCoRepo.existsByTenKichCo(SizeN)) {
            redirectAttributes.addFlashAttribute("errorMessage", "Kích cỡ đã tồn tại!");
            return "redirect:/kich-co/index";
        }

        KichCo kichCo1 = new KichCo();
        kichCo1.setTen_kich_co(SizeN);
        kichCoRepo.save(kichCo1);

        redirectAttributes.addFlashAttribute("errorMessage", "Thêm mới kích cỡ thành công!");
        return "redirect:/kich-co/index";
    }


    @GetMapping("/tim-kiem")
    public String timKiem(@RequestParam("ten_kich_co") String ten_kich_co, Model model) {
        // Tìm kiếm màu sắc theo tên, ví dụ "Đỏ"
        List<KichCo> kichCoList = kichCoRepo.findKichCo(ten_kich_co);
        model.addAttribute("kichCo", kichCoList);
        return "size/size"; // Trang kết quả tìm kiếm
    }

}
