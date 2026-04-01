package com.example.demo.service;

import com.example.demo.entity.HoaDon;
import com.example.demo.repository.HoaDonRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

@Service
public class HoaDonService {

    @Autowired
    private HoaDonRepo hoaDonRepository;

    public Page<HoaDon> getHoaDonByPage(int page, int size) {
        Pageable pageable = PageRequest.of(page - 1, size);
        return hoaDonRepository.findAll(pageable);
    }

    public Page<HoaDon> getHoaDonNewest(int page, int size) {
        Pageable pageable = PageRequest.of(page - 1, size);
        return hoaDonRepository.findNewest(pageable);
    }

    public Page<HoaDon> getHoaDonOldest(int page, int size) {
        Pageable pageable = PageRequest.of(page - 1, size);
        return hoaDonRepository.findOldest(pageable);
    }
}