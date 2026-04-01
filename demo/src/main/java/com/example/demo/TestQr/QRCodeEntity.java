package com.example.demo.TestQr;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "QRCode") // Tên bảng trong SQL Server
public class QRCodeEntity {

    @Id
    private String id;      // chính là nội dung QR

    private String qrImage; // đường dẫn ảnh QR

    public QRCodeEntity() {}

    public QRCodeEntity(String id, String qrImage) {
        this.id = id;
        this.qrImage = qrImage;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getQrImage() {
        return qrImage;
    }

    public void setQrImage(String qrImage) {
        this.qrImage = qrImage;
    }
}
