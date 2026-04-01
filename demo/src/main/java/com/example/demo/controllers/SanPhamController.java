package com.example.demo.controllers;

import com.example.demo.entity.*;
import com.example.demo.repository.*;
import com.example.demo.service.SanPhamChiTietService;
import com.example.demo.util.FileUploadUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.*;
import java.util.stream.Collectors;

@Controller
@RequestMapping("san-pham")
public class SanPhamController {

    @Autowired
    SanPhamRepository sanPhamrepo;

    @Autowired
    SanPhamChiTietRepo sanPhamChiTietRepo;

    @Autowired
    MauSacRepo mauSacRepo;

    @Autowired
    ThuongHieuRepo thuongHieuRepo;

    @Autowired
    KichCoRepo kichCoRepo;
    @Autowired
    private SanPhamChiTietService sanPhamChiTietService;

    @GetMapping("/index")
    public String hienThiSanPham(Model model, @RequestParam("page") Optional<Integer> PageNo) {
        Pageable pageable = PageRequest.of(PageNo.orElse(0),5);
        Page<SanPham> page = sanPhamrepo.findAll(pageable);
        model.addAttribute("page",page);
        model.addAttribute("dsLoai", sanPhamrepo.findDistinctLoai());
        model.addAttribute("dsThuongHieu", sanPhamrepo.findDistinctThuongHieu());
        return "san_pham/index"; //
    }

    @GetMapping("/add")
    public String addSanPham(Model model){
        long maTuTang = sanPhamrepo.countAll();
        String ma = "SP0" + (maTuTang + 1);
        model.addAttribute("ma", ma);

        long maSPCTTuTang = sanPhamChiTietRepo.count();

        String maSPCT = "SPCT0" + (maSPCTTuTang + 1);
        model.addAttribute("maSPCT", maSPCT);

        List<String> loai = sanPhamrepo.findDistinctLoai();
        model.addAttribute("loai", loai);

        List<ThuongHieu> thuongHieu = thuongHieuRepo.findAll();
        model.addAttribute("thuongHieu", thuongHieu);

        return "san_pham/add";
    }

    @PostMapping("/add")
    public String addSanPham(@RequestParam("maSP") String maSP,
                             @RequestParam("anhSP") MultipartFile anhSP,
                             @RequestParam("tenSP") String tenSP,
                             @RequestParam("giaSP") Double giaSP,
                             @RequestParam("loai") String loai,
                             @RequestParam("thuongHieu") Integer thuongHieu,
                             @RequestParam("moTa") String moTa,
                             Model model, RedirectAttributes redirectAttr){
        if (giaSP == null || giaSP <= 9999) {
            redirectAttr.addFlashAttribute("errorMsg", "Giá sản phẩm phải lớn hơn 10000");
            return "redirect:/san-pham/add";
        }
        try{
            if (anhSP.isEmpty()) {
                return "redirect:/san-pham/index";
            }
            ThuongHieu th = thuongHieuRepo.findById(thuongHieu).orElse(null);
            String tenHienThi = tenSP.trim() + " " + th.getTen_thuong_hieu();
            boolean exists = sanPhamrepo.existsTenThuongHieu(tenHienThi, thuongHieu);
            if (exists) {
                redirectAttr.addFlashAttribute("errorMsg", "Sản phẩm '" + tenHienThi + "' đã tồn tại!");
                return "redirect:/san-pham/add";
            }
            String originalName = anhSP.getOriginalFilename();
            String ext = originalName.substring(originalName.lastIndexOf("."));
            String newFileName = UUID.randomUUID().toString() + ext;
            String uploadDir = "uploads/sanpham/";
            FileUploadUtil.saveFile(uploadDir, newFileName, anhSP);

            SanPham sp = new SanPham();
            sp.setMa(maSP);
            sp.setTen(tenHienThi);
            sp.setGia_ban(giaSP);
            sp.setLoai(loai);
            ThuongHieu thuongHieu1 = new ThuongHieu();
            thuongHieu1.setId_thuong_hieu(thuongHieu);
            sp.setThuongHieu(thuongHieu1);
            sp.setMoTa(moTa);
            sp.setTrangThai(false);
            sp.setAnh("/uploads/sanpham/" + newFileName);
            SanPham sanPhamNew = sanPhamrepo.save(sp);
            redirectAttr.addFlashAttribute("successMsg", "Thêm sản phẩm mới thành công!");
        }catch (Exception e){
            e.printStackTrace();
            redirectAttr.addFlashAttribute("errorMsg", "Lỗi khi thêm sản phẩm!");
        }
        return "redirect:/san-pham/index";
    }

    @PostMapping("/xoa/{id}")
    public String xoaSanPham(@PathVariable("id") Integer id) {
        sanPhamrepo.deleteById(id);
        return "redirect:/san-pham/index";
    }

