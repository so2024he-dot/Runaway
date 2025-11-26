    package com.itwillbs.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;
import javax.servlet.http.HttpSession;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import com.itwillbs.domain.*;
import com.itwillbs.persistence.MemberDAO;
import com.itwillbs.service.*;

/**
 * 마이페이지 컨트롤러 - 완전 버전
 */
@Controller
@RequestMapping("/mypage")
public class MypageController {
    
    @Inject
    private MemberDAO memberDAO;
    
    @Inject
    private BoothService boothService;
    
    @Inject
    private CabinService cabinService;
    
    @Inject
    private OrderService orderService;  // ✅ PayService 대신 OrderService 사용
    
    @Inject
    private CartService cartService;
    
    /**
     * 테스트용 메서드
     */
    @GetMapping("/test")
    @ResponseBody
    public String test() {
        return "✅ MypageController 작동중! " + System.currentTimeMillis();
    }
    
    /**
     * 마이페이지 메인 (대시보드)
     */
    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        System.out.println("========================================");
        System.out.println("=== 마이페이지 대시보드 ===");
        
        // 로그인 체크
        MemberVO member = (MemberVO) session.getAttribute("member");
        if (member == null) {
            System.out.println("❌ 로그인 안됨");
            return "redirect:/member/login";
        }
        
        System.out.println("✅ 회원 ID: " + member.getMember_id());
        System.out.println("✅ 회원 이름: " + member.getMember_name());
        
        model.addAttribute("member", member);
        
