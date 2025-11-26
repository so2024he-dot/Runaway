package com.itwillbs.domain;

import lombok.Data;

/**
 * 장바구니 VO (Value Object)
 * MySQL 테이블: CART
 * 
 * 테이블 구조:
 * - cart_id (PK, AUTO_INCREMENT)
 * - member_id (FK → MEMBER)
 * - goods_id (FK → GOODSLIST)
 * - cart_quantity (수량)
 * - created_at (생성일시)
 */
@Data
public class CartVO {
    
    // ==========================================
    // CART 테이블 기본 컬럼
    // ==========================================
    private int cart_id;              // 장바구니 ID (Primary Key)
    private int member_id;            // 회원 ID (Foreign Key)
    private int goods_id;             // 상품 ID (Foreign Key)
    private int cart_quantity;        // 수량 (기본값: 1)
    private String created_at;        // 생성일시
    
    // ==========================================
    // JOIN용 추가 필드 (GOODSLIST 테이블과 조인)
    // ==========================================
    // 상품 정보 (CartMapper.xml에서 JOIN으로 가져옴)
    private String goods_name_kr;     // 상품명(한글)
    private String goods_name_en;     // 상품명(영문)
    private String goods_description; // 상품 설명
    private int goods_price;          // 상품 가격
    private int goods_stock;          // 재고 수량
    private String goods_category;    // 카테고리
    private String goods_image;       // 상품 이미지 (이모지 또는 URL)
    
    // ==========================================
    // 계산용 필드 (JSP에서 사용)
    // ==========================================
    // 이 필드들은 DB에는 없지만, 화면에서 계산하여 표시
    // 예: 총 가격 = goods_price * cart_quantity
    
    /**
     * 총 가격 계산 메서드
     * @return 상품 가격 * 수량
     */
    public int getTotalPrice() {
        return goods_price * cart_quantity;
    }
}