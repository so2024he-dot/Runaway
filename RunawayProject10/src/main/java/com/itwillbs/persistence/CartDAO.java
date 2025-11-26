package com.itwillbs.persistence;

import java.util.List;
import javax.inject.Inject;
import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;
import com.itwillbs.domain.CartVO;

/**
 * 장바구니 DAO (Data Access Object)
 * MyBatis를 사용하여 CART 테이블과 통신
 * 
 * 주요 기능:
 * 1. 장바구니 추가
 * 2. 장바구니 조회 (회원별)
 * 3. 장바구니 수량 변경
 * 4. 장바구니 삭제 (개별/전체)
 * 5. 장바구니 개수 조회
 * 6. 중복 체크
 */
@Repository
public class CartDAO {
    
    @Inject
    private SqlSession sqlSession;
    
    // MyBatis Mapper XML의 namespace
    private static final String NAMESPACE = "com.itwillbs.mapper.CartMapper";
    
    /**
     * 장바구니에 상품 추가
     * @param vo 장바구니 정보 (member_id, goods_id, cart_quantity)
     * 
     * 사용 시나리오:
     * - 상품 상세 페이지에서 "장바구니 담기" 버튼 클릭
     * - 상품 목록에서 직접 장바구니 추가
     * 
     * 주의사항:
     * - UNIQUE KEY(member_id, goods_id) 제약조건 있음
     * - 중복 추가 시 에러 발생 → Service에서 처리
     */
    public void insertCart(CartVO vo) {
        System.out.println("========== CartDAO.insertCart() ==========");
        System.out.println("추가할 상품 ID: " + vo.getGoods_id());
        System.out.println("회원 ID: " + vo.getMember_id());
        System.out.println("수량: " + vo.getCart_quantity());
        
        sqlSession.insert(NAMESPACE + ".insertCart", vo);
        
        System.out.println("장바구니 추가 완료!");
    }
    
    /**
     * 회원별 장바구니 목록 조회
     * @param member_id 회원 ID
     * @return 장바구니 목록 (상품 정보 포함)
     * 
     * 반환 데이터:
     * - CART 테이블의 모든 컬럼
     * - GOODSLIST 테이블의 상품 정보 (JOIN)
     * 
     * 정렬:
     * - 최신 추가 순 (created_at DESC)
     */
    public List<CartVO> getCartByMember(int member_id) {
        System.out.println("========== CartDAO.getCartByMember() ==========");
        System.out.println("조회할 회원 ID: " + member_id);
        
        List<CartVO> cartList = sqlSession.selectList(NAMESPACE + ".getCartByMember", member_id);
        
        System.out.println("조회된 장바구니 수: " + (cartList != null ? cartList.size() : 0));
        return cartList;
    }
    
    /**
     * 장바구니 수량 변경
     * @param vo 장바구니 정보 (cart_id, cart_quantity)
     * 
     * 사용 시나리오:
     * - 장바구니 페이지에서 수량 증가/감소 버튼 클릭
     * 
     * 주의사항:
     * - 수량은 1 이상이어야 함 (Controller에서 검증)
     * - 재고 수량을 초과할 수 없음 (Controller에서 검증)
     */
    public void updateCartQuantity(CartVO vo) {
        System.out.println("========== CartDAO.updateCartQuantity() ==========");
        System.out.println("장바구니 ID: " + vo.getCart_id());
        System.out.println("변경할 수량: " + vo.getCart_quantity());
        
        sqlSession.update(NAMESPACE + ".updateCartQuantity", vo);
        
        System.out.println("수량 변경 완료!");
    }
    
    /**
     * 장바구니 상품 삭제 (개별)
     * @param cart_id 장바구니 ID
     * 
     * 사용 시나리오:
     * - 장바구니 페이지에서 "삭제" 버튼 클릭
     */
    public void deleteCart(int cart_id) {
        System.out.println("========== CartDAO.deleteCart() ==========");
        System.out.println("삭제할 장바구니 ID: " + cart_id);
        
        sqlSession.delete(NAMESPACE + ".deleteCart", cart_id);
        
        System.out.println("장바구니 삭제 완료!");
    }
    
    /**
     * 회원의 전체 장바구니 삭제
     * @param member_id 회원 ID
     * 
     * 사용 시나리오:
     * - 주문 완료 후 장바구니 비우기
     * - 회원 탈퇴 시 장바구니 삭제 (CASCADE로 자동 삭제되지만 명시적 호출 가능)
     */
    public void deleteCartByMember(int member_id) {
        System.out.println("========== CartDAO.deleteCartByMember() ==========");
        System.out.println("삭제할 회원 ID: " + member_id);
        
        sqlSession.delete(NAMESPACE + ".deleteCartByMember", member_id);
        
        System.out.println("회원의 전체 장바구니 삭제 완료!");
    }
    
    /**
     * 장바구니 개수 조회
     * @param member_id 회원 ID
     * @return 장바구니에 담긴 상품 종류 개수 (수량 아님!)
     * 
     * 사용 시나리오:
     * - 헤더의 장바구니 아이콘 옆 뱃지 표시
     * 
     * 주의:
     * - 상품 A가 3개 있어도 1개로 카운트
     */
    public int getCartCount(int member_id) {
        System.out.println("========== CartDAO.getCartCount() ==========");
        System.out.println("조회할 회원 ID: " + member_id);
        
        Integer count = sqlSession.selectOne(NAMESPACE + ".getCartCount", member_id);
        
        System.out.println("장바구니 개수: " + count);
        return count != null ? count : 0;
    }
    
    /**
     * 장바구니 중복 체크
     * @param vo 장바구니 정보 (member_id, goods_id)
     * @return 이미 장바구니에 있으면 해당 CartVO, 없으면 null
     * 
     * 사용 시나리오:
     * - 장바구니 추가 전 중복 체크
     * - 중복이면 수량만 증가, 아니면 새로 추가
     * 
     * 비즈니스 로직:
     * - Service에서 이 메서드로 중복 확인
     * - 중복이면: updateCartQuantity()
     * - 중복 아니면: insertCart()
     */
    public CartVO checkDuplicate(CartVO vo) {
        System.out.println("========== CartDAO.checkDuplicate() ==========");
        System.out.println("회원 ID: " + vo.getMember_id());
        System.out.println("상품 ID: " + vo.getGoods_id());
        
        CartVO existing = sqlSession.selectOne(NAMESPACE + ".checkDuplicate", vo);
        
        if (existing != null) {
            System.out.println("중복 발견! 기존 장바구니 ID: " + existing.getCart_id());
        } else {
            System.out.println("중복 없음 - 새로 추가 가능");
        }
        
        return existing;
    }
    
    /**
     * 선택한 장바구니 상품들 삭제
     * @param cartIds 삭제할 장바구니 ID 리스트
     * 
     * 사용 시나리오:
     * - 장바구니에서 체크박스로 여러 상품 선택 후 "선택 삭제"
     * 
     * 참고:
     * - MyBatis foreach를 사용하여 IN 절로 처리
     */
    public void deleteCartByIds(List<Integer> cartIds) {
        System.out.println("========== CartDAO.deleteCartByIds() ==========");
        System.out.println("삭제할 장바구니 ID 목록: " + cartIds);
        
        sqlSession.delete(NAMESPACE + ".deleteCartByIds", cartIds);
        
        System.out.println("선택한 장바구니 삭제 완료!");
    }
}