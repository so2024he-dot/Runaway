package com.itwillbs.domain;

import lombok.Data;

/**
 * 주문 상품 상세 VO
 */
@Data
public class OrderItemVO {
    private int item_id;
    private int order_id;
    private int goods_id;
    private String item_name;
    private int item_price;
    private int item_quantity;
    private int item_total_price;
    private String created_at;
    
    // 조인용 필드 (GOODSLIST 테이블)
    private String goods_image;
    private String goods_name_en;
}
