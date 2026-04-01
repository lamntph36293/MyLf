package com.example.demo.controllers;

import com.example.demo.entity.MauSac;
import com.example.demo.entity.ThuongHieu;
import com.example.demo.repository.ThuongHieuRepo;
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
@RequestMapping("/thuong-hieu")
public class ThuongHieuController {
    @Autowired
    private ThuongHieuRepo thuongHieuRepo;

    @RequestMapping("/index")
    public String showThuongHieu(Model model) {
        List<ThuongHieu> thuongHieu = thuongHieuRepo.findAll();
        model.addAttribute("thuongHieu", thuongHieu);
        return "thuong-hieu/thuong-hieu";
    }
    @PostMapping("/xoa")
    public String xoa(@RequestParam("id") Integer id) {
        thuongHieuRepo.deleteById(id);
        return "redirect:/thuong-hieu/index";
    }

    @PostMapping("/them")
    public String them(@RequestParam("localName") String tenThuongHieu,
                       RedirectAttributes redirectAttributes) {

        tenThuongHieu = tenThuongHieu.trim();

        if (tenThuongHieu.isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMessage", "Thương hiệu không được để trống!");
            return "redirect:/thuong-hieu/index";
        }
        if (tenThuongHieu.length() < 2 || tenThuongHieu.length() > 50) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "Thương hiệu phải từ 2 đến 50 ký tự!");
            return "redirect:/thuong-hieu/index";
        }
        if (!tenThuongHieu.matches("^[a-zA-Z0-9 ]+$")) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "Thương hiệu chỉ được chứa chữ, số và khoảng trắng!");
            return "redirect:/thuong-hieu/index";
        }

        if (thuongHieuRepo.existsIgnoreCase(tenThuongHieu)) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "Thương hiệu đã tồn tại!");
            return "redirect:/thuong-hieu/index";
        }

        ThuongHieu th = new ThuongHieu();
        th.setTen_thuong_hieu(tenThuongHieu);
        thuongHieuRepo.save(th);

        redirectAttributes.addFlashAttribute("successMessage",
                "Thêm thương hiệu thành công!");
        return "redirect:/thuong-hieu/index";
    }

    @GetMapping("/tim-kiem")
    public String timKiem(@RequestParam("ten_thuong_hieu") String ten_thuong_hieu, Model model) {
        // Tìm kiếm màu sắc theo tên, ví dụ "Đỏ"
        List<ThuongHieu> thuongHieuList = thuongHieuRepo.findTenMau(ten_thuong_hieu);
        model.addAttribute("thuongHieu", thuongHieuList);
        return "thuong-hieu/thuong-hieu"; // Trang kết quả tìm kiếm
    }

}
