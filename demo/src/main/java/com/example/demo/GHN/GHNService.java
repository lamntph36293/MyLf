package com.example.demo.GHN;

import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

@Service
public class GHNService {

    private static final String TOKEN = "3f7dc994-d9a4-11f0-86ea-7e210f94f99f";
    private static final String SHOP_ID = "6167425";
    private static final String GHN_FEE_URL =
            "https://online-gateway.ghn.vn/shiip/public-api/v2/shipping-order/fee";

    public String tinhPhiShip(GHNFeeRequest req) {
        RestTemplate restTemplate = new RestTemplate();

        HttpHeaders headers = new HttpHeaders();
        headers.set("Token", TOKEN);
        headers.set("ShopId", SHOP_ID);
        headers.setContentType(MediaType.APPLICATION_JSON);

        HttpEntity<GHNFeeRequest> entity =
                new HttpEntity<>(req, headers);

        return restTemplate.postForObject(
                GHN_FEE_URL,
                entity,
                String.class
        );
    }
}

