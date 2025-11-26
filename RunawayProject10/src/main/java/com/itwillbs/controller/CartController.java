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

import com.itwillbs.domain.CartVO;
import com.itwillbs.domain.MemberVO;
import com.itwillbs.service.CartService;

/**
 * 장바구니 Controller
 * - 장바구니 추가, 조회, 수정, 삭제 기능
 */
@Controller
@RequestMapping("/cart")
public class CartController {
    
    @Inject
    private CartService cartService;
    
    // ========================================
    // 페이지 이동 (GET)
    // ========================================
    
    /**
     * 장바구니 페이지 이동
     * GET /cart/list
     */
    @GetMapping("/list")
    public String cartPage(HttpSession session, Model model) {
        // 로그인 체크
        MemberVO member = (MemberVO) session.getAttribute("member");
        if (member == null) {
            return "redirect:/member/login?redirect=/cart/list";
        }
        
        // 장바구니 목록 조회
        List<CartVO> cartList = cartService.getCartList(member.getMember_id());
        model.addAttribute("cartList", cartList);
        
        return "cart/list";
    }
    
    // ========================================
    // API 엔드포인트 (POST, GET, PUT, DELETE)
    // ========================================
    
    /**
     * 장바구니에 상품 추가
     * POST /cart/add
     * 
     * Request Body:
     * {
     *   "goods_id": 1,
     *   "cart_quantity": 2
     * }
     */
    @PostMapping("/add")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> addToCart(
            @RequestBody CartVO vo,
            HttpSession session) {
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            // 로그인 체크
            MemberVO member = (MemberVO) session.getAttribute("member");
            if (member == null) {
                result.put("success", false);
                result.put("message", "로그인이 필요합니다.");
                return new ResponseEntity<>(result, HttpStatus.UNAUTHORIZED);
            }
            
            System.out.println("========== 장바구니 추가 요청 ==========");
            System.out.println("회원 ID: " + member.getMember_id());
            System.out.println("상품 ID: " + vo.getGoods_id());
            System.out.println("수량: " + vo.getCart_quantity());
            
            // 필수 값 검증
            if (vo.getGoods_id() <= 0) {
                result.put("success", false);
                result.put("message", "잘못된 상품입니다.");
                return new ResponseEntity<>(result, HttpStatus.BAD_REQUEST);
            }
            
            if (vo.getCart_quantity() <= 0) {
                vo.setCart_quantity(1); // 기본값 1
            }
            
            // 회원 ID 설정
            vo.setMember_id(member.getMember_id());
            
            // 장바구니에 추가
            cartService.addToCart(vo);
            
            // 장바구니 개수 조회
            int cartCount = cartService.getCartCount(member.getMember_id());
            
            result.put("success", true);
            result.put("message", "장바구니에 추가되었습니다.");
            result.put("cartCount", cartCount);
            
            System.out.println("장바구니 추가 성공!");
            return new ResponseEntity<>(result, HttpStatus.OK);
            
        } catch (RuntimeException e) {
            // 비즈니스 로직 에러 (재고 부족 등)
            System.out.println("장바구니 추가 실패: " + e.getMessage());
            result.put("success", false);
            result.put("message", e.getMessage());
            return new ResponseEntity<>(result, HttpStatus.BAD_REQUEST);
            
        } catch (Exception e) {
            // 시스템 에러
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "장바구니 추가 중 오류가 발생했습니다.");
            return new ResponseEntity<>(result, HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }
    
