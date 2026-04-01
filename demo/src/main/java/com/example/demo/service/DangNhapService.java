package com.example.demo.service;

import com.example.demo.entity.KhachHang;
import com.example.demo.entity.NhanVien;
import com.example.demo.repository.KhachHangRepository;
import com.example.demo.repository.NhanVienRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class DangNhapService {
    @Autowired
    private NhanVienRepo nhanVienRepo;

    @Autowired
    private KhachHangRepository khachHangRepository;



    @Autowired
    private JavaMailSender mailSender;

    public void register(KhachHang khachHang) {
        khachHang.setMaKhachHang(generateMaKh());
        khachHang.setTrangThai(0); //
        khachHangRepository.save(khachHang);
    }

    public boolean loginKH(String email, String matKhau) {
        KhachHang khachHang = khachHangRepository.findByEmail(email);
        return khachHang != null && khachHang.getMatKhau().equals(matKhau);
    }

    public boolean loginNV(String email, String matKhau) {
        NhanVien nhanVien = nhanVienRepo.findByEmail(email);
        return nhanVien != null && nhanVien.getMat_khau().equals(matKhau);
    }

    private String generateMaKh() {
        Optional<KhachHang> lastKhachHang = khachHangRepository.findTopByOrderByIdDesc();
        if (lastKhachHang.isPresent()) {
            String lastMaKh = lastKhachHang.get().getMaKhachHang();
            int nextId = Integer.parseInt(lastMaKh.substring(2)) + 1; // Lấy so sau 'KH'
            return String.format("KH%03d", nextId); // Định dạng lại theo makh KH001, ....
        } else {
            return "KH001";
        }
    }
    //check email đã tồn tại
    public boolean isEmailExists(String email) {
        return khachHangRepository.findByEmail(email) != null;
    }

    public boolean isPhoneExists(String sdt) {

        return khachHangRepository.findBySdt(sdt) != null;
    }

    public void sendResetEmail(KhachHang khachHang) {
        String to = khachHang.getEmail();
        String subject = "Khôi phục mật khẩu";

        // Lấy mật khẩu từ đối tượng KhachHang
        String matKhau = khachHang.getMatKhau();

        String body = " OMEN SHOP chào " + khachHang.getTenKhachHang() + ",\n\n" +
                "Mật khẩu của bạn là: " + matKhau + "\n\n" +
                "Cảm ơn bạn.";

        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(to);
        message.setSubject(subject);
        message.setText(body);
        mailSender.send(message);
    }

    public void sendResetEmailForNhanVien(NhanVien nhanVien) {
        String to = nhanVien.getEmail();
        String subject = "Khôi phục mật khẩu - OMEN SHOP";
        String matKhau = nhanVien.getMat_khau();

        String body = "OMEN SHOP chào " + nhanVien.getTen_nv() + ",\n\n" +
                "Mật khẩu của bạn là: " + matKhau + "\n\n" +
                "Cảm ơn bạn.";

        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(to);
        message.setSubject(subject);
        message.setText(body);
        mailSender.send(message);
    }
}