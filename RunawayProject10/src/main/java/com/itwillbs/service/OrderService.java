    package com.itwillbs.service;

import java.util.List;
import javax.inject.Inject;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.itwillbs.domain.OrderVO;
import com.itwillbs.domain.OrderItemVO;
import com.itwillbs.persistence.OrderDAO;

@Service
public class OrderService {
    
    @Inject
    private OrderDAO orderDAO;
    
    /**
     * 주문 생성 (트랜잭션 처리)
     */
    @Transactional
    public void createOrder(OrderVO orderVO, List<OrderItemVO> items) throws Exception {
        // 1. 주문 정보 저장
        orderDAO.insertOrder(orderVO);
        
        // 2. 주문 상품 상세 저장
        int orderId = orderVO.getOrder_id();
        for (OrderItemVO item : items) {
            item.setOrder_id(orderId);
            orderDAO.insertOrderItem(item);
        }
    }
    
    /**
     * 주문 조회
     */
    public OrderVO getOrder(int order_id) {
        return orderDAO.getOrder(order_id);
    }
    
    /**
     * 주문번호로 조회
     */
    public OrderVO getOrderByNumber(String order_number) {
        return orderDAO.getOrderByNumber(order_number);
    }
    
    /**
     * 회원별 주문 목록 조회
     */
    public List<OrderVO> getOrderByMember(int member_id) {
        return orderDAO.getOrderByMember(member_id);
    }
    
    /**
     * 전체 주문 목록
     */
    public List<OrderVO> getOrderList() {
        return orderDAO.getOrderList();
    }
    
    /**
     * 주문 상태 변경
     */
    public void updateOrderStatus(OrderVO orderVO) {
        orderDAO.updateOrderStatus(orderVO);
    }
    
    /**
     * 주문 취소
     */
    @Transactional
    public void cancelOrder(int order_id) {
        orderDAO.deleteOrder(order_id);
    }
    
    /**
     * 주문 상품 목록 조회
     */
    public List<OrderItemVO> getOrderItems(int order_id) {
        return orderDAO.getOrderItems(order_id);
    }
}

    
