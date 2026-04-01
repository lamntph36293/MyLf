package com.example.demo.TestQr;

import org.springframework.data.jpa.repository.JpaRepository;

public interface QRCodeRepo extends JpaRepository<QRCodeEntity, String> {

}