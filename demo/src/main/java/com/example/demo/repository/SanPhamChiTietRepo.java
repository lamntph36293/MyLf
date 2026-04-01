package com.example.demo.repository;
import com.example.demo.entity.*;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface SanPhamChiTietRepo extends JpaRepository<SanPhamChiTiet, Integer> {
    @Query("""
    SELECT spct FROM SanPhamChiTiet spct
    	JOIN SanPham sp on spct.sanPham.id = sp.id
    	WHERE  sp.trangThai = FALSE AND spct.trang_thai = 0
""")
    List<SanPhamChiTiet> findAllSP();

    @Query("""
SELECT spct FROM SanPhamChiTiet spct WHERE spct.sanPham.id = :idSanPham and spct.trang_thai = 0
""")

    List<SanPhamChiTiet> findBySanPhamId(@Param("idSanPham") Integer idSanPham);


    @Query("SELECT spct FROM SanPhamChiTiet spct WHERE spct.sanPham.ma = :maSanPham")
    List<SanPhamChiTiet> findBySanPhamIdd(@Param("maSanPham") String maSanPham);

    @Query("SELECT DISTINCT spct.thuongHieu FROM SanPham spct WHERE spct.id = :sanPhamId")
    List<ThuongHieu> findDistinctThuongHieuBySanPhamId(@Param("sanPhamId") Integer sanPhamId);


    @Query("""
SELECT spct FROM SanPhamChiTiet spct WHERE spct.id_san_pham_ct = :idSanPhamChiTiet
""")
    SanPhamChiTiet findBySanPhamChiTietId(@Param("idSanPhamChiTiet") Integer idSanPhamChiTiet);

    @Query("""
        SELECT spct FROM SanPhamChiTiet spct WHERE spct.id_san_pham_ct IN :idSanPhamChiTiet
""")
    List<SanPhamChiTiet> findBySanPhamChiTietIds(@Param("idSanPhamChiTiet") List<Integer> idSanPhamChiTiet);

    @Query("SELECT COUNT(spct) FROM SanPhamChiTiet spct")
    long countAll();

    @Query("SELECT CASE WHEN COUNT(spct) > 0 THEN TRUE ELSE FALSE END " +
            "FROM SanPhamChiTiet spct WHERE spct.mauSac.id_mau_sac = :mauSacId")
    boolean existsByMauSac(@Param("mauSacId") Integer mauSacId);

    @Query("SELECT CASE WHEN COUNT(sp) > 0 THEN TRUE ELSE FALSE END " +
            "FROM SanPhamChiTiet sp WHERE sp.kichCo.id_kich_co = :idKichCo")
    boolean existsByKichCo(@Param("idKichCo") Integer idKichCo);

    // Lấy danh sách KichCo không trùng theo id sản phẩm
    @Query("SELECT DISTINCT spct.kichCo FROM SanPhamChiTiet spct WHERE spct.sanPham.id = :idSanPham")
    List<KichCo> findKichCoKhongTrung(@Param("idSanPham") Integer idSanPham);

    // Lấy danh sách màu theo sản phẩm + kích cỡ
    @Query("SELECT DISTINCT spct.mauSac FROM SanPhamChiTiet spct WHERE spct.sanPham.id = :idSanPham AND spct.kichCo.id = :idKichCo")
    List<MauSac> findMauTheoSize(@Param("idSanPham") Integer idSanPham,
                                 @Param("idKichCo") Integer idKichCo);

    @Query("""
    SELECT COUNT(spct)
    FROM SanPhamChiTiet spct
    WHERE spct.sanPham.id = :idSp
    AND spct.kichCo.id = :idKichCo
    AND spct.mauSac.id = :idMau
""")
    int checkTonTai(@Param("idSp") Integer idSanPham,
                    @Param("idKichCo") Integer idKichCo,
                    @Param("idMau") Integer idMau);



    @Query("SELECT spct FROM SanPhamChiTiet spct WHERE spct.sanPham.ma = :ma AND spct.so_luong_ton > 0")
    Page<SanPhamChiTiet> findByMaSanPhamContaining(@Param("ma") String ma, Pageable pageable);

    @Query("SELECT spct FROM SanPhamChiTiet spct WHERE spct.so_luong_ton > 0")
    Page<SanPhamChiTiet> findAllAvailable(Pageable pageable);

    @Query("SELECT DISTINCT sp FROM SanPhamChiTiet spct JOIN spct.sanPham sp WHERE spct.so_luong_ton > 0")
    Page<SanPham> findAllSanPham(Pageable pageable);


    @Query("""
        SELECT CASE WHEN COUNT(spct) > 0 THEN TRUE ELSE FALSE END 
        FROM SanPhamChiTiet spct 
        WHERE spct.sanPham.id = :sanPhamId 
        AND spct.kichCo.id_kich_co = :kichCoId 
        AND spct.mauSac.id_mau_sac = :mauSacId
    """)
    boolean existsBySanPhamIdAndKichCoIdAndMauSacId(
            @Param("sanPhamId") Integer sanPhamId,
            @Param("kichCoId") Integer kichCoId,
            @Param("mauSacId") Integer mauSacId
    );

    @Query("""
        SELECT spct FROM SanPhamChiTiet spct 
        WHERE spct.sanPham.id = :sanPhamId 
        AND spct.kichCo.id_kich_co = :kichCoId 
        AND spct.mauSac.id_mau_sac = :mauSacId
    """)
    Optional<SanPhamChiTiet> findBySanPhamIdAndKichCoIdAndMauSacId(
            @Param("sanPhamId") Integer sanPhamId,
            @Param("kichCoId") Integer kichCoId,
            @Param("mauSacId") Integer mauSacId
    );

    @Query("""
        SELECT COUNT(spct) 
        FROM SanPhamChiTiet spct 
        WHERE spct.sanPham.id = :idSanPham
    """)
    long countBySanPhamId(@Param("idSanPham") Integer idSanPham);

    @Modifying
    @Query("""
        UPDATE SanPhamChiTiet spct 
        SET spct.trang_thai = 1 
        WHERE spct.id_san_pham_ct = :id
    """)
    void softDeleteById(@Param("id") Integer id);

    @Query("""
        SELECT DISTINCT spct.mauSac.id_mau_sac 
        FROM SanPhamChiTiet spct 
        WHERE spct.sanPham.id = :idSanPham 
        AND spct.kichCo.id_kich_co IN :kichCoIds
        AND spct.trang_thai = 0
    """)
    List<Integer> findExistingMauSacIdsByKichCoIds(
            @Param("idSanPham") Integer idSanPham,
            @Param("kichCoIds") List<Integer> kichCoIds
    );

    @Override
    <S extends SanPhamChiTiet> List<S> saveAll(Iterable<S> entities);

    @Query("""
        SELECT spct FROM SanPhamChiTiet spct 
        JOIN spct.sanPham sp 
        WHERE sp.ma = :ma 
        AND spct.gia_ban BETWEEN :giaMin AND :giaMax 
        AND spct.so_luong_ton > 0
        AND sp.trangThai = FALSE 
        AND spct.trang_thai = 0
    """)
    Page<SanPhamChiTiet> findByMaSanPhamWithFilters(
            @Param("ma") String ma,
            @Param("giaMin") Double giaMin,
            @Param("giaMax") Double giaMax,
            Pageable pageable);

    // Query lọc theo tất cả: mã SP, kích cỡ, màu sắc, giá
    @Query("""
    SELECT spct FROM SanPhamChiTiet spct 
    JOIN spct.sanPham sp 
    WHERE sp.ma = :ma 
    AND (:kichCoId IS NULL OR spct.kichCo.id_kich_co = :kichCoId)
    AND (:mauSacId IS NULL OR spct.mauSac.id_mau_sac = :mauSacId)
    AND spct.gia_ban BETWEEN :giaMin AND :giaMax 
    AND spct.so_luong_ton > 0
    AND sp.trangThai = FALSE 
    AND spct.trang_thai = 0
""")
    Page<SanPhamChiTiet> findByMaSanPhamWithAllFilters(
            @Param("ma") String ma,
            @Param("kichCoId") Integer kichCoId,
            @Param("mauSacId") Integer mauSacId,
            @Param("giaMin") Double giaMin,
            @Param("giaMax") Double giaMax,
            Pageable pageable);
    /// Code them
    @Query("""
    SELECT spct FROM SanPhamChiTiet spct 
    JOIN spct.sanPham sp 
    WHERE spct.so_luong_ton < 30
    AND spct.trang_thai = 0
    AND sp.trangThai = false
    ORDER BY spct.so_luong_ton ASC
    """)
    List<SanPhamChiTiet> findProductsLowInStock();

    @Query("""
    SELECT spct FROM SanPhamChiTiet spct 
    JOIN spct.sanPham sp 
    WHERE spct.so_luong_ton < 30
    AND spct.trang_thai = 0
    AND sp.trangThai = false
    ORDER BY spct.so_luong_ton ASC
    """)
    Page<SanPhamChiTiet> findProductsLowInStock(Pageable pageable);

    @Query("""
    SELECT COUNT(spct) FROM SanPhamChiTiet spct 
    JOIN spct.sanPham sp 
    WHERE spct.so_luong_ton < 30
    AND spct.trang_thai = 0
    AND sp.trangThai = false
    """)
    long countProductsLowInStock();

    // Thêm query để phân loại chi tiết hơn
    @Query("""
    SELECT COUNT(spct) FROM SanPhamChiTiet spct 
    JOIN spct.sanPham sp 
    WHERE spct.so_luong_ton = 0
    AND spct.trang_thai = 0
    AND sp.trangThai = false
    """)
    long countOutOfStockProducts();

    @Query("""
    SELECT COUNT(spct) FROM SanPhamChiTiet spct 
    JOIN spct.sanPham sp 
    WHERE spct.so_luong_ton > 0 AND spct.so_luong_ton < 20
    AND spct.trang_thai = 0
    AND sp.trangThai = false
    """)
    long countCriticalStockProducts();

    @Query("""
    SELECT COUNT(spct) FROM SanPhamChiTiet spct 
    JOIN spct.sanPham sp 
    WHERE spct.so_luong_ton >= 20 AND spct.so_luong_ton < 30
    AND spct.trang_thai = 0
    AND sp.trangThai = false
    """)
    long countLowStockProducts();

}
