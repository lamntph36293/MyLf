package com.example.demo.controllers;

import com.example.demo.entity.KhachHang;
import com.example.demo.service.KhachHangService;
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
import java.text.SimpleDateFormat;
import java.util.List;

@RestController
@RequestMapping("/api/khach-hang")
public class ExportCustomer {
    @Autowired
    KhachHangService customerService;

    @GetMapping("/export")
    public void exportToExcel(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(required = false) String maKhachHang,
            @RequestParam(required = false) String tenKhachHang,
            @RequestParam(required = false) String email,
            @RequestParam(required = false) String sdt,
            @RequestParam(required = false) String gioiTinh,
            @RequestParam(required = false) Integer trangThai,
            HttpServletResponse response) throws IOException {

        Page<KhachHang> customerPage = customerService.searchKhachHang(
                maKhachHang, tenKhachHang, email, sdt,
                gioiTinh, trangThai,
                page, size);
        List<KhachHang> customers = customerPage.getContent();

        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setHeader("Content-Disposition", "attachment; filename=customers_page_" + page + ".xlsx");

        Workbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("Danh sách khách hàng");

        Row headerRow = sheet.createRow(0);
        String[] headers = {"Id", "Mã khách hàng", "Tên khách hàng", "Ngày sinh", "Giới tính", "Số điện thoại", "Địa chỉ", "Email", "Trạng thái"};
        for (int i = 0; i < headers.length; i++) {
            Cell cell = headerRow.createCell(i);
            cell.setCellValue(headers[i]);
        }

        SimpleDateFormat dateFormat = new SimpleDateFormat("dd-MM-yyyy");

        int rowIndex = 1;
        for (KhachHang customer : customers) {
            Row row = sheet.createRow(rowIndex++);
            row.createCell(0).setCellValue(customer.getId());
            row.createCell(1).setCellValue(customer.getMaKhachHang());
            row.createCell(2).setCellValue(customer.getTenKhachHang());
            row.createCell(3).setCellValue(
                    customer.getNgaySinh() != null ? dateFormat.format(customer.getNgaySinh()) : "");
            row.createCell(4).setCellValue(customer.getGioiTinh());
            row.createCell(5).setCellValue(customer.getSdt());
            row.createCell(6).setCellValue(customer.getDiaChi());
            row.createCell(7).setCellValue(customer.getEmail());
            row.createCell(8).setCellValue(customer.getTrangThai() ==1 ? "Hoạt động" : "Không hoạt động");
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
