package com.example.demo.repository;

import com.example.demo.entity.HoaDon;
import com.example.demo.entity.KhachHang;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.sql.Date;
import java.time.LocalDate;
import java.util.List;

@Repository
public interface HoaDonRepo extends JpaRepository<HoaDon, Integer> {
    @Query("""
    SELECT hd
        FROM HoaDon hd
        WHERE hd.id_hoa_don = :idHoaDon 
    """)
    HoaDon findByIdHD(Integer idHoaDon);

    @Query("""
    SELECT hd
    FROM HoaDon hd
    WHERE hd.id_thanh_toan = 2 AND hd.id_loai_hoa_don = 1 AND hd.trangThaiDonHang.id_trang_thai_don_hang = 1
""")

    List<HoaDon> allHoaDonCho();

    @Query("""
    SELECT hd
    FROM HoaDon hd
    WHERE hd.ma_hd LIKE %:ma_hd%
""")
    List<HoaDon> findByMaHD(@Param("ma_hd") String ma_hd);

    @Query("""
        SELECT h FROM HoaDon h WHERE h.khachHang.email = :email
""")
    Page<HoaDon> findLstHoaDon(@Param("email") String email, Pageable pageable);

    @Query("""
        SELECT COALESCE(SUM(hd.tong_tien - hd.phi_van_chuyen), 0) 
        FROM HoaDon hd 
        WHERE hd.trangThaiDonHang.id_trang_thai_don_hang = 5 
        AND MONTH(hd.ngay_tao) = :month
        AND YEAR(hd.ngay_tao) = :year
    """)
    BigDecimal findTotalAmountByTrangThaiAndMonth(
            @Param("month") int month,
            @Param("year") int year
    );

    // THÊM: Lấy doanh thu theo ngày, tháng, năm cụ thể
    @Query("""
        SELECT COALESCE(SUM(hd.tong_tien - hd.phi_van_chuyen), 0) 
        FROM HoaDon hd 
        WHERE DAY(hd.ngay_tao) = :day 
        AND MONTH(hd.ngay_tao) = :month 
        AND YEAR(hd.ngay_tao) = :year
        AND hd.trangThaiDonHang.id_trang_thai_don_hang = 5
    """)
    Double findTotalAmountByDayMonthYear(
            @Param("day") int day,
            @Param("month") int month,
            @Param("year") int year
    );

    //tìm kiếm hóa đơn có trạng thái đã hoàn thành trong năm
    @Query("""
    SELECT COALESCE(SUM(hd.tong_tien - hd.phi_van_chuyen), 0) 
    FROM HoaDon hd 
    WHERE YEAR(hd.ngay_tao) = :year 
    AND hd.trangThaiDonHang.id_trang_thai_don_hang = 5
""")
    BigDecimal getTotalSumByYear(@Param("year") int year);

    // Truy vấn đếm số lượng hóa đơn có trạng thái đơn hàng = 5
    @Query("SELECT COUNT(hd) FROM HoaDon hd WHERE hd.trangThaiDonHang.id_trang_thai_don_hang = 5 " +
            "AND FUNCTION('YEAR', hd.ngay_tao) = FUNCTION('YEAR', CURRENT_DATE)")
    long donHangHoanThanh();

    // Truy vấn đếm số lượng hóa đơn có trạng thái đơn hàng = 3
    @Query("SELECT COUNT(hd) FROM HoaDon hd WHERE hd.trangThaiDonHang.id_trang_thai_don_hang = 3" +
            "AND FUNCTION('YEAR', hd.ngay_tao) = FUNCTION('YEAR', CURRENT_DATE)")
    long donHangDangGiao();

    // Truy vấn đếm số lượng hóa đơn có trạng thái đơn hàng = 6
    @Query("SELECT COUNT(hd) FROM HoaDon hd WHERE hd.trangThaiDonHang.id_trang_thai_don_hang = 6" +
            "AND FUNCTION('YEAR', hd.ngay_tao) = FUNCTION('YEAR', CURRENT_DATE)")
    long donHangBiHuy();

    @Query("SELECT SUM(h.tong_tien - h.phi_van_chuyen) FROM HoaDon h WHERE FUNCTION('DAY', h.ngay_tao) = :day AND h.trangThaiDonHang.id_trang_thai_don_hang = 5")
    Double findTotalAmountByDayAndStatus(int day);

