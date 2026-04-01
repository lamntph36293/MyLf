package com.example.demo.repository;

import com.example.demo.entity.KichCo;
import com.example.demo.entity.MauSac;
import com.example.demo.entity.ThuongHieu;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface KichCoRepo extends JpaRepository<KichCo, Integer> {
    @Override
    List<KichCo> findAll();

    @Query("""
    SELECT kc
    FROM KichCo kc
    WHERE kc.ten_kich_co LIKE %:ten_kich_co%
""")
    List<KichCo> findKichCo(@Param("ten_kich_co") String ten_kich_co);


    @Query("SELECT CASE WHEN COUNT(k) > 0 THEN TRUE ELSE FALSE END " +
            "FROM KichCo k WHERE k.ten_kich_co = :tenKichCo")
    boolean existsByTenKichCo(@Param("tenKichCo") String tenKichCo);

    // Lấy danh sách kích cỡ theo mã sản phẩm
    @Query("""
        SELECT DISTINCT spct.kichCo FROM SanPhamChiTiet spct
        JOIN spct.sanPham sp
        WHERE sp.ma = :maSanPham
        AND spct.so_luong_ton > 0
        AND spct.trang_thai = 0
        ORDER BY spct.kichCo.ten_kich_co
    """)
    List<KichCo> findKichCosBySanPhamMa(@Param("maSanPham") String maSanPham);
}
