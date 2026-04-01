package com.example.demo.controllers;


import com.example.demo.entity.HoaDon;
import com.example.demo.service.HoaDonService;
import jakarta.servlet.http.HttpServletResponse;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.io.IOException;
import java.io.OutputStream;
import java.text.DecimalFormat;
import java.text.SimpleDateFormat;
import java.util.List;

@RestController
@RequestMapping("/api/hoa-don")
public class ExportHoaDon {
    @Autowired
    HoaDonService hdService;

    @GetMapping("/export")
    public void exportToExcel(
            @RequestParam int page,
            @RequestParam int size,
            @RequestParam(defaultValue = "newest") String sort,
            HttpServletResponse response) throws IOException {

        Page<HoaDon> hdPage;
        if ("oldest".equals(sort)) {
            hdPage = hdService.getHoaDonOldest(page, size);
        } else {
            hdPage = hdService.getHoaDonNewest(page, size);
        }
        List<HoaDon> hoaDon = hdPage.getContent();

        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setHeader("Content-Disposition", "attachment; filename=hoa_don_page_" + page + ".xlsx");

        Workbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("Danh sách hóa đơn");

        Row headerRow = sheet.createRow(0);
        String[] headers = {"ID", "Mã hóa đơn","Tên khách hàng","Nhân viên","Loại hóa đơn", "Tổng tiền", "Ngày tạo","Trạng thái"};
        for (int i = 0; i < headers.length; i++) {
            Cell cell = headerRow.createCell(i);
            cell.setCellValue(headers[i]);
        }

        SimpleDateFormat dateFormat = new SimpleDateFormat("dd-MM-yyyy");

        DecimalFormat df = new DecimalFormat("#,##0.00");
        int rowIndex = 1;
        for (HoaDon hd : hoaDon) {
            Row row = sheet.createRow(rowIndex++);
            row.createCell(0).setCellValue(hd.getId_hoa_don());
            row.createCell(1).setCellValue(hd.getMa_hd());
            row.createCell(2).setCellValue(hd.getKhachHang() != null ? hd.getKhachHang().getTenKhachHang() : "Không có dữ liệu");
            row.createCell(3).setCellValue(hd.getNhanVien() != null ? hd.getNhanVien().getTen_nv() : "Không có dữ liệu");
//            row.createCell(4).setCellValue(hd.getTen_nguoi_nhan() != null ? hd.getTen_nguoi_nhan() : "Không có dữ liệu");
            row.createCell(4).setCellValue(hd.getId_loai_hoa_don() == 1 ? "Tại quầy" : "Trực tuyến");
            row.createCell(5).setCellValue(
                    hd.getTong_tien() != null ? df.format(hd.getTong_tien()) : "0"
            );
//            row.createCell(7).setCellValue(hd.getTrangThaiDonHang());
            row.createCell(6).setCellValue(
                    hd.getNgay_tao() != null ? dateFormat.format(hd.getNgay_tao()) : "");
            row.createCell(7).setCellValue(
                    hd.getTrangThaiDonHang() != null
                            ? hd.getTrangThaiDonHang().getLoaitt()
                            : "Không có dữ liệu"
            );

        }

        for (int i = 0; i < headers.length; i++) {
            sheet.autoSizeColumn(i);
        }

        try (OutputStream out = response.getOutputStream()) {
            workbook.write(out);
        }
        workbook.close();
    }
}