    @GetMapping("/cap-nhat/{id}")
    public String showUpdateForm(@PathVariable Integer id, Model model) {
        SanPham sp = sanPhamrepo.findById(id).orElse(null);
        if (sp == null) {
            model.addAttribute("errorMsg", "Sản phẩm không tồn tại!");
            return "redirect:/san-pham/index";
        }
        String tenHienThi = sp.getTen();
        String brand = sp.getThuongHieu().getTen_thuong_hieu();
        String tenGoc = tenHienThi;
        if (tenHienThi.endsWith(brand)) {
            tenGoc = tenHienThi.substring(0, tenHienThi.length() - brand.length()).trim();
        }
        model.addAttribute("tenGoc", tenGoc);
        List<String> loai = sanPhamrepo.findDistinctLoai();
        model.addAttribute("loai", loai);
        model.addAttribute("thuongHieu", thuongHieuRepo.findAll());
        model.addAttribute("sp", sp);
        return "san_pham/update";
    }

    @PostMapping("/cap-nhat")
    public String updateSanPham(
            @RequestParam("id") Integer id,
            @RequestParam("ten") String tenGoc,
            @RequestParam(value = "giaSP", required = false) Double giaSP,
            @RequestParam("loai") String loai,
            @RequestParam(value = "thuongHieu", required = false) String thuongHieuStr,
            @RequestParam(value = "moTa", required = false) String moTa,
            @RequestParam(value = "anhFile", required = false) MultipartFile anhFile,
            RedirectAttributes redirectAttr
    ) {
        SanPham sp = sanPhamrepo.findById(id).orElse(null);
        if (sp == null) {
            redirectAttr.addFlashAttribute("errorMsg", "Không tìm thấy sản phẩm để cập nhật!");
            return "redirect:/san-pham/index";
        }
        if (tenGoc == null || tenGoc.trim().isEmpty()) {
            redirectAttr.addFlashAttribute("errorMsg", "Tên sản phẩm không được để trống!");
            return "redirect:/san-pham/cap-nhat/" + id;
        }
        if (giaSP == null || giaSP <= 9999) {
            redirectAttr.addFlashAttribute("errorMsg", "Giá sản phẩm phải hơn 10000 hoặc nhập không hợp lệ!");
            return "redirect:/san-pham/cap-nhat/" + id;
        }
        if (loai == null || loai.trim().isEmpty()) {
            redirectAttr.addFlashAttribute("errorMsg", "Vui lòng chọn loại sản phẩm!");
            return "redirect:/san-pham/cap-nhat/" + id;
        }
        if (thuongHieuStr == null || thuongHieuStr.trim().isEmpty()) {
            redirectAttr.addFlashAttribute("errorMsg", "Vui lòng chọn thương hiệu!");
            return "redirect:/san-pham/cap-nhat/" + id;
        }
        if (moTa == null || moTa.trim().isEmpty()) {
            redirectAttr.addFlashAttribute("errorMsg", "Mô tả sản phẩm không được để trống!");
            return "redirect:/san-pham/cap-nhat/" + id;
        }
        Integer thuongHieu = Integer.parseInt(thuongHieuStr);
        ThuongHieu th = thuongHieuRepo.findById(thuongHieu).orElse(null);
        if (th == null) {
            redirectAttr.addFlashAttribute("errorMsg", "Thương hiệu không tồn tại!");
            return "redirect:/san-pham/cap-nhat/" + id;
        }
        String tenMoi = tenGoc.trim() + " " + th.getTen_thuong_hieu();

        boolean exists = sanPhamrepo.existsTenThuongHieuAndIdNot(
                tenMoi,
                thuongHieu,
                id
        );
        if (exists) {
            redirectAttr.addFlashAttribute("errorMsg", "Sản phẩm '" + tenMoi + "' đã tồn tại!");
            return "redirect:/san-pham/cap-nhat/" + id;
        }
        try {
            if (anhFile != null && !anhFile.isEmpty()) {
                String fileName = UUID.randomUUID() + "_" + anhFile.getOriginalFilename();

                String uploadDir = "uploads/sanpham/";
                FileUploadUtil.saveFile(uploadDir, fileName, anhFile);

                sp.setAnh("/uploads/sanpham/" + fileName);
            }

            sp.setTen(tenMoi);
            sp.setGia_ban(giaSP);
            sp.setLoai(loai);
            sp.setMoTa(moTa.trim());
            ThuongHieu thuongHieu1 = thuongHieuRepo.findById(thuongHieu).orElse(null);
            if (thuongHieu1 == null) {
                redirectAttr.addFlashAttribute("errorMsg", "Thương hiệu không tồn tại!");
                return "redirect:/san-pham/cap-nhat/" + id;
            }
            sp.setThuongHieu(thuongHieu1);
            sanPhamrepo.save(sp);
            List<SanPhamChiTiet> danhSachSPCT = sanPhamChiTietRepo.findBySanPhamId(id);

            if (!danhSachSPCT.isEmpty()) {
                for (SanPhamChiTiet spct : danhSachSPCT) {
                    spct.setGia_ban(giaSP);
                }
                sanPhamChiTietRepo.saveAll(danhSachSPCT);

                redirectAttr.addFlashAttribute("successMsg",
                        "Cập nhật sản phẩm thành công!");
            } else {
                redirectAttr.addFlashAttribute("successMsg", "Cập nhật sản phẩm thành công!");
            }

        } catch (Exception e) {
            e.printStackTrace();
            redirectAttr.addFlashAttribute("errorMsg", "Lỗi khi cập nhật sản phẩm!");
            return "redirect:/san-pham/cap-nhat/" + id;
        }
        return "redirect:/san-pham/index";
    }

