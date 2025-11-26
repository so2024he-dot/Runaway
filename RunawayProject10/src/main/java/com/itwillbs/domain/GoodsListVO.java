package com.itwillbs.domain;

import java.time.LocalDateTime;

public class GoodsListVO {
    private int goods_id;
    private String goods_name_kr;
    private String goods_name_en;
    private String goods_description;
    private int goods_price;
    private int goods_stock;
    private String goods_category;
    private String goods_image;
    private String created_at;   // 문자열로 받은 경우
    private String updated_at;

    // ✅ 기본 생성자
    public GoodsListVO() {}

    // ✅ 모든 필드를 포함한 생성자 (선택)
    public GoodsListVO(int goods_id, String goods_name_kr, String goods_name_en,
                       String goods_description, int goods_price, int goods_stock,
                       String goods_category, String goods_image,
                       String created_at, String updated_at) {
        this.goods_id = goods_id;
        this.goods_name_kr = goods_name_kr;
        this.goods_name_en = goods_name_en;
        this.goods_description = goods_description;
        this.goods_price = goods_price;
        this.goods_stock = goods_stock;
        this.goods_category = goods_category;
        this.goods_image = goods_image;
        this.created_at = created_at;
        this.updated_at = updated_at;
    }

    // ✅ Getter / Setter
    public int getGoods_id() { return goods_id; }
    public void setGoods_id(int goods_id) { this.goods_id = goods_id; }

    public String getGoods_name_kr() { return goods_name_kr; }
    public void setGoods_name_kr(String goods_name_kr) { this.goods_name_kr = goods_name_kr; }

    public String getGoods_name_en() { return goods_name_en; }
    public void setGoods_name_en(String goods_name_en) { this.goods_name_en = goods_name_en; }

    public String getGoods_description() { return goods_description; }
    public void setGoods_description(String goods_description) { this.goods_description = goods_description; }

    public int getGoods_price() { return goods_price; }
    public void setGoods_price(int goods_price) { this.goods_price = goods_price; }

    public int getGoods_stock() { return goods_stock; }
    public void setGoods_stock(int goods_stock) { this.goods_stock = goods_stock; }

    public String getGoods_category() { return goods_category; }
    public void setGoods_category(String goods_category) { this.goods_category = goods_category; }

    public String getGoods_image() { return goods_image; }
    public void setGoods_image(String goods_image) { this.goods_image = goods_image; }

    public String getCreated_at() { return created_at; }
    public void setCreated_at(String created_at) { this.created_at = created_at; }

    public String getUpdated_at() { return updated_at; }
    public void setUpdated_at(String updated_at) { this.updated_at = updated_at; }

    //  디버깅용 toString()
    @Override
    public String toString() {
        return "GoodsListVO{" +
                "goods_id=" + goods_id +
                ", goods_name_kr='" + goods_name_kr + '\'' +
                ", goods_name_en='" + goods_name_en + '\'' +
                ", goods_description='" + goods_description + '\'' +
                ", goods_price=" + goods_price +
                ", goods_stock=" + goods_stock +
                ", goods_category='" + goods_category + '\'' +
                ", goods_image='" + goods_image + '\'' +
                ", created_at='" + created_at + '\'' +
                ", updated_at='" + updated_at + '\'' +
                '}';
    }
}
