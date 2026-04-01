package com.example.demo.controllers;

import com.example.demo.entity.MauSac;
import com.example.demo.entity.SanPhamChiTiet;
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
@RequestMapping("/mau-sac")
public class MauSacController {
    @Autowired
    private MauSacRepo mauSacRepo;

    @Autowired
    private SanPhamChiTietRepo sanPhamChiTietRepo;

    @GetMapping("/index")
    public String mauSac(Model model) {
        List<MauSac> mauSac = mauSacRepo.findAll();
        model.addAttribute("mauSac", mauSac);
        return "mau-sac/mau-sac";
    }

    @PostMapping("/xoa")
    public String xoaMauSac(@RequestParam("id") Integer id,
                            RedirectAttributes redirectAttributes) {
        // kiểm tra có đang được sử dụng trong sản phẩm chi tiết không
        if (sanPhamChiTietRepo.existsByMauSac(id)) {
            redirectAttributes.addFlashAttribute("errorMessage", "Không thể xóa màu sắc vì đang được sử dụng trong sản phẩm chi tiết!");
            return "redirect:/mau-sac/index";
        }

        mauSacRepo.deleteById(id);
        redirectAttributes.addFlashAttribute("errorMessage", "Xóa màu sắc thành công!");
        return "redirect:/mau-sac/index";
    }

    @PostMapping("/them")
    public String them(@RequestParam("colorName") String mauSac,
                       RedirectAttributes redirectAttributes) {
        mauSac = mauSac.trim();
        if (mauSac.isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMessage", "Màu sắc không được để trống!");
            return "redirect:/mau-sac/index";
        }

        if (mauSac.length() > 10) {
            redirectAttributes.addFlashAttribute("errorMessage", "Màu sắc tối đa 20 ký tự!");
            return "redirect:/mau-sac/index";
        }

        if (!mauSac.matches("^[a-zA-Z0-9]+$")) {
            redirectAttributes.addFlashAttribute("errorMessage", "Màu sắc chỉ được chứa chữ và số!");
            return "redirect:/mau-sac/index";
        }
        if (mauSacRepo.existsByTenMauSac(mauSac)) {
            redirectAttributes.addFlashAttribute("errorMessage", "Màu sắc đã tồn tại!");
            return "redirect:/mau-sac/index";
        }

        MauSac mauSac1 = new MauSac();
        mauSac1.setTen_mau_sac(mauSac);
        mauSacRepo.save(mauSac1);

        redirectAttributes.addFlashAttribute("errorMessage", "Thêm mới màu sắc thành công!");
        return "redirect:/mau-sac/index";
    }


    @GetMapping("/tim-kiem")
    public String timKiem(@RequestParam("ten_mau_sac") String ten_mau_sac, Model model) {
        // Tìm kiếm màu sắc theo tên, ví dụ "Đỏ"
        List<MauSac> mauSacList = mauSacRepo.findTenMau(ten_mau_sac);
        model.addAttribute("mauSac", mauSacList);
        return "mau-sac/mau-sac"; // Trang kết quả tìm kiếm
    }

}