    @GetMapping("/tim-kiem")
    public String searchSanPham(@RequestParam("searchTen") String searchTen,
                                @RequestParam(value = "searchTrangThai", required = false) Boolean searchTrangThai,
                                @RequestParam(required = false) String loai,
                                @RequestParam(required = false) String thuongHieu,
                                @RequestParam(defaultValue = "0") int page,
                                RedirectAttributes redirectAttr,
                                Model model) {
        if (searchTen != null) {
            searchTen = searchTen
                    .trim()
                    .replaceAll("\\s+", " ");
            if (searchTen.isEmpty()) {
                searchTen = null;
            }
        }
        if (searchTen != null && searchTen.length()> 50) {
            redirectAttr.addFlashAttribute("errorMsg", "Tên sản phẩm quá dài, hãy thử tìm kiếm lại!");
            return "redirect:/san-pham/index";
        }
        Pageable pageable = PageRequest.of(page, 5);

        Page<SanPham> result = sanPhamrepo.searchAll(
                (searchTen == null || searchTen.isBlank()) ? null : searchTen,
                (loai == null || loai.isBlank()) ? null : loai,
                (thuongHieu == null || thuongHieu.isBlank()) ? null : thuongHieu,
                pageable
        );

        model.addAttribute("page", result);
        model.addAttribute("searchTen", searchTen);
        model.addAttribute("loai", loai);
        model.addAttribute("thuongHieu", thuongHieu);

        model.addAttribute("dsLoai", sanPhamrepo.findDistinctLoai());
        model.addAttribute("dsThuongHieu", sanPhamrepo.findDistinctThuongHieu());
        model.addAttribute("searchTrangThai", searchTrangThai);

        if (result.isEmpty()) {
            model.addAttribute("message", "Không tìm thấy sản phẩm phù hợp");
        }
        return "san_pham/index";
    }

    @GetMapping("/spct")
    public String showSPCT(@RequestParam("idSanPham") Integer idSanPham,
                           Model model) {
        model.addAttribute("idSanPham", idSanPham);


        List<SanPhamChiTiet> danhSachSanPhamChiTiet = sanPhamChiTietRepo.findBySanPhamId(idSanPham);
        model.addAttribute("danhSachSanPhamChiTiet", danhSachSanPhamChiTiet);

        return "san_pham/spct";
    }

    @GetMapping("/add-spct")
    public String addSPCT(
            @RequestParam("idSanPham") Integer idSanPham,
            Model model) {

        model.addAttribute("idSanPham", idSanPham);
        model.addAttribute("maSPCT", "SPCT" + (sanPhamChiTietService.count() + 1));

        model.addAttribute("mauSac", mauSacRepo.findAll());
        model.addAttribute("thuongHieu", thuongHieuRepo.findAll());
        model.addAttribute("kichCo", kichCoRepo.findAll());
        model.addAttribute("sanPham", sanPhamrepo.findById(idSanPham).orElse(null));

        model.addAttribute("sanPhamChiTietList",
                sanPhamChiTietRepo.findBySanPhamId(idSanPham));

        return "san_pham/add-spct";
    }

