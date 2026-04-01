package com.example.demo.TestQr;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class TestQrController {

    private final QRCodeRepo repo;

    public TestQrController(QRCodeRepo repo) {
        this.repo = repo;
    }

    @GetMapping("/qr")
    public String qrPage() {
        return "QR/qr-page";
    }

    @PostMapping("/generate-qr")
    public String generateQR(@RequestParam("inputText") String input, Model model) {
        try {
            // tạo QR Base64
            String qrBase64 = QRCodeGenerator.generateBase64QRCode(input);

            // lưu DB
            repo.save(new QRCodeEntity(input, null));

            model.addAttribute("qrBase64", qrBase64);
            model.addAttribute("content", input);

        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "Lỗi tạo QR!");
        }

        return "QR/qr-page";
    }

    @PostMapping("/check-qr")
    @ResponseBody
    public String checkQR(@RequestParam("qrCode") String qrCode) {
        if (repo.findById(qrCode).isPresent()) {
            return "QR tồn tại: " + qrCode;
        } else {
            return "QR không tồn tại!";
        }
    }
}
