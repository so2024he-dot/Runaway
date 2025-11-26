package com.itwillbs.controller;

import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import com.itwillbs.domain.MemberVO;

@Controller
@RequestMapping("/payment")
public class PaymentController {
    
    //  테스트용 (나중에 삭제해도 됨)
    @GetMapping("/test")
    @ResponseBody
    public String test() {
        return "PaymentController Working! " + System.currentTimeMillis();
    }
    
    //  장바구니 결제 페이지 (이게 중요!)
    @GetMapping("/checkout")
    public String checkoutPage(HttpSession session) {
        System.out.println("=== checkout 호출됨 ===");
        
        if (session.getAttribute("member") == null) {
            return "redirect:/member/login";
        }
        
        return "payment";
    }
    
    //  단일 상품 결제
    @GetMapping("")
    public String paymentPage(
            @RequestParam(required = false) Integer goodsId,
            @RequestParam(defaultValue = "1") int quantity,
            HttpSession session,
            Model model) {
        
        if (session.getAttribute("member") == null) {
            return "redirect:/member/login";
        }
        
        model.addAttribute("goodsId", goodsId);
        model.addAttribute("quantity", quantity);
        
        return "payment";
    }
}