package com.example.demo.repository;

import com.example.demo.entity.KhachHang;
import com.example.demo.entity.NhanVien;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface NhanVienRepo extends JpaRepository<NhanVien, Integer> {
    @Query("SELECT n FROM NhanVien n WHERE n.email = :email")

    NhanVien findByEmail(String email);

    @Query("SELECT COUNT(n) FROM NhanVien n")
    long countNhanVien();

    @Query("SELECT n FROM NhanVien n WHERE " +
            "(:ma_nv IS NULL OR n.ma_nv LIKE %:ma_nv%) AND " +
            "(:ten_nv IS NULL OR n.ten_nv LIKE %:ten_nv%) AND " +
            "(:email IS NULL OR n.email LIKE %:email%) AND " +
            "(:sdt IS NULL OR n.sdt LIKE %:sdt%) AND " +
            "(:chuc_vu IS NULL OR n.chuc_vu = :chuc_vu) AND " +
            "(:trang_thai IS NULL OR n.trang_thai = :trang_thai)")
    Page<NhanVien> searchNhanVien(
            @Param("ma_nv") String ma_nv,
            @Param("ten_nv") String ten_nv,
            @Param("email") String email,
            @Param("sdt") String sdt,
            @Param("chuc_vu") String chuc_vu,
            @Param("trang_thai") Integer trang_thai,
            Pageable pageable);


    @Query("SELECT n.sdt FROM NhanVien n")
    List<String> findAllSdt();


    @Query("SELECT n.email FROM NhanVien n")
    List<String> findAllEmail();

    boolean existsByEmail(String email);
    boolean existsBySdt(String sdt);

    @Query("SELECT COUNT(n) FROM NhanVien n WHERE n.trang_thai = 1")
    long countActiveNhanVien();

}
