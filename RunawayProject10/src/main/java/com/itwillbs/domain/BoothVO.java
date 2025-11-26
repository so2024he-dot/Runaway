package com.itwillbs.domain;

import lombok.Data;

@Data
public class BoothVO {
    // 기본 필드
    private int booth_id;
    private String booth_number;          // 부스 번호 (A-1, A-2 등)
    private String booth_status;          // 상태 (available, occupied, maintenance)
    private int member_id;                // 예약한 회원 ID
    private String reservation_date;      // 예약 날짜
    private String reservation_time;      // 예약 시간
    private String created_at;            // 생성일시
    
    // 조인용 필드 (회원 정보)
    private String member_name;
    private String member_phone;
    private String member_email;
}