package com.itwillbs.domain;

import lombok.Data;

@Data
public class BoothCabinVO {
    // 기본 필드 - DB 테이블과 정확히 일치
    private int room_id;                  
    private int booth_id;                 
    private int cabinet_id;               
    private int member_id;                
    private String reservation_date;      // DATETIME -> String으로 받음 (YYYY-MM-DD HH:mm:ss)
    private String reservation_time;      // VARCHAR(10) -> HH:mm:ss
    private String created_at;            
}