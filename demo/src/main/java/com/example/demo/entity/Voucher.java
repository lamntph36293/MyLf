package com.example.demo.entity;

import jakarta.validation.constraints.Min;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import jakarta.persistence.*;
import org.springframework.format.annotation.DateTimeFormat;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Date;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Entity
@Table(name = "voucher")
public class Voucher {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_voucher")
    private Integer id_voucher;
    @Column(name = "ma")
    private String ma;

    @Column(name = "ten")
    private String ten;

    @Column(name = "ngay_bat_dau")
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate ngay_bat_dau;

    @Column(name = "ngay_ket_thuc")
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate ngay_ket_thuc;

    @Column(name = "gia_tri")
    private Integer gia_tri;

    @Column(name = "dieu_kien_ap_dung")
    private String dieu_kien_ap_dung;

    @Column(name = "trang_thai")
    private Integer trang_thai;

    @Min(value = 0)
    @Column(name = "so_luong")
    private Integer so_luong;
}