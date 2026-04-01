    package com.example.demo.entity;
    
    import jakarta.persistence.*;
    import lombok.AllArgsConstructor;
    import lombok.Getter;
    import lombok.NoArgsConstructor;
    import lombok.Setter;

    import java.util.List;

    @Entity
    @Getter
    @Setter
    @AllArgsConstructor
    @NoArgsConstructor
    @Table(name = "san_pham")
    public class SanPham {
        @Id
        @GeneratedValue(strategy = GenerationType.IDENTITY)
        @Column(name = "id_san_pham")
        Integer id;

        @Column(name = "anh_sp")
        String anh;

        @Column(name = "ma_sp")
        String ma;
    
        @Column(name = "ten_sp")
        String ten;

        @Column(name = "gia")
        Double gia_ban;

        @Column(name = "loai")
        String loai;
    
        @Column(name = "trang_thai")
        Boolean trangThai;

        @Column(name = "mo_ta")
        String moTa;

        @ManyToOne
        @JoinColumn(name = "id_thuong_hieu", referencedColumnName = "id_thuong_hieu")
        private ThuongHieu thuongHieu;

        @OneToMany(mappedBy = "sanPham", fetch = FetchType.LAZY)
        private List<SanPhamChiTiet> sanPhamChiTiets;
    }