    @PostMapping("/add-spct")
    public String addSpctReal(
            @RequestParam Integer idSanPham,
            @RequestParam List<Integer> kichCoArr,
            @RequestParam List<Integer> mauSacArr,
            @RequestParam List<Double> giaArr,
            @RequestParam List<Integer> soLuongArr,
            MultipartHttpServletRequest request,
            RedirectAttributes redirectAttributes) {

        try {
            if (kichCoArr.isEmpty() || mauSacArr.isEmpty()
                    || giaArr.isEmpty() || soLuongArr.isEmpty()) {
                redirectAttributes.addFlashAttribute("errorMessage",
                        "❌ Dữ liệu gửi lên không hợp lệ!");
                return "redirect:/san-pham/spct?idSanPham=" + idSanPham;
            }
            sanPhamChiTietService.addVariants(
                    idSanPham, kichCoArr, mauSacArr, giaArr, soLuongArr
            );

//            Map<Integer, List<MultipartFile>> colorImagesMap = new HashMap<>();
//
//            Set<Integer> uniqueColors = new HashSet<>(mauSacArr);

//            for (Integer colorId : uniqueColors) {
//                String paramName = "colorImages_" + colorId;
//                List<MultipartFile> files = request.getFiles(paramName);
//                if (files != null && !files.isEmpty()) {
//                    // Loại bỏ file rỗng
//                    List<MultipartFile> validFiles = files.stream()
//                            .filter(f -> !f.isEmpty())
//                            .collect(Collectors.toList());
//                    if (!validFiles.isEmpty()) {
//                        colorImagesMap.put(colorId, validFiles);
//                    }
//                }
//            }
//
//            sanPhamChiTietService.addVariantsWithColorImages(
//                    idSanPham, kichCoArr, mauSacArr, giaArr, soLuongArr, colorImagesMap
//            );

            redirectAttributes.addFlashAttribute("successMessage", "✅ Thêm " + kichCoArr.size() + " biến thể thành công!");
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("errorMessage", "❌ Lỗi: " + e.getMessage());
        }

        return "redirect:/san-pham/spct?idSanPham=" + idSanPham;
    }


    @GetMapping("/sua-spct")
    public String showEditForm(@RequestParam("id") Integer id, Model model) {
        SanPhamChiTiet sanPhamChiTiet = sanPhamChiTietRepo.findById(id).orElse(null);
        model.addAttribute("sanPhamChiTiet", sanPhamChiTiet);
        model.addAttribute("danhSachThuongHieu", thuongHieuRepo.findAll());
        model.addAttribute("danhSachMauSac", mauSacRepo.findAll());
        model.addAttribute("danhSachThuongHieu", thuongHieuRepo.findAll());
        model.addAttribute("danhSachKichCo", kichCoRepo.findAll());
        return "san_pham/sua-spct";
    }

    @PostMapping("/cap-nhat-spct")
    public String capNhatSPCT(
            @RequestParam Integer id,
            @RequestParam Integer idSanPham,
            @RequestParam Double gia,
            @RequestParam Integer soLuong,
            @RequestParam(value = "anh", required = false) MultipartFile anh,
            Model model, RedirectAttributes redirectAttributes) {
        if (soLuong < 0 || soLuong > 10000) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "❌ Số lượng phải từ 0 đến 10.000!"
            );
            return "redirect:/san-pham/spct?idSanPham=" + idSanPham;
        }
        try {
            SanPhamChiTiet spct = sanPhamChiTietRepo.findById(id)
                    .orElseThrow(() -> new RuntimeException("Không tìm thấy biến thể!"));
            if (anh != null && !anh.isEmpty()) {

                String fileName = System.currentTimeMillis() + "_" + anh.getOriginalFilename();

                String uploadPath = "D:/product-images/";

                File folder = new File(uploadPath);
                if (!folder.exists()) folder.mkdirs();

                Path path = Paths.get(uploadPath + fileName);
                Files.write(path, anh.getBytes());

                spct.setAnhChinh("/images/products/" + fileName);
            }
            spct.setGia_ban(gia);
            spct.setSo_luong_ton(soLuong);
            sanPhamChiTietRepo.save(spct);

            redirectAttributes.addFlashAttribute("successMessage", "✅ Cập nhật biến thể thành công!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "❌ Lỗi: " + e.getMessage());
        }
        return "redirect:/san-pham/spct?idSanPham=" + idSanPham;
    }
    @PostMapping("/xoa-spct")
    public String xoaSPCT(
            @RequestParam Integer id,
            @RequestParam Integer idSanPham,
            RedirectAttributes redirectAttributes) {
        try {
            SanPhamChiTiet spct = sanPhamChiTietRepo.findById(id)
                    .orElseThrow(() -> new RuntimeException("Không tìm thấy biến thể!"));

            if (spct.getAnhChinh() != null && !spct.getAnhChinh().isEmpty()) {
                String filePath = "src/main/resources/static" + spct.getAnhChinh();
                try {
                    Files.deleteIfExists(Paths.get(filePath));
                } catch (IOException e) {
                    System.err.println("Không thể xóa file ảnh: " + e.getMessage());
                }
            }

            sanPhamChiTietRepo.deleteById(id);
            redirectAttributes.addFlashAttribute("successMessage", "✅ Xóa biến thể thành công!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "❌ Lỗi: " + e.getMessage());
        }

        return "redirect:/san-pham/spct?idSanPham=" + idSanPham;
    }
}
