package com.example.demo.GHN;

import org.springframework.http.*;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/GHN")
public class GHNController {

    private final String TOKEN = "3f7dc994-d9a4-11f0-86ea-7e210f94f99f";
    private final String SHOP_ID = "6167425";

    private HttpHeaders headers() {
        HttpHeaders headers = new HttpHeaders();
        headers.set("Token", TOKEN);
        headers.set("ShopId", SHOP_ID);
        headers.setContentType(MediaType.APPLICATION_JSON);
        return headers;
    }

    // 👉 Mở trang checkout: load danh sách tỉnh
    @GetMapping("/checkout")
    public String checkoutPage(Model model) {
        String url = "https://online-gateway.ghn.vn/shiip/public-api/master-data/province";

        RestTemplate restTemplate = new RestTemplate();
        ResponseEntity<Map> response = restTemplate.exchange(
                url,
                HttpMethod.GET,
                new HttpEntity<>(headers()),
                Map.class
        );

        List<Map<String, Object>> provinces = (List<Map<String, Object>>) response.getBody().get("data");
        model.addAttribute("provinces", provinces);

        return "GHN/checkout"; // JSP
    }

    // 👉 Lấy tất cả xã/phường theo tỉnh (gom qua các quận/huyện)
    @GetMapping("/wards-by-province")
    @ResponseBody
    public Map<String, Object> wardsByProvince(@RequestParam int provinceId) {
        RestTemplate rt = new RestTemplate();
        List<Map<String, Object>> allWards = new ArrayList<>();

        // Lấy district theo province
        String dUrl = "https://online-gateway.ghn.vn/shiip/public-api/master-data/district?province_id=" + provinceId;
        Map dRes = rt.exchange(dUrl, HttpMethod.GET, new HttpEntity<>(headers()), Map.class).getBody();
        List<Map<String, Object>> districts = (List<Map<String, Object>>) dRes.get("data");

        // Lấy ward theo từng district
        for (Map d : districts) {
            int districtId = (int) d.get("DistrictID");
            String wUrl = "https://online-gateway.ghn.vn/shiip/public-api/master-data/ward?district_id=" + districtId;
            Map wRes = rt.exchange(wUrl, HttpMethod.GET, new HttpEntity<>(headers()), Map.class).getBody();
            List<Map<String, Object>> wards = (List<Map<String, Object>>) wRes.get("data");

            // gắn DistrictID vào ward để tính phí sau này
            for (Map w : wards) {
                w.put("DistrictID", districtId);
                allWards.add(w);
            }
        }

        return Map.of("data", allWards);
    }

    // 👉 Tính phí ship
    @PostMapping("/fee")
    @ResponseBody
    public String fee(@RequestBody Map<String, Object> body) {
        String url = "https://online-gateway.ghn.vn/shiip/public-api/v2/shipping-order/fee";
        return new RestTemplate().postForObject(
                url,
                new HttpEntity<>(body, headers()),
                String.class
        );
    }
}
