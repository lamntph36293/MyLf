package com.example.demo.controllers;


import com.example.demo.entity.NhanVien;
import com.example.demo.repository.NhanVienRepo;
import com.example.demo.service.NhanVienService;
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
@RequestMapping("/api/nhan-vien")
public class ExportNhanVienController {
    @Autowired
    NhanVienRepo nvRepo;

    @Autowired
    NhanVienService nvService;

    @GetMapping("/export")
    public void exportToExcel(
            @RequestParam int page,
            @RequestParam int size,
            HttpServletResponse response) throws IOException {

        Page<NhanVien> nvPage = nvService.getNhanVienByPage(page, size);
        List<NhanVien> nhanVien = nvPage.getContent();

        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setHeader("Content-Disposition", "attachment; filename=nhan_vien_page_" + page + ".xlsx");

        Workbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("Danh sách nhân viên");

        Row headerRow = sheet.createRow(0);
        String[] headers = {"ID", "Mã nhân viên", "Tên nhân viên", "Ngày sinh", "Giới tính", "Số điện thoại", "Địa chỉ", "Email","Chức vụ", "Trạng thái"};
        for (int i = 0; i < headers.length; i++) {
            Cell cell = headerRow.createCell(i);
            cell.setCellValue(headers[i]);
        }

        SimpleDateFormat dateFormat = new SimpleDateFormat("dd-MM-yyyy");

        int rowIndex = 1;
        for (NhanVien nv : nhanVien) {
            Row row = sheet.createRow(rowIndex++);
            row.createCell(0).setCellValue(nv.getId_nhan_vien());
            row.createCell(1).setCellValue(nv.getMa_nv());
            row.createCell(2).setCellValue(nv.getTen_nv());
            row.createCell(3).setCellValue(
                    nv.getNgay_sinh() != null ? dateFormat.format(nv.getNgay_sinh()) : "");
            row.createCell(4).setCellValue(nv.getGioi_tinh());
            row.createCell(5).setCellValue(nv.getSdt());
            row.createCell(6).setCellValue(nv.getDia_chi());
            row.createCell(7).setCellValue(nv.getEmail());
            row.createCell(8).setCellValue(nv.getChuc_vu());
            row.createCell(9).setCellValue(nv.getTrang_thai() == 1 ? "Hoạt động" : "Nghỉ việc");
        }

        for (int i = 0; i < headers.length; i++) {
            sheet.autoSizeColumn(i);
        }

        try (OutputStream out = response.getOutputStream()) {
            workbook.write(out);
        }
        workbook.close();
    }

//    @PostMapping("/import")
//    public ResponseEntity<String> importNhanVien(@RequestParam("file") MultipartFile file) throws IOException {
//        if (file.isEmpty()) {
//            return ResponseEntity.badRequest().body("File không được để trống!");
//        }
//
//        Workbook workbook = new XSSFWorkbook(file.getInputStream());
//        Sheet sheet = workbook.getSheetAt(0);
//        Iterator<Row> rows = sheet.iterator();
//
//        if (rows.hasNext()) {
//            rows.next();
//        }
//
//        Integer maxStt = nvService.findMaxStt().orElse(0);
//
//        List<NhanVien> nhanViens = new ArrayList<>();
//        while (rows.hasNext()) {
//            Row row = rows.next();
//
//            String maNV = getCellValueAsString(row.getCell(0));
//            if (nvRepo.existsByMaNV(maNV)) {
//                workbook.close();
//                return ResponseEntity.badRequest().body("Mã nhân viên " + maNV + " đã tồn tại!");
//            }
//
//            String tenNV = getCellValueAsString(row.getCell(1));
//            Date ngaySinh = null;
//            Cell ngaySinhCell = row.getCell(2);
//            if (ngaySinhCell != null) {
//                if (ngaySinhCell.getCellType() == CellType.NUMERIC && DateUtil.isCellDateFormatted(ngaySinhCell)) {
//                    ngaySinh = ngaySinhCell.getDateCellValue();
//                } else if (ngaySinhCell.getCellType() == CellType.STRING) {
//                    try {
//                        ngaySinh = new SimpleDateFormat("dd-MM-yyyy").parse(ngaySinhCell.getStringCellValue());
//                    } catch (ParseException e) {
//                        throw new IllegalStateException("Sai định dạng ngày tháng trong cột 'Ngày sinh'.");
//                    }
//                }
//            }
//
//            String gioiTinh = getCellValueAsString(row.getCell(3));
//            String sdt = getCellValueAsString(row.getCell(4));
//            if (sdt.matches("^[1-9][0-9]{8}$")) {
//                sdt = "0" + sdt;
//            }
//            if (!sdt.matches("^0[0-9]{9}$")) {
//                workbook.close();
//                return ResponseEntity.badRequest().body("Số điện thoại phải đủ 9 số (Không tính số 0 ở đầu): " + sdt);
//            }
//
//            String diaChi = getCellValueAsString(row.getCell(5));
//            String email = getCellValueAsString(row.getCell(6));
//            if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
//                workbook.close();
//                return ResponseEntity.badRequest().body("Email không hợp lệ: " + email);
//            }
//
//            boolean chucVu = "Quản lý".equals(getCellValueAsString(row.getCell(7)));
//            boolean trangThai = "Hoạt động".equals(getCellValueAsString(row.getCell(8)));
//
//            NhanVien nv = new NhanVien();
//            nv.setMaNV(maNV);
//            nv.setTenNV(tenNV);
//            nv.setNgaySinh(ngaySinh);
//            nv.setGioiTinh(gioiTinh);
//            nv.setSdt(sdt);
//            nv.setDiaChi(diaChi);
//            nv.setEmail(email);
//            nv.setChucVu(chucVu);
//            nv.setTrangThai(trangThai);
//
//            nv.setStt(++maxStt);
//
//            nhanViens.add(nv);
//        }
//
//        nvService.saveAllNhanVien(nhanViens);
//
//        workbook.close();
//        return ResponseEntity.ok("Nhập dữ liệu thành công!");
//    }
//
//    private String getCellValueAsString(Cell cell) {
//        if (cell == null) {
//            return "";
//        }
//        switch (cell.getCellType()) {
//            case STRING:
//                return cell.getStringCellValue();
//            case NUMERIC:
//                if (DateUtil.isCellDateFormatted(cell)) {
//                    return new SimpleDateFormat("dd-MM-yyyy").format(cell.getDateCellValue());
//                } else {
//                    String num = String.valueOf((long) cell.getNumericCellValue());
//                    return num.length() == 9 ? "0" + num : num;
//                }
//            case BOOLEAN:
//                return String.valueOf(cell.getBooleanCellValue());
//            case FORMULA:
//                return cell.getCellFormula();
//            default:
//                return "";
//        }
//    }
//    @GetMapping("/download-template")
//    public void downloadTemplate(HttpServletResponse response) throws IOException {
//        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
//        response.setHeader("Content-Disposition", "attachment; filename=template_nhan_vien.xlsx");
//
//        Workbook workbook = new XSSFWorkbook();
//        Sheet sheet = workbook.createSheet("Template Nhân Viên");
//
//        Row headerRow = sheet.createRow(0);
//        String[] headers = {"Mã nhân viên", "Tên nhân viên", "Ngày sinh", "Giới tính", "Số điện thoại", "Địa chỉ", "Email", "Chức vụ", "Trạng thái"};
//        for (int i = 0; i < headers.length; i++) {
//            Cell cell = headerRow.createCell(i);
//            cell.setCellValue(headers[i]);
//        }
//
//        for (int i = 0; i < headers.length; i++) {
//            sheet.autoSizeColumn(i);
//        }
//
//        try (OutputStream out = response.getOutputStream()) {
//            workbook.write(out);
//        }
//        workbook.close();
//    }
}
