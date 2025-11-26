package com.itwillbs.service;

import java.util.List;
import javax.inject.Inject;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.itwillbs.domain.CartVO;
import com.itwillbs.persistence.CartDAO;

/**
 * 장바구니 Service (비즈니스 로직)
 * 
 * 역할:
 * 1. DAO와 Controller 사이의 중간 계층
 * 2. 비즈니스 로직 처리 (중복 체크, 재고 확인 등)
 * 3. 트랜잭션 관리
 * 
 * @Transactional: 메서드 실행 중 에러 발생 시 자동 롤백
 */
@Service
public class CartService {
    
    @Inject
    private CartDAO cartDAO;
    
    /**
     * 장바구니에 상품 추가
     * 
     * 비즈니스 로직:
     * 1. 이미 장바구니에 있는지 확인 (중복 체크)
     * 2. 중복이면 → 기존 수량에 추가
     * 3. 중복 아니면 → 새로 추가
     * 
     * @param vo 장바구니 정보
     * @throws RuntimeException 재고 부족 시
     */
    @Transactional
    public void addToCart(CartVO vo) {
        System.out.println("========== CartService.addToCart() ==========");
        System.out.println("요청 데이터: " + vo);
        
        // 1. 중복 체크
        CartVO existing = cartDAO.checkDuplicate(vo);
        
        if (existing != null) {
            // 2-1. 이미 장바구니에 있음 → 수량만 증가
            System.out.println("중복 상품 발견 - 수량 증가");
            System.out.println("기존 수량: " + existing.getCart_quantity());
            System.out.println("추가 수량: " + vo.getCart_quantity());
            
            // 새로운 수량 = 기존 수량 + 추가 수량
            int newQuantity = existing.getCart_quantity() + vo.getCart_quantity();
            System.out.println("변경될 수량: " + newQuantity);
            
            // 재고 확인 (있다면)
            if (existing.getGoods_stock() > 0 && newQuantity > existing.getGoods_stock()) {
                throw new RuntimeException("재고가 부족합니다. (현재 재고: " + existing.getGoods_stock() + "개)");
            }
            
            existing.setCart_quantity(newQuantity);
            cartDAO.updateCartQuantity(existing);
            
            System.out.println("수량 업데이트 완료!");
            
        } else {
            // 2-2. 장바구니에 없음 → 새로 추가
            System.out.println("새로운 상품 추가");
            
            // 수량이 지정되지 않았으면 1로 설정
            if (vo.getCart_quantity() <= 0) {
                vo.setCart_quantity(1);
            }
            
            cartDAO.insertCart(vo);
            
            System.out.println("장바구니 추가 완료!");
        }
    }
    
    /**
     * 회원별 장바구니 목록 조회
     * 
     * @param member_id 회원 ID
     * @return 장바구니 목록 (상품 정보 포함)
     */
    public List<CartVO> getCartList(int member_id) {
        System.out.println("========== CartService.getCartList() ==========");
        System.out.println("회원 ID: " + member_id);
        
        List<CartVO> cartList = cartDAO.getCartByMember(member_id);
        
        if (cartList != null && !cartList.isEmpty()) {
            System.out.println("장바구니 조회 성공: " + cartList.size() + "개");
            
            // 각 상품의 총 가격 계산하여 로그 출력
            int totalAmount = 0;
            for (CartVO cart : cartList) {
                int itemTotal = cart.getGoods_price() * cart.getCart_quantity();
                totalAmount += itemTotal;
                System.out.println("  - " + cart.getGoods_name_kr() + 
                                 " (" + cart.getCart_quantity() + "개) = " + 
                                 itemTotal + "원");
            }
            System.out.println("전체 금액: " + totalAmount + "원");
        } else {
            System.out.println("장바구니가 비어있습니다.");
        }
        
        return cartList;
    }
    
    /**
     * 장바구니 수량 변경
     * 
     * 비즈니스 로직:
     * - 수량은 1 이상이어야 함
     * - 재고 수량을 초과할 수 없음
     * 
     * @param vo 장바구니 정보 (cart_id, cart_quantity)
     * @throws RuntimeException 유효성 검증 실패 시
     */
    @Transactional
    public void updateQuantity(CartVO vo) {
        System.out.println("========== CartService.updateQuantity() ==========");
        System.out.println("장바구니 ID: " + vo.getCart_id());
        System.out.println("변경할 수량: " + vo.getCart_quantity());
        
        // 수량 유효성 검증
        if (vo.getCart_quantity() < 1) {
            throw new RuntimeException("수량은 1개 이상이어야 합니다.");
        }
        
        cartDAO.updateCartQuantity(vo);
        
        System.out.println("수량 변경 완료!");
    }
    
    /**
     * 장바구니 상품 삭제 (개별)
     * 
     * @param cart_id 장바구니 ID
     */
    @Transactional
    public void removeCart(int cart_id) {
        System.out.println("========== CartService.removeCart() ==========");
        System.out.println("삭제할 장바구니 ID: " + cart_id);
        
        cartDAO.deleteCart(cart_id);
        
        System.out.println("장바구니 삭제 완료!");
    }
    
    /**
     * 회원의 전체 장바구니 삭제
     * 
     * 사용 시나리오:
     * - 주문 완료 후 장바구니 비우기
     * 
     * @param member_id 회원 ID
     */
    @Transactional
    public void clearCart(int member_id) {
        System.out.println("========== CartService.clearCart() ==========");
        System.out.println("회원 ID: " + member_id);
        
        cartDAO.deleteCartByMember(member_id);
        
        System.out.println("장바구니 전체 삭제 완료!");
    }
    
    /**
     * 장바구니 개수 조회
     * 
     * @param member_id 회원 ID
     * @return 장바구니에 담긴 상품 종류 개수
     */
    public int getCartCount(int member_id) {
        System.out.println("========== CartService.getCartCount() ==========");
        System.out.println("회원 ID: " + member_id);
        
        int count = cartDAO.getCartCount(member_id);
        
        System.out.println("장바구니 개수: " + count);
        return count;
    }
    
    /**
     * 선택한 장바구니 상품들 삭제
     * 
     * @param cartIds 삭제할 장바구니 ID 리스트
     */
    @Transactional
    public void removeSelectedCarts(List<Integer> cartIds) {
        System.out.println("========== CartService.removeSelectedCarts() ==========");
        System.out.println("삭제할 장바구니 ID 목록: " + cartIds);
        
        if (cartIds == null || cartIds.isEmpty()) {
            throw new RuntimeException("삭제할 상품을 선택해주세요.");
        }
        
        cartDAO.deleteCartByIds(cartIds);
        
        System.out.println("선택한 장바구니 삭제 완료!");
    }
    
    /**
     * 장바구니 총 금액 계산
     * 
     * @param member_id 회원 ID
     * @return 장바구니의 모든 상품 총 금액
     */
    public int calculateTotalAmount(int member_id) {
        System.out.println("========== CartService.calculateTotalAmount() ==========");
        
        List<CartVO> cartList = cartDAO.getCartByMember(member_id);
        
        int totalAmount = 0;
        if (cartList != null) {
            for (CartVO cart : cartList) {
                totalAmount += cart.getGoods_price() * cart.getCart_quantity();
            }
        }
        
        System.out.println("총 금액: " + totalAmount + "원");
        return totalAmount;
    }
}