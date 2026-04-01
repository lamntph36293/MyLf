package com.example.demo.repository;

import com.example.demo.entity.KhachHang;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface KhachHangRepository extends JpaRepository<KhachHang, Integer> {
    @Query("""
    SELECT kh FROM KhachHang kh WHERE kh.id = :idKhachHang
""")
    KhachHang findByIdKH(Integer idKhachHang);

    @Query("SELECT k FROM KhachHang k WHERE k.sdt = :sdt")
    KhachHang findBySdt(@Param("sdt") String sdt);

    @Override
    List<KhachHang> findAll();
    // -- Tìm kiếm --
    List<KhachHang> findBySdtContaining(String sdt);
    // Check trùng mã khách hàng
    boolean existsByMaKhachHang(String maKhachHang);

    KhachHang findByEmail(String email);

    Optional<KhachHang> findTopByOrderByIdDesc(); // xep id theo thu tu giam dan

    @Query("SELECT k.sdt FROM KhachHang k")
    List<String> findAllSdt();

    @Query("SELECT k.email FROM KhachHang k")
    List<String> findAllEmail();

    @Query("SELECT COUNT(k) FROM KhachHang k")
    long countKhachHang();

    boolean existsBySdt(String sdt);
    boolean existsByEmail(String email);
    boolean existsByEmailAndIdNot(String email, Integer id);
    boolean existsBySdtAndIdNot(String sdt, Integer id);

    // Search bán online
    @Query("SELECT k FROM KhachHang k WHERE k.sdt LIKE %:sdt%")
    Page<KhachHang> findBySdtContaining(@Param("sdt") String sdt, Pageable pageable);
    // Search quản lý
    @Query("SELECT k FROM KhachHang k WHERE " +
            "(:maKhachHang IS NULL OR k.maKhachHang LIKE %:maKhachHang%) AND " +
            "(:tenKhachHang IS NULL OR k.tenKhachHang LIKE %:tenKhachHang%) AND " +
            "(:email IS NULL OR k.email LIKE %:email%) AND " +
            "(:sdt IS NULL OR k.sdt LIKE %:sdt%) AND " +
            "(:gioiTinh IS NULL OR k.gioiTinh = :gioiTinh) AND " +
            "(:trangThai IS NULL OR k.trangThai = :trangThai)")
    Page<KhachHang> searchKhachHang(
            @Param("maKhachHang") String maKhachHang,
            @Param("tenKhachHang") String tenKhachHang,
            @Param("email") String email,
            @Param("sdt") String sdt,
            @Param("gioiTinh") String gioiTinh,
            @Param("trangThai") Integer trangThai,
            Pageable pageable);
}
