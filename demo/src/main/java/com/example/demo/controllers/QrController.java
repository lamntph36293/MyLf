    package com.example.demo.controllers;

    import com.example.demo.entity.SanPham;
    import com.example.demo.entity.SanPhamChiTiet;
    import com.example.demo.repository.SanPhamChiTietRepo;
    import com.example.demo.repository.SanPhamRepository;
    import com.google.zxing.BarcodeFormat;
    import com.google.zxing.WriterException;
    import com.google.zxing.qrcode.QRCodeWriter;
    import com.google.zxing.client.j2se.MatrixToImageWriter;
    import com.google.zxing.common.BitMatrix;
    import org.springframework.beans.factory.annotation.Autowired;
    import org.springframework.stereotype.Controller;
    import org.springframework.web.bind.annotation.GetMapping;

    import jakarta.servlet.http.HttpServletResponse;
    import org.springframework.web.bind.annotation.RequestParam;
    import org.springframework.web.bind.annotation.ResponseBody;

    import java.io.ByteArrayOutputStream;
    import java.io.IOException;
    import java.util.Base64;
    import java.util.List;
    import java.util.Map;

    @Controller
    public class QrController {

        @Autowired
        private SanPhamRepository sanPhamRepository;

        @Autowired
        private SanPhamChiTietRepo sanPhamChiTietRepo;

        @GetMapping("/san-pham-qr")
        @ResponseBody
        public String generateQRCode(@RequestParam String ma) throws WriterException, IOException {
            SanPham sp = sanPhamRepository.findByMa(ma);
            if (sp == null) {
                return "ok";
            }

            // Dữ liệu cần encode vào QR
            String qrData = sp.getMa();  // hoặc URL nếu bạn muốn

            QRCodeWriter qrCodeWriter = new QRCodeWriter();
            BitMatrix bitMatrix = qrCodeWriter.encode(qrData, BarcodeFormat.QR_CODE, 250, 250);

            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            MatrixToImageWriter.writeToStream(bitMatrix, "PNG", baos);

            byte[] qrBytes = baos.toByteArray();

            return Base64.getEncoder().encodeToString(qrBytes); // <- return QR Base64 PNG
        }
    }
