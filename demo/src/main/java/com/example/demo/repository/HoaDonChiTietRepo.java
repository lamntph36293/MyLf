package com.example.demo.repository;

import com.example.demo.entity.HoaDon;
import com.example.demo.entity.HoaDonChiTiet;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface HoaDonChiTietRepo extends JpaRepository<HoaDonChiTiet, Integer> {
    @Query("""
    SELECT hdct FROM HoaDonChiTiet hdct WHERE id_hoa_don = :idHoaDon
""")
    List<HoaDonChiTiet> getAllChiTietHDByIdHoaDon(Integer idHoaDon);

    @Query("""
        SELECT COUNT(hdct) 
        FROM HoaDonChiTiet hdct
        JOIN HoaDon hd ON hdct.id_hoa_don = hd.id_hoa_don
        WHERE hd.khachHang.id = :idKhachHang
        AND hdct.sanPhamChiTiet.sanPham.id = :idSanPham
        AND hd.trangThaiDonHang.id_trang_thai_don_hang >= 4
    """)
    long daMuaVaDaGiao(
            @Param("idKhachHang") Integer idKhachHang,
            @Param("idSanPham") Integer idSanPham
    );

    //code them
    @Query(value = """
        SELECT TOP 10 
            spct.id_san_pham_ct, 
            sp.ten_sp as ten_san_pham,
            ms.ten_mau_sac,
            kc.ten_kich_co,
            spct.so_luong_ton,
            SUM(hdct.soluong) as totalSold,
            SUM(hdct.thanh_tien) as totalRevenue
        FROM hoa_don_ct hdct
        JOIN san_pham_ct spct ON hdct.id_san_pham_ct = spct.id_san_pham_ct
        JOIN san_pham sp ON spct.id_san_pham = sp.id_san_pham
        LEFT JOIN mau_sac ms ON spct.id_mau_sac = ms.id_mau_sac
        LEFT JOIN kich_co kc ON spct.id_kich_co = kc.id_kich_co
        JOIN hoa_don hd ON hd.id_hoa_don = hdct.id_hoa_don
        WHERE CAST(hd.ngay_tao AS DATE) = CAST(GETDATE() AS DATE)
          AND hd.id_trang_thai_don_hang = 5
        GROUP BY spct.id_san_pham_ct, sp.ten_sp, ms.ten_mau_sac, 
                 kc.ten_kich_co, spct.so_luong_ton
        ORDER BY totalSold DESC, totalRevenue DESC
    """, nativeQuery = true)
    List<Object[]> getTopSellingProductsToday();

    // Lấy tổng số đơn bán trong ngày
    @Query(value = """
        SELECT COUNT(DISTINCT hd.id_hoa_don)
        FROM hoa_don hd
        JOIN hoa_don_ct hdct ON hd.id_hoa_don = hdct.id_hoa_don
        WHERE CAST(hd.ngay_tao AS DATE) = CAST(GETDATE() AS DATE)
          AND hd.id_trang_thai_don_hang = 5
    """, nativeQuery = true)
    Long getTotalOrdersToday();

    // Lấy tổng số lượng sản phẩm bán ra trong ngày
    @Query(value = """
        SELECT COALESCE(SUM(hdct.soluong), 0)
        FROM hoa_don_ct hdct
        JOIN hoa_don hd ON hd.id_hoa_don = hdct.id_hoa_don
        WHERE CAST(hd.ngay_tao AS DATE) = CAST(GETDATE() AS DATE)
          AND hd.id_trang_thai_don_hang = 5
    """, nativeQuery = true)
    Long getTotalProductsSoldToday();

    //Thong ke theo thang
    @Query(value = """
    SELECT TOP 10 
        spct.id_san_pham_ct as id, 
        sp.ten_sp as tenSanPham,
        ms.ten_mau_sac as mauSac,
        kc.ten_kich_co as kichCo,
        spct.so_luong_ton as soLuongTon,
        SUM(hdct.soluong) as totalSold,
        SUM(hdct.thanh_tien) as totalRevenue
    FROM hoa_don_ct hdct
    JOIN san_pham_ct spct ON hdct.id_san_pham_ct = spct.id_san_pham_ct
    JOIN san_pham sp ON spct.id_san_pham = sp.id_san_pham
    LEFT JOIN mau_sac ms ON spct.id_mau_sac = ms.id_mau_sac
    LEFT JOIN kich_co kc ON spct.id_kich_co = kc.id_kich_co
    JOIN hoa_don hd ON hd.id_hoa_don = hdct.id_hoa_don
    WHERE MONTH(hd.ngay_tao) = :month
      AND YEAR(hd.ngay_tao) = :year
      AND hd.id_trang_thai_don_hang = 5
    GROUP BY spct.id_san_pham_ct, sp.ten_sp, ms.ten_mau_sac, 
             kc.ten_kich_co, spct.so_luong_ton
    ORDER BY totalSold DESC, totalRevenue DESC
""", nativeQuery = true)
    List<Object[]> getTopSellingProductsByMonth(
            @Param("month") int month,
            @Param("year") int year
    );

    // Lấy tổng số lượng sản phẩm bán ra trong tháng
    @Query(value = """
    SELECT COALESCE(SUM(hdct.soluong), 0)
    FROM hoa_don_ct hdct
    JOIN hoa_don hd ON hd.id_hoa_don = hdct.id_hoa_don
    WHERE MONTH(hd.ngay_tao) = :month
      AND YEAR(hd.ngay_tao) = :year
      AND hd.id_trang_thai_don_hang = 5
""", nativeQuery = true)
    Long getTotalProductsSoldByMonth(
            @Param("month") int month,
            @Param("year") int year
    );


    // Thống kê sản phẩm theo năm
    @Query(value = """
    SELECT TOP 10 
        spct.id_san_pham_ct as id, 
        sp.ten_sp as tenSanPham,
        ms.ten_mau_sac as mauSac,
        kc.ten_kich_co as kichCo,
        spct.so_luong_ton as soLuongTon,
        SUM(hdct.soluong) as totalSold,
        SUM(hdct.thanh_tien) as totalRevenue
    FROM hoa_don_ct hdct
    JOIN san_pham_ct spct ON hdct.id_san_pham_ct = spct.id_san_pham_ct
    JOIN san_pham sp ON spct.id_san_pham = sp.id_san_pham
    LEFT JOIN mau_sac ms ON spct.id_mau_sac = ms.id_mau_sac
    LEFT JOIN kich_co kc ON spct.id_kich_co = kc.id_kich_co
    JOIN hoa_don hd ON hd.id_hoa_don = hdct.id_hoa_don
    WHERE YEAR(hd.ngay_tao) = :year
      AND hd.id_trang_thai_don_hang = 5
    GROUP BY spct.id_san_pham_ct, sp.ten_sp, ms.ten_mau_sac, 
             kc.ten_kich_co, spct.so_luong_ton
    ORDER BY totalSold DESC, totalRevenue DESC
""", nativeQuery = true)
    List<Object[]> getTopSellingProductsByYear(
            @Param("year") int year
    );

    // Lấy tổng số lượng sản phẩm bán ra trong năm
    @Query(value = """
    SELECT COALESCE(SUM(hdct.soluong), 0)
    FROM hoa_don_ct hdct
    JOIN hoa_don hd ON hd.id_hoa_don = hdct.id_hoa_don
    WHERE YEAR(hd.ngay_tao) = :year
      AND hd.id_trang_thai_don_hang = 5
""", nativeQuery = true)
    Long getTotalProductsSoldByYear(
            @Param("year") int year
    );
}