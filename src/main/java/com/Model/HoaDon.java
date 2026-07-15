package com.Model;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@Entity
@Table(name = "hoaDon")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class HoaDon {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "maHoaDon")
    private Integer maHoaDon;

    @Column(name = "ngayLap", nullable = false)
    private LocalDateTime ngayLap;

    @Column(name = "tongTien", nullable = false, precision = 18, scale = 2)
    private BigDecimal tongTien;

    @Column(name = "trangThai", nullable = false, length = 30)
    private String trangThai;

    @Column(name = "loaiDon", nullable = false, length = 20)
    private String loaiDon;

    @Column(name = "phuongThucThanhToan", nullable = false, length = 30)
    private String phuongThucThanhToan;

    @Column(name = "trangThaiThanhToan", nullable = false)
    private Boolean trangThaiThanhToan;

    @ManyToOne
    @JoinColumn(name = "maBan")
    @JsonIgnore
    private Ban ban;

    @ManyToOne
    @JoinColumn(name = "maNhanVien", nullable = false)
    @JsonIgnore
    private NhanVien nhanVien;

    @OneToMany(mappedBy = "hoaDon", cascade = CascadeType.ALL)
    @JsonIgnore
    private List<ChiTietHoaDon> danhSachChiTiet;
}