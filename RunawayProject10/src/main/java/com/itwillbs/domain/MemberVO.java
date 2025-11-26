package com.itwillbs.domain;


import java.sql.Timestamp;
import java.util.Date;

import lombok.Data;

@Data
public class MemberVO {
    
    // 기본 정보
    private int member_id;
    private String member_pass;
    private String member_name;
    private String member_email;
    private Date member_birth;
    
    private Timestamp member_date;
    private String member_phone;
    private String member_gender;
    private String member_addr;
    
    private Timestamp created_at;
    private Timestamp updated_at;
    
    
    // created_at, updated_at 제거!
    
    // Getters and Setters    
   
}