        return "mypage/dashboard";
    }
    
    /**
     * 대시보드 데이터 API (AJAX용)
     */
    @GetMapping("/dashboard/data")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> getDashboardData(HttpSession session) {
        System.out.println("=== 대시보드 데이터 조회 ===");
        
        MemberVO member = (MemberVO) session.getAttribute("member");
        if (member == null) {
            return new ResponseEntity<>(HttpStatus.UNAUTHORIZED);
        }
        
        Map<String, Object> data = new HashMap<>();
        
        try {
            int memberId = member.getMember_id();
            
            // 예약 내역 개수
            int reservationCount = 0;
            try {
                List<BoothVO> booths = boothService.getBoothByMember(memberId);
                List<CabinVO> cabins = cabinService.getCabinByMember(memberId);
                reservationCount = (booths != null ? booths.size() : 0) + 
                                  (cabins != null ? cabins.size() : 0);
            } catch (Exception e) {
                System.out.println("예약 내역 조회 실패: " + e.getMessage());
            }
            
            // 주문 내역 개수
            int orderCount = 0;
            try {
                List<OrderVO> orders = orderService.getOrderByMember(memberId);
                orderCount = orders != null ? orders.size() : 0;
            } catch (Exception e) {
                System.out.println("주문 내역 조회 실패: " + e.getMessage());
            }
            
            // 장바구니 개수
            int cartCount = 0;
            try {
                List<CartVO> carts = cartService.getCartList(memberId);
                cartCount = carts != null ? carts.size() : 0;
            } catch (Exception e) {
                System.out.println("장바구니 조회 실패: " + e.getMessage());
            }
            
            data.put("reservationCount", reservationCount);
            data.put("orderCount", orderCount);
            data.put("cartCount", cartCount);
            data.put("success", true);
            
            System.out.println("예약: " + reservationCount + ", 주문: " + orderCount + ", 장바구니: " + cartCount);
            
        } catch (Exception e) {
            e.printStackTrace();
            data.put("success", false);
            data.put("message", "데이터 조회 실패: " + e.getMessage());
        }
        
        return new ResponseEntity<>(data, HttpStatus.OK);
    }
    
    /**
     * 예약 내역 페이지
     */
    @GetMapping("/reservations")
    public String reservations(HttpSession session, Model model) {
        System.out.println("=== 예약 내역 페이지 ===");
        
        MemberVO member = (MemberVO) session.getAttribute("member");
        if (member == null) {
            return "redirect:/member/login";
        }
        
        model.addAttribute("member", member);
        return "mypage/reservations";
    }
    
    /**
     * 예약 내역 데이터 API
     */
    @GetMapping("/reservations/data")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> getReservationsData(HttpSession session) {
        System.out.println("=== 예약 내역 데이터 조회 ===");
        
        MemberVO member = (MemberVO) session.getAttribute("member");
        if (member == null) {
            return new ResponseEntity<>(HttpStatus.UNAUTHORIZED);
        }
        
        Map<String, Object> data = new HashMap<>();
        
        try {
            int memberId = member.getMember_id();
            
            List<BoothVO> booths = boothService.getBoothByMember(memberId);
            List<CabinVO> cabins = cabinService.getCabinByMember(memberId);
            
            data.put("booths", booths);
            data.put("cabins", cabins);
            data.put("success", true);
            
        } catch (Exception e) {
            e.printStackTrace();
            data.put("success", false);
            data.put("message", "예약 내역 조회 실패");
        }
        
        return new ResponseEntity<>(data, HttpStatus.OK);
    }
    
    /**
     * 주문 내역 페이지
     */
    @GetMapping("/orders")
    public String orders(HttpSession session, Model model) {
        System.out.println("=== 주문 내역 페이지 ===");
        
        MemberVO member = (MemberVO) session.getAttribute("member");
        if (member == null) {
            return "redirect:/member/login";
        }
        
        model.addAttribute("member", member);
        return "mypage/orders";
    }
    
    /**
     * 주문 내역 데이터 API
     */
    @GetMapping("/orders/data")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> getOrdersData(HttpSession session) {
        System.out.println("=== 주문 내역 데이터 조회 ===");
        
        MemberVO member = (MemberVO) session.getAttribute("member");
        if (member == null) {
            return new ResponseEntity<>(HttpStatus.UNAUTHORIZED);
        }
        
        Map<String, Object> data = new HashMap<>();
        
        try {
            int memberId = member.getMember_id();
            
            // OrderService 사용
            List<OrderVO> orders = orderService.getOrderByMember(memberId);
            
            // 각 주문의 상품 목록도 함께 조회
            if (orders != null && !orders.isEmpty()) {
                for (OrderVO order : orders) {
                    try {
                        List<OrderItemVO> items = orderService.getOrderItems(order.getOrder_id());
                        order.setItems(items);
                    } catch (Exception e) {
                        System.out.println("주문 상품 조회 실패: " + e.getMessage());
                    }
                }
            }
            
            data.put("orders", orders);
            data.put("success", true);
            
            System.out.println("주문 개수: " + (orders != null ? orders.size() : 0));
            
        } catch (Exception e) {
            e.printStackTrace();
            data.put("success", false);
            data.put("message", "주문 내역 조회 실패: " + e.getMessage());
        }
        
        return new ResponseEntity<>(data, HttpStatus.OK);
    }
    
    /**
     * 회원정보 수정 페이지
     */
    @GetMapping("/profile")
    public String profile(HttpSession session, Model model) {
        System.out.println("=== 회원정보 수정 페이지 ===");
        
        MemberVO member = (MemberVO) session.getAttribute("member");
        if (member == null) {
            return "redirect:/member/login";
        }
        
        // 최신 회원 정보 조회
        try {
            MemberVO latestMember = memberDAO.getMemberByEmail(member.getMember_email());
            if (latestMember != null) {
                session.setAttribute("member", latestMember);
                model.addAttribute("member", latestMember);
            }
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("member", member);
        }
        
        return "mypage/profile";
    }
    
    /**
     * 회원정보 수정 처리
     */
    @PostMapping("/update")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> updateProfile(
            @RequestBody MemberVO memberVO,
            HttpSession session) {
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            MemberVO member = (MemberVO) session.getAttribute("member");
            if (member == null) {
                result.put("success", false);
                result.put("message", "로그인이 필요합니다.");
                return new ResponseEntity<>(result, HttpStatus.UNAUTHORIZED);
            }
            
            // 회원 ID 설정
            memberVO.setMember_id(member.getMember_id());
            
            // 회원정보 업데이트
            memberDAO.updateMember(memberVO);
            
            // 세션 업데이트
            MemberVO updatedMember = memberDAO.getMemberByEmail(memberVO.getMember_email());
            session.setAttribute("member", updatedMember);
            
            result.put("success", true);
            result.put("message", "회원정보가 수정되었습니다.");
            
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "회원정보 수정에 실패했습니다.");
        }
        
        return new ResponseEntity<>(result, HttpStatus.OK);
    }
}

    