    /**
     * 장바구니 목록 조회 (JSON)
     * GET /cart/items
     */
    @GetMapping("/items")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> getCartItems(HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        
        try {
            // 로그인 체크
            MemberVO member = (MemberVO) session.getAttribute("member");
            if (member == null) {
                result.put("success", false);
                result.put("message", "로그인이 필요합니다.");
                return new ResponseEntity<>(result, HttpStatus.UNAUTHORIZED);
            }
            
            System.out.println("========== 장바구니 조회 ==========");
            System.out.println("회원 ID: " + member.getMember_id());
            
            // 장바구니 목록 조회
            List<CartVO> cartList = cartService.getCartList(member.getMember_id());
            
            // 총 금액 계산
            int totalAmount = cartService.calculateTotalAmount(member.getMember_id());
            
            result.put("success", true);
            result.put("cartList", cartList);
            result.put("totalAmount", totalAmount);
            result.put("cartCount", cartList != null ? cartList.size() : 0);
            
            System.out.println("장바구니 조회 성공! (" + (cartList != null ? cartList.size() : 0) + "개)");
            return new ResponseEntity<>(result, HttpStatus.OK);
            
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "장바구니 조회 중 오류가 발생했습니다.");
            return new ResponseEntity<>(result, HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }
    
    /**
     * 장바구니 개수 조회
     * GET /cart/count
     */
    @GetMapping("/count")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> getCartCount(HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        
        try {
            // 로그인 체크
            MemberVO member = (MemberVO) session.getAttribute("member");
            if (member == null) {
                result.put("success", true);
                result.put("cartCount", 0);
                return new ResponseEntity<>(result, HttpStatus.OK);
            }
            
            // 장바구니 개수 조회
            int cartCount = cartService.getCartCount(member.getMember_id());
            
            result.put("success", true);
            result.put("cartCount", cartCount);
            
            return new ResponseEntity<>(result, HttpStatus.OK);
            
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "장바구니 개수 조회 중 오류가 발생했습니다.");
            return new ResponseEntity<>(result, HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }
    
    /**
     * 장바구니 수량 변경
     * PUT /cart/update
     * 
     * Request Body:
     * {
     *   "cart_id": 1,
     *   "cart_quantity": 3
     * }
     */
    @PutMapping("/update")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> updateQuantity(
            @RequestBody CartVO vo,
            HttpSession session) {
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            // 로그인 체크
            MemberVO member = (MemberVO) session.getAttribute("member");
            if (member == null) {
                result.put("success", false);
                result.put("message", "로그인이 필요합니다.");
                return new ResponseEntity<>(result, HttpStatus.UNAUTHORIZED);
            }
            
            System.out.println("========== 장바구니 수량 변경 ==========");
            System.out.println("장바구니 ID: " + vo.getCart_id());
            System.out.println("변경할 수량: " + vo.getCart_quantity());
            
            // 필수 값 검증
            if (vo.getCart_id() <= 0) {
                result.put("success", false);
                result.put("message", "잘못된 장바구니 정보입니다.");
                return new ResponseEntity<>(result, HttpStatus.BAD_REQUEST);
            }
            
            if (vo.getCart_quantity() <= 0) {
                result.put("success", false);
                result.put("message", "수량은 1개 이상이어야 합니다.");
                return new ResponseEntity<>(result, HttpStatus.BAD_REQUEST);
            }
            
            // 장바구니 수량 변경
            cartService.updateQuantity(vo);
            
            // 총 금액 재계산
            int totalAmount = cartService.calculateTotalAmount(member.getMember_id());
            
            result.put("success", true);
            result.put("message", "수량이 변경되었습니다.");
            result.put("totalAmount", totalAmount);
            
            System.out.println("장바구니 수량 변경 완료!");
            return new ResponseEntity<>(result, HttpStatus.OK);
            
        } catch (RuntimeException e) {
            System.out.println("수량 변경 실패: " + e.getMessage());
            result.put("success", false);
            result.put("message", e.getMessage());
            return new ResponseEntity<>(result, HttpStatus.BAD_REQUEST);
            
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "수량 변경 중 오류가 발생했습니다.");
            return new ResponseEntity<>(result, HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }
    
    /**
     * 장바구니 상품 삭제 (개별)
     * DELETE /cart/delete/{cart_id}
     */
    @DeleteMapping("/delete/{cart_id}")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> removeCart(
            @PathVariable int cart_id,
            HttpSession session) {
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            // 로그인 체크
            MemberVO member = (MemberVO) session.getAttribute("member");
            if (member == null) {
                result.put("success", false);
                result.put("message", "로그인이 필요합니다.");
                return new ResponseEntity<>(result, HttpStatus.UNAUTHORIZED);
            }
            
            System.out.println("========== 장바구니 삭제 ==========");
            System.out.println("장바구니 ID: " + cart_id);
            
            // 장바구니 삭제
            cartService.removeCart(cart_id);
            
            // 남은 장바구니 개수 조회
            int cartCount = cartService.getCartCount(member.getMember_id());
            
            result.put("success", true);
            result.put("message", "장바구니에서 삭제되었습니다.");
            result.put("cartCount", cartCount);
            
            System.out.println("장바구니 삭제 완료!");
            return new ResponseEntity<>(result, HttpStatus.OK);
            
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "장바구니 삭제 중 오류가 발생했습니다.");
            return new ResponseEntity<>(result, HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }
    
    /**
     * 장바구니 전체 삭제
     * DELETE /cart/clear
     */
    @DeleteMapping("/clear")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> clearCart(HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        
        try {
            // 로그인 체크
            MemberVO member = (MemberVO) session.getAttribute("member");
            if (member == null) {
                result.put("success", false);
                result.put("message", "로그인이 필요합니다.");
                return new ResponseEntity<>(result, HttpStatus.UNAUTHORIZED);
            }
            
            System.out.println("========== 장바구니 전체 삭제 ==========");
            System.out.println("회원 ID: " + member.getMember_id());
            
            // 장바구니 전체 삭제
            cartService.clearCart(member.getMember_id());
            
            result.put("success", true);
            result.put("message", "장바구니가 비워졌습니다.");
            result.put("cartCount", 0);
            
            System.out.println("장바구니 전체 삭제 완료!");
            return new ResponseEntity<>(result, HttpStatus.OK);
            
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "장바구니 삭제 중 오류가 발생했습니다.");
            return new ResponseEntity<>(result, HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }
    
    /**
     * 선택한 장바구니 상품들 삭제
     * POST /cart/delete-selected
     * 
     * Request Body:
     * {
     *   "cartIds": [1, 2, 3]
     * }
     */
    @PostMapping("/delete-selected")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> deleteSelected(
            @RequestBody Map<String, List<Integer>> requestData,
            HttpSession session) {
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            // 로그인 체크
            MemberVO member = (MemberVO) session.getAttribute("member");
            if (member == null) {
                result.put("success", false);
                result.put("message", "로그인이 필요합니다.");
                return new ResponseEntity<>(result, HttpStatus.UNAUTHORIZED);
            }
            
            List<Integer> cartIds = requestData.get("cartIds");
            
            System.out.println("========== 선택 상품 삭제 ==========");
            System.out.println("삭제할 장바구니 ID: " + cartIds);
            
            if (cartIds == null || cartIds.isEmpty()) {
                result.put("success", false);
                result.put("message", "삭제할 상품을 선택해주세요.");
                return new ResponseEntity<>(result, HttpStatus.BAD_REQUEST);
            }
            
            // 선택한 장바구니 상품들 삭제
            cartService.removeSelectedCarts(cartIds);
            
            // 남은 장바구니 개수 조회
            int cartCount = cartService.getCartCount(member.getMember_id());
            
            result.put("success", true);
            result.put("message", cartIds.size() + "개 상품이 삭제되었습니다.");
            result.put("cartCount", cartCount);
            
            System.out.println("선택 상품 삭제 완료!");
            return new ResponseEntity<>(result, HttpStatus.OK);
            
        } catch (RuntimeException e) {
            System.out.println("삭제 실패: " + e.getMessage());
            result.put("success", false);
            result.put("message", e.getMessage());
            return new ResponseEntity<>(result, HttpStatus.BAD_REQUEST);
            
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "삭제 중 오류가 발생했습니다.");
            return new ResponseEntity<>(result, HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }
}