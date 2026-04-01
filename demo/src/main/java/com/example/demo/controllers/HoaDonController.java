package com.example.demo.controllers;

import com.example.demo.entity.HoaDon;
import com.example.demo.entity.HoaDonChiTiet;
import com.example.demo.entity.SanPhamChiTiet;
import com.example.demo.entity.TrangThaiDonHang;
import com.example.demo.repository.*;
import jakarta.transaction.Transactional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.bind.annotation.ResponseBody;
import java.util.HashMap;
import java.util.Map;
import java.util.ArrayList;


import java.time.LocalDate;
import java.time.ZoneId;
import java.util.*;

@Controller
@RequestMapping("/hoa-don")
public class HoaDonController {

    @Autowired
    private HoaDonChiTietRepo hoaDonChiTietRepo;

    @Autowired
    private HoaDonRepo hoaDonRepo;

    @Autowired
    private SanPhamRepository sanPhamRepository;

    @Autowired
    private SanPhamChiTietRepo sanPhamChiTietRepo;

    @Autowired
    private TrangThaiDonHangRepo trangThaiDonHangRepo;

    @GetMapping("/hoa-don")
    public String ListHoaDon(Model model,
                             @RequestParam(defaultValue = "1") int page,
                             @RequestParam(defaultValue = "10") int size,
                             @RequestParam(defaultValue = "newest") String sort){

        Pageable pageable = PageRequest.of(page - 1, size);
        Page<HoaDon> hdPage;
        if ("oldest".equals(sort)) {
            hdPage = hoaDonRepo.findOldest(pageable);
        } else {
            hdPage = hoaDonRepo.findNewest(pageable);
        }

        model.addAttribute("hoaDon", hdPage.getContent());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", hdPage.getTotalPages());
        model.addAttribute("size", size);
        model.addAttribute("sort", sort);
        return "hoa-don/hoa-don";
    }


    @GetMapping("/hoa-don-chi-tiet")
    public String ListHDCT(@RequestParam("idHoaDon") Integer idHoaDon, Model model) {
        List<HoaDonChiTiet> hoaDonChiTiet = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);
        model.addAttribute("hoaDonChiTiet", hoaDonChiTiet);

        List<TrangThaiDonHang> trangThaiDonHang = trangThaiDonHangRepo.findAll();
        model.addAttribute("trangThaiDonHang", trangThaiDonHang);

        HoaDon hoaDon = hoaDonRepo.findByIdHD(idHoaDon);
        model.addAttribute("hoaDon", hoaDon);

