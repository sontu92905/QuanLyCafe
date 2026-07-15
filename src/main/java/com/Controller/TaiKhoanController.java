package com.Controller;

import com.Model.TaiKhoan;
import com.Repository.TaiKhoanRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/taikhoan")
public class TaiKhoanController {
    @Autowired
    private TaiKhoanRepository repository;

    @GetMapping
    public List<TaiKhoan> getALL() {
        return repository.findAll();
    }
//    @GetMapping("/{id}")
//    public ResponseEntity<TaiKhoan> getById(@PathVariable Integer id) {
//        return repository.findById(id).map(ResponseEntity::ok).orElse(ResponseEntity.notFound().build());
//    }
}
