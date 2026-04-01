package com.example.demo.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Entity
@Table(name = "san_pham_ct")
public class SanPhamChiTiet {
        @Id
        @GeneratedValue(strategy = GenerationType.IDENTITY)
        @Column(name = "id_san_pham_ct")
        private Integer id_san_pham_ct;

        @Column(name = "ma_spct")
        private String ma_spct;

        @Column(name = "so_luong_ton")
        private Integer so_luong_ton;

        @Column(name = "gia_ban")
        private Double gia_ban;

        @Column(name = "trang_thai")
        private int trang_thai;
    @Column(name = "anh_chinh")
    private String anhChinh;

        @ManyToOne
        @JoinColumn(name = "id_san_pham", referencedColumnName = "id_san_pham")
        private SanPham sanPham;

        @ManyToOne
        @JoinColumn(name = "id_mau_sac", referencedColumnName = "id_mau_sac")
        private MauSac mauSac;

        @ManyToOne
        @JoinColumn(name = "id_kich_co", referencedColumnName = "id_kich_co")
        private KichCo kichCo;
}
