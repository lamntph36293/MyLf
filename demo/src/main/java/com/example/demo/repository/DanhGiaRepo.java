package com.example.demo.repository;

import com.example.demo.entity.DanhGia;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface DanhGiaRepo extends JpaRepository<DanhGia, Integer> {
    List<DanhGia> findBySanPhamIdOrderByNgayTaoDesc(Integer idSanPham);

    Optional<DanhGia> findByKhachHangIdAndSanPhamId(
            Integer idKhachHang,
            Integer idSanPham
    );

    boolean existsByKhachHangIdAndSanPhamId(
            Integer idKhachHang,
            Integer idSanPham
    );
}
