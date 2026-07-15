package com.Model;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

@Entity
@Table(name = "chiTietHoaDon")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ChiTietHoaDon {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "maChiTiet")
    private Integer maChiTiet;

    @ManyToOne
    @JoinColumn(name = "maSanPham", nullable = false)
    @JsonIgnore
    private SanPham sanPham;

    @ManyToOne
    @JoinColumn(name = "maHoaDon", nullable = false)
    @JsonIgnore
    private HoaDon hoaDon;

    @Column(name = "soLuong", nullable = false)
    private Integer soLuong;

    @Column(name = "donGia", nullable = false, precision = 18, scale = 2)
    private BigDecimal donGia;

    @Column(name = "thanhTien", nullable = false, precision = 18, scale = 2)
    private BigDecimal thanhTien;

    @Column(name = "ghiChu", length = 255)
    private String ghiChu;
}