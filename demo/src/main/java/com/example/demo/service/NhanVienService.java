package com.example.demo.service;

import com.example.demo.entity.NhanVien;
import com.example.demo.repository.NhanVienRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class NhanVienService {
    @Autowired
    NhanVienRepo nvRepo;

    // Lấy nv theo số trang, size để export
    public Page<NhanVien> getNhanVienByPage(int page, int size) {
        Pageable pageable = PageRequest.of(page - 1, size);
        return nvRepo.findAll(pageable);
    }

    public void saveAllNhanVien(List<NhanVien> nhanViens) {
        nvRepo.saveAll(nhanViens);
    }

    public void saveNhanVien(NhanVien nv) {
        nvRepo.save(nv);
    }

    public void changeStatus(Integer id) {
        NhanVien nv = nvRepo.findById(id).orElseThrow(() -> new RuntimeException("Nhân viên không tồn tại"));
        if (nv.getTrang_thai() == 1) {

            long activeCount = nvRepo.countActiveNhanVien();

            if (activeCount <= 1) {
                throw new RuntimeException("Hệ thống phải có ít nhất 1 nhân viên đang hoạt động!");
            }

            nv.setTrang_thai(0); // nghỉ việc
        } else {
            nv.setTrang_thai(1); // hoạt động lại
        }
        nvRepo.save(nv);
    }
}
