package com.example.demo.service;

import com.example.demo.entity.SanPham;
import com.example.demo.entity.SanPhamChiTiet;
import com.example.demo.repository.KichCoRepo;
import com.example.demo.repository.MauSacRepo;
import com.example.demo.repository.SanPhamChiTietRepo;
import com.example.demo.repository.SanPhamRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@Service
public class SanPhamChiTietService {
    @Autowired
    private SanPhamChiTietRepo spctRepo;

    @Autowired
    private SanPhamRepository sanPhamRepo;

    @Autowired
    private KichCoRepo kichCoRepo;

    @Autowired
    private MauSacRepo mauSacRepo;
    @Value("${product.images.path}")
    private String uploadDir;

    public long count() {
        return spctRepo.countAll();
    }

    public void addVariantsWithColorImages(
            Integer idSanPham,
            List<Integer> kichCoArr,
            List<Integer> mauSacArr,
            List<Double> giaArr,
            List<Integer> soLuongArr,
            Map<Integer, List<MultipartFile>> colorImagesMap) throws IOException {

        if (kichCoArr.size() != mauSacArr.size()
                || giaArr.size() != soLuongArr.size()
                || kichCoArr.size() != giaArr.size()) {
            throw new RuntimeException("Dữ liệu không khớp! Vui lòng thử lại.");
        }

        File folder = new File(uploadDir);
        if (!folder.exists()) {
            folder.mkdirs();
        }

        SanPham sanPham = sanPhamRepo.getReferenceById(idSanPham);

        for (int i = 0; i < kichCoArr.size(); i++) {
            Integer kichCoId = kichCoArr.get(i);
            Integer mauSacId = mauSacArr.get(i);

            boolean exists = spctRepo.existsBySanPhamIdAndKichCoIdAndMauSacId(
                    idSanPham, kichCoId, mauSacId
            );

            if (exists) continue;

            List<MultipartFile> colorImages = colorImagesMap.get(mauSacId);
            String anhChinh = null;

            if (colorImages != null && !colorImages.isEmpty()) {
                MultipartFile firstImage = colorImages.get(0);
                if (!firstImage.isEmpty()) {
                    String originalFilename = firstImage.getOriginalFilename();
                    String extension = "";
                    int lastDotIndex = originalFilename.lastIndexOf('.');
                    if (lastDotIndex > 0) {
                        extension = originalFilename.substring(lastDotIndex); // .jpg, .png...
                    }

                    String sanitizedFileName = System.currentTimeMillis()
                            + "_"
                            + UUID.randomUUID().toString().substring(0, 8)
                            + extension.toLowerCase();

                    Path filePath = Paths.get(uploadDir + sanitizedFileName);

                    Files.copy(firstImage.getInputStream(), filePath);
                    anhChinh = "/images/products/" + sanitizedFileName;

                    System.out.println("✅ Saved image: " + anhChinh);

                }
            } else {
                System.out.println("❌ No images found for color " + mauSacId);
            }

            SanPhamChiTiet spct = new SanPhamChiTiet();
            spct.setMa_spct(generateMaSPCT());
            spct.setSanPham(sanPham);
            spct.setKichCo(kichCoRepo.getReferenceById(kichCoId));
            spct.setMauSac(mauSacRepo.getReferenceById(mauSacId));
            spct.setGia_ban(giaArr.get(i));
            spct.setSo_luong_ton(soLuongArr.get(i));
            spct.setTrang_thai(0);
            spct.setAnhChinh(anhChinh); // Lưu ảnh

            spctRepo.save(spct);
        }
    }
    public void addVariants(
            Integer idSanPham,
            List<Integer> kichCoArr,
            List<Integer> mauSacArr,
            List<Double> giaArr,
            List<Integer> soLuongArr) {

        if (kichCoArr.size() != mauSacArr.size()
                || giaArr.size() != soLuongArr.size()
                || kichCoArr.size() != giaArr.size()) {
            throw new RuntimeException("Dữ liệu không khớp! Vui lòng thử lại.");
        }

        SanPham sanPham = sanPhamRepo.getReferenceById(idSanPham);

        String anhChinh = sanPham.getAnh();

        for (int i = 0; i < kichCoArr.size(); i++) {

            Integer kichCoId = kichCoArr.get(i);
            Integer mauSacId = mauSacArr.get(i);

            boolean exists = spctRepo.existsBySanPhamIdAndKichCoIdAndMauSacId(
                    idSanPham, kichCoId, mauSacId
            );

            if (exists) continue;

            SanPhamChiTiet spct = new SanPhamChiTiet();
            spct.setMa_spct(generateMaSPCT());
            spct.setSanPham(sanPham);
            spct.setKichCo(kichCoRepo.getReferenceById(kichCoId));
            spct.setMauSac(mauSacRepo.getReferenceById(mauSacId));
            spct.setGia_ban(giaArr.get(i));
            spct.setSo_luong_ton(soLuongArr.get(i));
            spct.setTrang_thai(0);

            spct.setAnhChinh(anhChinh);

            spctRepo.save(spct);
        }
    }

    private String generateMaSPCT() {
        return "SPCT" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }
}