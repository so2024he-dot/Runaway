package com.itwillbs.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {
    
    // 메인 페이지
    @GetMapping("/")
    public String home() {
        return "index";
    }
    
    // 서비스 소개 페이지
    @GetMapping("/services")
    public String services() {
        return "services";
    }
    
    // 기념품 페이지
    @GetMapping("/souvenirs")
    public String souvenirs() {
        return "goods/list";
    }
    
    // 이벤트 페이지
    @GetMapping("/events")
    public String events() {
        return "events";
    }
    
    // 예약 페이지
    @GetMapping("/reservation")
    public String reservation() {
        return "reservation";
    }
    
    // 이용약관 페이지
    @GetMapping("/terms/service")
    public String termsService() {
        return "terms/service";
    }
    
    // 개인정보처리방침 페이지
    @GetMapping("/terms/privacy")
    public String termsPrivacy() {
        return "terms/privacy";
    }
    
    // 환불규정 페이지
    @GetMapping("/terms/refund")
    public String termsRefund() {
        return "terms/refund";
    }
    
    @GetMapping("/goods/register")
    public String goodsRegister() {
        return "goods/register";
    }
    
    
}