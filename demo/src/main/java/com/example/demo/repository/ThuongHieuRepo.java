package com.example.demo.repository;

import com.example.demo.entity.MauSac;
import com.example.demo.entity.ThuongHieu;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ThuongHieuRepo extends JpaRepository<ThuongHieu, Integer> {
    @Override
    List<ThuongHieu> findAll();

    @Query("""
    SELECT th
    FROM ThuongHieu th
    WHERE th.ten_thuong_hieu LIKE %:ten_thuong_hieu%
""")
    List<ThuongHieu> findTenMau(@Param("ten_thuong_hieu") String ten_thuong_hieu);

    @Query("""
        SELECT CASE WHEN COUNT(th) > 0 THEN true ELSE false END
        FROM ThuongHieu th
        WHERE LOWER(th.ten_thuong_hieu) = LOWER(:ten)
    """)
    boolean existsIgnoreCase(@Param("ten") String ten);
}