    @Query("""
        SELECT COUNT(hd) 
        FROM HoaDon hd 
        WHERE hd.trangThaiDonHang.id_trang_thai_don_hang = 5 
        AND MONTH(hd.ngay_tao) = :month 
        AND YEAR(hd.ngay_tao) = :year
    """)
    long donHangHoanThanhThang(
            @Param("month") int month,
            @Param("year") int year
    );

    @Query("""
        SELECT COUNT(hd) 
        FROM HoaDon hd 
        WHERE hd.trangThaiDonHang.id_trang_thai_don_hang = 3 
        AND MONTH(hd.ngay_tao) = :month 
        AND YEAR(hd.ngay_tao) = :year
    """)
    long donHangDangGiaoThang(
            @Param("month") int month,
            @Param("year") int year
    );

    @Query("""
        SELECT COUNT(hd) 
        FROM HoaDon hd 
        WHERE hd.trangThaiDonHang.id_trang_thai_don_hang = 6 
        AND MONTH(hd.ngay_tao) = :month 
        AND YEAR(hd.ngay_tao) = :year
    """)
    long donHangBiHuyThang(
            @Param("month") int month,
            @Param("year") int year
    );

    @Query("""
        SELECT SUM(h.tong_tien - h.phi_van_chuyen) 
        FROM HoaDon h 
        WHERE DAY(h.ngay_tao) = :day 
        AND MONTH(h.ngay_tao) = :month
        AND YEAR(h.ngay_tao) = :year
        AND h.trangThaiDonHang.id_trang_thai_don_hang = 5
    """)
    Double findTotalAmountByDayMonthYearForCurrentMonth(
            @Param("day") int day,
            @Param("month") int month,
            @Param("year") int year
    );

    @Query("SELECT SUM(h.tong_tien - h.phi_van_chuyen) FROM HoaDon h WHERE h.trangThaiDonHang.id_trang_thai_don_hang = 5 AND h.ngay_tao = CURRENT_DATE")
    Double findTongTienHomNay();

    @Query("SELECT COUNT(h) FROM HoaDon h WHERE CAST(h.ngay_tao AS DATE) = CAST(GETDATE() AS DATE) AND h.trangThaiDonHang.id_trang_thai_don_hang = 5")
    Long demDonHangHoanThanhHomNay();

    @Query("SELECT COUNT(h) FROM HoaDon h WHERE CAST(h.ngay_tao AS DATE) = CAST(GETDATE() AS DATE) AND h.trangThaiDonHang.id_trang_thai_don_hang = 3")
    Long demDonHangDangGiaoHomNay();

    @Query("SELECT COUNT(h) FROM HoaDon h WHERE CAST(h.ngay_tao AS DATE) = CAST(GETDATE() AS DATE) AND h.trangThaiDonHang.id_trang_thai_don_hang = 6")
    Long demDonHangBiHuyHomNay();

    @Query("""
SELECT hd FROM HoaDon hd
LEFT JOIN hd.khachHang kh
LEFT JOIN hd.nhanVien nv
LEFT JOIN hd.trangThaiDonHang tt
WHERE

NOT (hd.id_loai_hoa_don = 1 AND tt.id_trang_thai_don_hang = 1)
AND (:ma_hd IS NULL OR hd.ma_hd LIKE %:ma_hd%)
AND (:tenKhach IS NULL OR kh.tenKhachHang LIKE %:tenKhach%)
AND (:tenNhanVien IS NULL OR nv.ten_nv LIKE %:tenNhanVien%)
AND (:loaiHoaDon IS NULL OR hd.id_loai_hoa_don = :loaiHoaDon)
ORDER BY hd.ngay_tao DESC, hd.id_hoa_don DESC
""")
    Page<HoaDon> timKiemMoiNhat(
            @Param("ma_hd") String ma_hd,
            @Param("tenKhach") String tenKhach,
            @Param("tenNhanVien") String tenNhanVien,
            @Param("loaiHoaDon") Integer loaiHoaDon,
            Pageable pageable
    );

