package com.Model;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Entity
@Table(name = "ban")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Ban {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "maBan")
    private Integer maBan;

    @Column(name = "soBan", nullable = false)
    private Integer soBan;

    @Column(name = "trangThai", nullable = false, length = 30)
    private String trangThai;

    @OneToMany(mappedBy = "ban")
    @JsonIgnore
    private List<HoaDon> danhSachHoaDon;
}