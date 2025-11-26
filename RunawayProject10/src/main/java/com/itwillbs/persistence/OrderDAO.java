    package com.itwillbs.persistence;

import java.util.List;
import javax.inject.Inject;
import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;
import com.itwillbs.domain.OrderVO;
import com.itwillbs.domain.OrderItemVO;

@Repository
public class OrderDAO {
    
    @Inject
    private SqlSession sqlSession;
    
    private static final String NAMESPACE = "com.itwillbs.mapper.OrderMapper";
    
    /**
     * 주문 생성
     */
    public void insertOrder(OrderVO vo) {
        sqlSession.insert(NAMESPACE + ".insertOrder", vo);
    }
    
    /**
     * 주문 상품 상세 등록
     */
    public void insertOrderItem(OrderItemVO vo) {
        sqlSession.insert(NAMESPACE + ".insertOrderItem", vo);
    }
    
    /**
     * 주문 조회
     */
    public OrderVO getOrder(int order_id) {
        return sqlSession.selectOne(NAMESPACE + ".getOrder", order_id);
    }
    
    /**
     * 주문번호로 조회
     */
    public OrderVO getOrderByNumber(String order_number) {
        return sqlSession.selectOne(NAMESPACE + ".getOrderByNumber", order_number);
    }
    
    /**
     * 회원별 주문 목록 조회
     */
    public List<OrderVO> getOrderByMember(int member_id) {
        return sqlSession.selectList(NAMESPACE + ".getOrderByMember", member_id);
    }
    
    /**
     * 전체 주문 목록 조회
     */
    public List<OrderVO> getOrderList() {
        return sqlSession.selectList(NAMESPACE + ".getOrderList");
    }
    
    /**
     * 주문 상태 변경
     */
    public void updateOrderStatus(OrderVO vo) {
        sqlSession.update(NAMESPACE + ".updateOrderStatus", vo);
    }
    
    /**
     * 주문 삭제
     */
    public void deleteOrder(int order_id) {
        sqlSession.delete(NAMESPACE + ".deleteOrder", order_id);
    }
    
    /**
     * 주문 상품 목록 조회
     */
    public List<OrderItemVO> getOrderItems(int order_id) {
        return sqlSession.selectList(NAMESPACE + ".getOrderItems", order_id);
    }
}

    
