package com.example.demo.repository;

import com.example.demo.entity.SanPham;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface SanPhamRepository extends JpaRepository<SanPham, Integer> {

    List<SanPham> findByMaContainingAndTrangThai(String ma, Boolean trangThai);

    List<SanPham> findByTenContainingAndTrangThai(String ten, Boolean trangThai);

    List<SanPham> findByTrangThai(Boolean trangThai);

    Page<SanPham> findByTenContainingAndTrangThai(String ten, Boolean trangThai, Pageable pageable);

    @Query("""
SELECT sp FROM SanPham sp WHERE sp.id = :idSanPham
""")
    SanPham find1BySanPhamId(@Param("idSanPham") Integer idSanPham);

    Page<SanPham> findByTenContaining(String ten, Pageable pageable);

    List<SanPham> findByTrangThaiFalse();

    @Query("""
    SELECT DISTINCT sp.loai
    FROM SanPham sp
    ORDER BY sp.loai
""")
    List<String> findDistinctLoai();

    @Query("""
    SELECT DISTINCT sp.thuongHieu.ten_thuong_hieu
    FROM SanPham sp
    ORDER BY sp.thuongHieu.ten_thuong_hieu
""")
    List<String> findDistinctThuongHieu();

    @Query("""
    SELECT sp
    FROM SanPham sp
    WHERE sp.loai = :loaiSP AND sp.trangThai = FALSE 
    """)
    List<SanPham> findByLoaiSP(@Param("loaiSP") String loaiSP);

    @Query("SELECT COUNT(sp) FROM SanPham sp")
    long countAll();

    // Truy vấn tùy chỉnh để tìm sản phẩm theo tên
    @Query("SELECT sp FROM SanPham sp WHERE sp.ten LIKE %:tenSp%")
    List<SanPham> findByTenSp(@Param("tenSp") String tenSp);

    @Query("SELECT sp.anh FROM SanPham sp WHERE sp.id = :id GROUP BY sp.anh")
    List<String> findAnhKhongTrung(@Param("id") int idSanPham);

    @Query("SELECT sp.ten FROM SanPham sp WHERE sp.id = :id")
    List<String> findTenById(@Param("id") int idSanPham);

    SanPham findByMa(String ma); // Tìm sản phẩm theo mã

    Page<SanPham> findByMaContaining(String ma, Pageable pageable);

    Page<SanPham> findByTrangThaiFalse(Pageable pageable);

    @Query("SELECT sp FROM SanPham sp WHERE LOWER(sp.ten) LIKE LOWER(CONCAT('%', :ten, '%')) AND sp.trangThai = false")
    Page<SanPham> findByTenContainingAndTrangThaiFalse(@Param("ten") String ten, Pageable pageable);
    Page<SanPham> findByLoaiAndTrangThaiFalse(String loai, Pageable pageable);
    @Query("SELECT sp FROM SanPham sp JOIN sp.thuongHieu th WHERE th.ten_thuong_hieu = :tenThuongHieu AND sp.trangThai = false")
    Page<SanPham> findByThuongHieuNameAndTrangThaiFalse(@Param("tenThuongHieu") String tenThuongHieu, Pageable pageable);

    @Query("""
    SELECT CASE WHEN COUNT(sp) > 0 THEN true ELSE false END
    FROM SanPham sp
    WHERE sp.ten = :ten
      AND sp.thuongHieu.id_thuong_hieu = :idThuongHieu
""")
    boolean existsTenThuongHieu(@Param("ten") String ten,
                                @Param("idThuongHieu") Integer idThuongHieu);
    @Query("""
    SELECT CASE WHEN COUNT(sp) > 0 THEN true ELSE false END
    FROM SanPham sp
    WHERE sp.ten = :ten
      AND sp.thuongHieu.id_thuong_hieu = :idThuongHieu
      AND sp.id <> :id
""")
    boolean existsTenThuongHieuAndIdNot(@Param("ten") String ten,
                                        @Param("idThuongHieu") Integer idThuongHieu,
                                        @Param("id") Integer id);

    @Query("""
        SELECT DISTINCT sp FROM SanPham sp
        JOIN sp.sanPhamChiTiets spct
        WHERE spct.gia_ban BETWEEN :giaMin AND :giaMax
        AND sp.trangThai = FALSE
        AND spct.so_luong_ton > 0
    """)
    Page<SanPham> findByGiaBanBetween(
            @Param("giaMin") Double giaMin,
            @Param("giaMax") Double giaMax,
            Pageable pageable);


    @Query("""
        SELECT DISTINCT sp FROM SanPham sp
        JOIN sp.sanPhamChiTiets spct
        WHERE (:tenSanPham IS NULL OR LOWER(sp.ten) LIKE LOWER(CONCAT('%', :tenSanPham, '%')))
        AND (:thuongHieuId IS NULL OR sp.thuongHieu.id_thuong_hieu = :thuongHieuId)
        AND spct.gia_ban BETWEEN :giaMin AND :giaMax
        AND sp.trangThai = FALSE
        AND spct.so_luong_ton > 0
    """)
    Page<SanPham> findByFilters(
            @Param("tenSanPham") String tenSanPham,
            @Param("thuongHieuId") Integer thuongHieuId,
            @Param("giaMin") Double giaMin,
            @Param("giaMax") Double giaMax,
            Pageable pageable);

    @Query("""
SELECT sp FROM SanPham sp
JOIN sp.thuongHieu th
WHERE (:ten IS NULL OR LOWER(sp.ten) LIKE LOWER(CONCAT('%', :ten, '%')))
  AND (:loai IS NULL OR sp.loai = :loai)
  AND (:thuongHieu IS NULL OR th.ten_thuong_hieu = :thuongHieu)
""")
    Page<SanPham> searchAll(
            @Param("ten") String ten,
            @Param("loai") String loai,
            @Param("thuongHieu") String thuongHieu,
            Pageable pageable
    );
}
