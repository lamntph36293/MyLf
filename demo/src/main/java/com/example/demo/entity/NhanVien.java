package com.example.demo.entity;

import com.fasterxml.jackson.annotation.JsonFormat;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.springframework.format.annotation.DateTimeFormat;

import java.util.Date;

@Entity
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Table(name = "nhan_vien")
public class NhanVien {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_nhan_vien")
    private Integer id_nhan_vien;
    @Column(name = "ma_nv")
    private String ma_nv;
    @Column(name = "ten_nv")
    private String ten_nv;
    @DateTimeFormat(pattern = "dd-MM-yyyy")
    @JsonFormat(shape = JsonFormat.Shape.STRING, pattern = "dd-MM-yyyy")
    @Temporal(TemporalType.DATE)
    @Column(name = "ngay_sinh")
    private Date ngay_sinh;
    @Column(name = "gioi_tinh")
    private String gioi_tinh;
    @Column(name = "sdt")
    private String sdt;
    @Column(name = "dia_chi")
    private String dia_chi;
    @Column(name = "email")
    private String email;
    @Column(name = "mat_khau")
    private String mat_khau;
    @Column(name = "anh_dai_dien")
    private String anh_dai_dien;
    @Column(name = "chuc_vu")
    private String chuc_vu;
    @Column(name = "trang_thai")
    private Integer trang_thai;
}
