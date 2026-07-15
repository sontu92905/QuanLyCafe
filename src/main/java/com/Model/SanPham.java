package com.Model;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.util.List;

@Entity
@Table(name = "sanPham")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class SanPham {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "maSanPham")
    private Integer maSanPham;

    @Column(name = "tenSanPham", nullable = false, length = 100)
    private String tenSanPham;

    @Column(name = "gia", nullable = false, precision = 18, scale = 2)
    private BigDecimal gia;

    @Column(name = "moTa", length = 500)
    private String moTa;

    @Column(name = "trangThai", nullable = false, length = 30)
    private String trangThai;

    @Column(name = "hinhAnh", nullable = false, length = 255)
    private String hinhAnh;

    @ManyToOne
    @JoinColumn(name = "maDanhMuc", nullable = false)
    @JsonIgnore
    private DanhMuc danhMuc;

    @OneToMany(mappedBy = "sanPham", cascade = CascadeType.ALL)
    @JsonIgnore
    private List<ChiTietHoaDon> danhSachChiTiet;
}