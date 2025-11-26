    package com.itwillbs.domain;

import lombok.Data;
import java.util.List;

/**
 * 주문 VO
 */
@Data
public class OrderVO {
    private int order_id;
    private int member_id;
    private String order_number;
    private String order_name;
    private int order_total_price;
    private String order_status;
    
    // 구매자 정보
    private String buyer_name;
    private String buyer_tel;
    private String buyer_email;
    private String buyer_addr;
    private String buyer_postcode;
    
    // 결제 정보
    private String pay_method;
    private String pay_date;
    
    // 배송 정보
    private String delivery_msg;
    private String delivery_status;
    
    private String created_at;
    private String updated_at;
    
    // 주문 상품 목록 (조인용)
    private List<OrderItemVO> items;
}

    