        return "hoa-don/hoa-don-chi-tiet";
    }

    @GetMapping("/tim-kiem")
    public String timKiemHoaDon(
            @RequestParam(required = false) String ma_hd,
            @RequestParam(required = false) String tenKhach,
            @RequestParam(required = false) String tenNhanVien,
            @RequestParam(required = false) Integer loaiHoaDon,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(defaultValue = "newest") String sort,
            RedirectAttributes redirectAttributes,
            Model model) {

        if (ma_hd != null && ma_hd.trim().isEmpty()) ma_hd = null;
        if (tenKhach != null && tenKhach.trim().isEmpty()) tenKhach = null;
        if (tenNhanVien != null && tenNhanVien.trim().isEmpty()) tenNhanVien = null;

        Pageable pageable = PageRequest.of(page - 1, size);

        Page<HoaDon> hdPage;
        if ("oldest".equals(sort)) {
            hdPage = hoaDonRepo.timKiemCuNhat(
                    ma_hd, tenKhach, tenNhanVien, loaiHoaDon, pageable
            );
        } else {
            hdPage = hoaDonRepo.timKiemMoiNhat(
                    ma_hd, tenKhach, tenNhanVien, loaiHoaDon, pageable
            );
        }
        if (hdPage.isEmpty()) {
            redirectAttributes.addFlashAttribute("warningMessage", "Không tìm thấy hóa đơn phù hợp!");
            return "redirect:/hoa-don/hoa-don";
        }
        model.addAttribute("hoaDon", hdPage.getContent());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", hdPage.getTotalPages());
        model.addAttribute("size", size);
        model.addAttribute("sort", sort);
        model.addAttribute("ma_hd", ma_hd);
        model.addAttribute("tenKhach", tenKhach);
        model.addAttribute("tenNhanVien", tenNhanVien);
        model.addAttribute("loaiHoaDon", loaiHoaDon);
        return "hoa-don/hoa-don";
    }


    @PostMapping("/tang-trang-thai")
    public String tangTrangThai(@RequestParam("idHoaDon") Integer idHoaDon,
                                @RequestParam("idTrangThai") Integer idTrangThai,
                                Model model) {

        TrangThaiDonHang trangThaiDonHang = new TrangThaiDonHang();
        HoaDon hoaDon = hoaDonRepo.findByIdHD(idHoaDon);

        Integer newTrangThai = idTrangThai + 1;
        trangThaiDonHang.setId_trang_thai_don_hang(newTrangThai);
        hoaDon.setTrangThaiDonHang(trangThaiDonHang);

         if (newTrangThai == 2) {
             List<HoaDonChiTiet> listHDCT = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);
             for (HoaDonChiTiet hdct : listHDCT) {
                 SanPhamChiTiet spct = hdct.getSanPhamChiTiet();
                 Integer slTon = spct.getSo_luong_ton();
                 Integer slMua = hdct.getSoluong();
                 spct.setSo_luong_ton(slTon - slMua);
                 sanPhamChiTietRepo.save(spct);
             }
         }

        // Lưu hoá đơn sau khi đổi trạng thái
        hoaDonRepo.save(hoaDon);

        return "redirect:/hoa-don/hoa-don-chi-tiet?idHoaDon=" + idHoaDon;
    }

    @PostMapping("/giam-trang-thai")
    public String giamTrangThai(@RequestParam("idHoaDon") Integer idHoaDon,
                                @RequestParam("idTrangThai") Integer idTrangThai,
                                Model model) {

        TrangThaiDonHang trangThaiDonHang = new TrangThaiDonHang();
        HoaDon hoaDon = hoaDonRepo.findByIdHD(idHoaDon);
        trangThaiDonHang.setId_trang_thai_don_hang(idTrangThai-1);
        hoaDon.setTrangThaiDonHang(trangThaiDonHang);

        hoaDonRepo.save(hoaDon);

        return "redirect:/hoa-don/hoa-don-chi-tiet?idHoaDon=" + idHoaDon;
    }

    @PostMapping("/huy-trang-thai")
    @Transactional
    public String huyTrangThai(@RequestParam("idHoaDon") Integer idHoaDon,
                               @RequestParam("lyDoHuy") String lyDoHuy,
                               RedirectAttributes redirectAttributes) {

        HoaDon hoaDon = hoaDonRepo.findByIdHD(idHoaDon);

        if (hoaDon == null) {
            redirectAttributes.addFlashAttribute("error", "Hóa đơn không tồn tại!");
            return "redirect:/hoa-don";
        }

        int trangThaiHienTai = hoaDon.getTrangThaiDonHang()
                .getId_trang_thai_don_hang();

        if (trangThaiHienTai == 6) {
            redirectAttributes.addFlashAttribute("error", "Hóa đơn đã bị huỷ trước đó!");
            return "redirect:/hoa-don/hoa-don-chi-tiet?idHoaDon=" + idHoaDon;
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
        hoaDon.setGhi_chu("Lý do huỷ: " + lyDoHuy);

        hoaDonRepo.save(hoaDon);
        redirectAttributes.addFlashAttribute("message", "Đã huỷ hóa đơn thành công!");

        return "redirect:/hoa-don/hoa-don-chi-tiet?idHoaDon=" + idHoaDon;
    }


    @PostMapping("/update-ghi-chu")
    public String updateGhiChu(@RequestParam Integer idHoaDon,
                               @RequestParam String ghiChu,
                               RedirectAttributes redirect) {
        HoaDon hoaDon = hoaDonRepo.findByIdHD(idHoaDon);
        if (hoaDon != null) {
            hoaDon.setGhi_chu(ghiChu);
            hoaDonRepo.save(hoaDon);
//            redirect.addFlashAttribute("successMessage", "Cập nhật ghi chú thành công!");
        }
        return "redirect:/hoa-don/hoa-don-chi-tiet?idHoaDon=" + idHoaDon;
    }
    @GetMapping("/kiem-tra-so-luong")
    @ResponseBody
    public Map<String, Object> kiemTraSoLuong(@RequestParam("idHoaDon") Integer idHoaDon) {
        Map<String, Object> response = new HashMap<>();

        List<HoaDonChiTiet> hoaDonChiTiet = hoaDonChiTietRepo.getAllChiTietHDByIdHoaDon(idHoaDon);
        List<String> sanPhamHetHang = new ArrayList<>();
        boolean hetHang = false;

        for (HoaDonChiTiet hdct : hoaDonChiTiet) {
            SanPhamChiTiet spct = hdct.getSanPhamChiTiet();
            Integer slTon = spct.getSo_luong_ton();
            Integer slMua = hdct.getSoluong();

            if (slTon < slMua) {
                hetHang = true;
                String thongTin = spct.getSanPham().getTen() +
                        " - Màu: " + spct.getMauSac().getTen_mau_sac() +
                        " - Size: " + spct.getKichCo().getTen_kich_co() +
                        " (Còn: " + slTon + ", Cần: " + slMua + ")";
                sanPhamHetHang.add(thongTin);
            }
        }

        response.put("hetHang", hetHang);
        response.put("danhSach", sanPhamHetHang);

        return response;
    }

}
