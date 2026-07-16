package com.Service.Impl;

import com.Repository.BanRepository;
import com.Service.Interface.BanService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class BanServiceImpl implements BanService {
    @Autowired
    private BanRepository banRepository;

}
