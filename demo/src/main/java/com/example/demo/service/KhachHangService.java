package com.example.demo.service;

import com.example.demo.entity.KhachHang;
import com.example.demo.repository.KhachHangRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

@Service
public class KhachHangService {
    @Autowired
    KhachHangRepository khRepo;

    public Page<KhachHang> getKhachHangByPage(int page, int size) {
        Pageable pageable = PageRequest.of(page - 1, size);
        return khRepo.findAll(pageable);
    }
    public Page<KhachHang> searchKhachHang(
            String maKhachHang,
            String tenKhachHang,
            String email,
            String sdt,
            String gioiTinh,
            Integer trangThai,
            int page,
            int size) {

        Pageable pageable = PageRequest.of(page - 1, size);
        return khRepo.searchKhachHang(
                maKhachHang, tenKhachHang, email, sdt,
                gioiTinh, trangThai,
                pageable
        );
    }

    public void changeStatus(Integer id) {
        KhachHang kh = khRepo.findById(id).orElseThrow(() -> new RuntimeException("Khách hàng không tồn tại"));
        kh.setTrangThai(kh.getTrangThai() == 1 ? 0 : 1);
        khRepo.save(kh);
    }
}