    @Query("""
SELECT hd FROM HoaDon hd
LEFT JOIN hd.khachHang kh
LEFT JOIN hd.nhanVien nv
LEFT JOIN hd.trangThaiDonHang tt
WHERE

NOT (hd.id_loai_hoa_don = 1 AND tt.id_trang_thai_don_hang = 1)
AND (:ma_hd IS NULL OR hd.ma_hd LIKE %:ma_hd%)
AND (:tenKhach IS NULL OR kh.tenKhachHang LIKE %:tenKhach%)
AND (:tenNhanVien IS NULL OR nv.ten_nv LIKE %:tenNhanVien%)
AND (:loaiHoaDon IS NULL OR hd.id_loai_hoa_don = :loaiHoaDon)
ORDER BY hd.ngay_tao ASC, hd.id_hoa_don ASC
""")
    Page<HoaDon> timKiemCuNhat(
            @Param("ma_hd") String ma_hd,
            @Param("tenKhach") String tenKhach,
            @Param("tenNhanVien") String tenNhanVien,
            @Param("loaiHoaDon") Integer loaiHoaDon,
            Pageable pageable
    );

    @Query("""
SELECT h
FROM HoaDon h
JOIN h.trangThaiDonHang tt
WHERE NOT (h.id_loai_hoa_don = 1 AND tt.id_trang_thai_don_hang = 1)
ORDER BY h.ngay_tao DESC, h.id_hoa_don DESC
""")
    Page<HoaDon> findNewest(Pageable pageable);

    @Query("""
SELECT h
FROM HoaDon h
JOIN h.trangThaiDonHang tt
WHERE NOT (h.id_loai_hoa_don = 1 AND tt.id_trang_thai_don_hang = 1)
ORDER BY h.ngay_tao ASC, h.id_hoa_don ASC
""")
    Page<HoaDon> findOldest(Pageable pageable);

    @Query("""
SELECT hd FROM HoaDon hd
WHERE hd.email = :email
AND (:maHd IS NULL OR hd.ma_hd LIKE %:maHd%)
AND (:minTien IS NULL OR hd.tong_tien >= :minTien)
AND (:maxTien IS NULL OR hd.tong_tien <= :maxTien)
AND (:fromDate IS NULL OR hd.ngay_tao >= :fromDate)
AND (:toDate IS NULL OR hd.ngay_tao <= :toDate)
ORDER BY hd.ngay_tao DESC, hd.id_hoa_don DESC
""")
    Page<HoaDon> filterHoaDonKhachHangMoiNhat(
            @Param("email") String email,
            @Param("maHd") String maHd,
            @Param("minTien") Long minTien,
            @Param("maxTien") Long maxTien,
            @Param("fromDate") Date fromDate,
            @Param("toDate") Date toDate,
            Pageable pageable
    );
    @Query("""
SELECT hd FROM HoaDon hd
WHERE hd.email = :email
AND (:maHd IS NULL OR hd.ma_hd LIKE %:maHd%)
AND (:minTien IS NULL OR hd.tong_tien >= :minTien)
AND (:maxTien IS NULL OR hd.tong_tien <= :maxTien)
AND (:fromDate IS NULL OR hd.ngay_tao >= :fromDate)
AND (:toDate IS NULL OR hd.ngay_tao <= :toDate)
ORDER BY hd.ngay_tao ASC, hd.id_hoa_don ASC
""")
    Page<HoaDon> filterHoaDonKhachHangCuNhat(
            @Param("email") String email,
            @Param("maHd") String maHd,
            @Param("minTien") Long minTien,
            @Param("maxTien") Long maxTien,
            @Param("fromDate") Date fromDate,
            @Param("toDate") Date toDate,
            Pageable pageable
    );

    @Query("""
SELECT COALESCE(SUM(hd.tong_tien), 0)
FROM HoaDon hd
JOIN hd.trangThaiDonHang tt
WHERE hd.email = :email
AND tt.id_trang_thai_don_hang = 5
""")
    Double tongTienDaMua(@Param("email") String email);

    // Lấy tổng số đơn hàng trong tháng
    @Query(value = """
    SELECT COUNT(DISTINCT hd.id_hoa_don)
    FROM hoa_don hd
    WHERE MONTH(hd.ngay_tao) = :month
      AND YEAR(hd.ngay_tao) = :year
      AND hd.id_trang_thai_don_hang = 5
""", nativeQuery = true)
    Long getTotalOrdersByMonth(
            @Param("month") int month,
            @Param("year") int year
    );

    // Lấy tổng số đơn hàng trong năm
    @Query(value = """
    SELECT COUNT(DISTINCT hd.id_hoa_don)
    FROM hoa_don hd
    WHERE YEAR(hd.ngay_tao) = :year
      AND hd.id_trang_thai_don_hang = 5
""", nativeQuery = true)
    Long getTotalOrdersByYear(
            @Param("year") int year
    );

}