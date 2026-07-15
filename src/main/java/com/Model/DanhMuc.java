package com.Model;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Entity
@Table(name = "danhMuc")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class DanhMuc {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "maDanhMuc")
    private Integer maDanhMuc;

    @Column(name = "tenDanhMuc", nullable = false, length = 100)
    private String tenDanhMuc;

    @Column(name = "moTa", length = 255)
    private String moTa;

    @OneToMany(mappedBy = "danhMuc", cascade = CascadeType.ALL)
    @JsonIgnore
    private List<SanPham> danhSachSanPham;
}