package com.itwillbs.domain;

import lombok.Data;

@Data
public class CabinVO {
    // 기본 필드
    private int cabinet_id;
    private String cabinet_number;        // 사물함 번호 (L-01, L-02 등)
    private String cabinet_status;        // 상태 (available, occupied, maintenance)
    private int member_id;                // 예약한 회원 ID
    private String reservation_date;      // 예약 날짜
    private String reservation_time;      // 예약 시간
    private String created_at;            // 생성일시
    
    // 조인용 필드 (회원 정보)
    private String member_name;
    private String member_phone;
    private String member_email;
}