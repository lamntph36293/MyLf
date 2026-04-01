package com.example.demo.repository;

import com.example.demo.entity.HoaDon;
import com.example.demo.entity.MauSac;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface MauSacRepo extends JpaRepository<MauSac, Integer> {
    @Override
    List<MauSac> findAll();


    //    List<MauSac> findByTenMauSacContainingIgnoreCase(String tenMauSac);
    @Query("""
    SELECT ms
    FROM MauSac ms
    WHERE ms.ten_mau_sac LIKE %:ten_mau_sac%
""")
    List<MauSac> findTenMau(@Param("ten_mau_sac") String ten_mau_sac);


    @Query("SELECT CASE WHEN COUNT(m) > 0 THEN TRUE ELSE FALSE END " +
            "FROM MauSac m WHERE m.ten_mau_sac = :tenMauSac")
    boolean existsByTenMauSac(@Param("tenMauSac") String tenMauSac);

    // Lấy danh sách màu sắc theo mã sản phẩm
    @Query("""
        SELECT DISTINCT spct.mauSac FROM SanPhamChiTiet spct
        JOIN spct.sanPham sp
        WHERE sp.ma = :maSanPham
        AND spct.so_luong_ton > 0
        AND spct.trang_thai = 0
        ORDER BY spct.mauSac.ten_mau_sac
    """)
    List<MauSac> findMauSacsBySanPhamMa(@Param("maSanPham") String maSanPham);
}

