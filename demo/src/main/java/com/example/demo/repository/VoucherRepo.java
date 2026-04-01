package com.example.demo.repository;

import com.example.demo.entity.KichCo;
import com.example.demo.entity.Voucher;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDate;
import java.util.List;

public interface VoucherRepo extends JpaRepository<Voucher, Integer> {
    @Override
    List<Voucher> findAll();

    @Query("SELECT v FROM Voucher v WHERE v.trang_thai = 1 AND v.so_luong > 0 " +
            "AND v.ngay_bat_dau <= :today AND v.ngay_ket_thuc >= :today")
    List<Voucher> findValidVouchers(@Param("today") LocalDate today);

    @Query("""
SELECT v FROM Voucher v
WHERE (:keyword IS NULL 
        OR v.ten LIKE %:keyword%
        OR v.ma LIKE %:keyword%)
  AND (:trangThai IS NULL OR 
        :trangThai = 
            CASE
                WHEN v.ngay_bat_dau > CURRENT_DATE THEN 2
                WHEN v.ngay_ket_thuc < CURRENT_DATE THEN 0
                ELSE 1
            END)
  AND (:giaTri IS NULL OR v.gia_tri >= :giaTri)
  AND (:dieuKien IS NULL OR v.dieu_kien_ap_dung >= :dieuKien)
  AND (
    (:startDate IS NULL AND :endDate IS NULL) OR
    (:startDate IS NOT NULL AND :endDate IS NULL AND v.ngay_bat_dau >= :startDate) OR
    (:startDate IS NULL AND :endDate IS NOT NULL AND v.ngay_ket_thuc <= :endDate) OR
    (:startDate IS NOT NULL AND :endDate IS NOT NULL AND v.ngay_bat_dau <= :endDate AND v.ngay_ket_thuc >= :startDate)
  )
""")
    Page<Voucher> searchVoucher(
            @Param("keyword") String keyword,
            @Param("trangThai") Integer trangThai,
            @Param("giaTri") Integer giaTri,
            @Param("dieuKien") Integer dieuKien,
            @Param("startDate") LocalDate startDate,
            @Param("endDate") LocalDate endDate,
            Pageable pageable
    );
}
