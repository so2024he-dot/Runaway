    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>주문 내역 - Runaway</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Noto Sans KR', sans-serif; background: #f8f9fa; }

        header { background: #fff; box-shadow: 0 2px 5px rgba(0,0,0,0.1); position: sticky; top: 0; z-index: 1000; }
        nav { max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center; padding: 1rem 2rem; }
        .logo { font-size: 1.8rem; font-weight: bold; color: #00a8ff; text-decoration: none; }

        .container { max-width: 1200px; margin: 0 auto; padding: 2rem; }
        .page-title { font-size: 2rem; color: #333; margin-bottom: 2rem; }

        .dashboard-grid { display: grid; grid-template-columns: 250px 1fr; gap: 2rem; }

        .sidebar { background: white; border-radius: 15px; padding: 2rem; box-shadow: 0 3px 15px rgba(0,0,0,0.1); height: fit-content; }
        .user-info { text-align: center; padding-bottom: 2rem; border-bottom: 2px solid #f0f0f0; margin-bottom: 2rem; }
        .user-avatar { width: 80px; height: 80px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 2rem; color: white; margin: 0 auto 1rem; }
        .user-name { font-size: 1.2rem; font-weight: bold; margin-bottom: 0.5rem; }
        .user-email { font-size: 0.9rem; color: #666; }

        .menu-list { list-style: none; }
        .menu-item { margin-bottom: 0.5rem; }
        .menu-item a { display: block; padding: 1rem; color: #666; text-decoration: none; border-radius: 10px; transition: all 0.3s; }
        .menu-item a:hover, .menu-item a.active { background: #e3f2fd; color: #00a8ff; }

        .content-card { background: white; padding: 2rem; border-radius: 15px; box-shadow: 0 3px 15px rgba(0,0,0,0.1); }
        .section-title { font-size: 1.5rem; font-weight: bold; margin-bottom: 2rem; }

        .order-list { display: grid; gap: 1.5rem; }
        .order-item { padding: 2rem; border: 2px solid #e0e0e0; border-radius: 15px; }
        .order-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem; padding-bottom: 1rem; border-bottom: 2px solid #f0f0f0; }
        .order-date { font-size: 0.9rem; color: #666; }
        .order-number { font-weight: bold; color: #333; }
        .order-status { padding: 0.5rem 1rem; border-radius: 5px; font-size: 0.9rem; font-weight: bold; }
        .status-completed { background: #e8f5e9; color: #4caf50; }
        .status-pending { background: #fff3e0; color: #ff9800; }
        .status-shipping { background: #e3f2fd; color: #2196f3; }

        .order-body { display: flex; gap: 1.5rem; }
        .order-image { width: 100px; height: 100px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 10px; display: flex; align-items: center; justify-content: center; font-size: 2.5rem; flex-shrink: 0; }
        .order-info { flex: 1; }
        .order-title { font-size: 1.1rem; font-weight: bold; margin-bottom: 0.5rem; }
        .order-price { font-size: 1.3rem; color: #00a8ff; font-weight: bold; }

        .empty-state { text-align: center; padding: 4rem 2rem; color: #999; }
        .empty-icon { font-size: 4rem; margin-bottom: 1rem; }

        @media (max-width: 968px) {
            .dashboard-grid { grid-template-columns: 1fr; }
            .order-body { flex-direction: column; }
        }
    </style>
</head>
<body>
    <header>
        <nav>
            <a href="${pageContext.request.contextPath}/" class="logo">Runaway</a>
            <a href="${pageContext.request.contextPath}/member/logout">로그아웃</a>
        </nav>
    </header>

    <div class="container">
        <h1 class="page-title">마이페이지</h1>

        <div class="dashboard-grid">
            <aside class="sidebar">
                <div class="user-info">
                    <div class="user-avatar">
                        ${sessionScope.member.member_name.substring(0,1)}
                    </div>
                    <div class="user-name">${sessionScope.member.member_name}님</div>
                    <div class="user-email">${sessionScope.member.member_email}</div>
                </div>

                <ul class="menu-list">
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/mypage/dashboard">📊 대시보드</a>
                    </li>
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/mypage/reservations">📅 예약 내역</a>
                    </li>
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/mypage/orders" class="active">🛍️ 주문 내역</a>
                    </li>
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/mypage/profile">⚙️ 회원정보 수정</a>
                    </li>
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/cart/list">🛒 장바구니</a>
                    </li>
                </ul>
            </aside>

            <main>
                <div class="content-card">
                    <h2 class="section-title">주문 내역</h2>

                    <div class="order-list" id="orderList">
                        <div class="empty-state">
                            <div class="empty-icon">🛍️</div>
                            <p>주문 내역이 없습니다</p>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const memberId = ${sessionScope.member.member_id};
            loadOrders(memberId);
        });

        async function loadOrders(memberId) {
            try {
                const response = await fetch('${pageContext.request.contextPath}/pay/member/' + memberId);
                const orders = await response.json();

                if (orders && orders.length > 0) {
                    displayOrders(orders);
                }
            } catch (error) {
                console.error('Error loading orders:', error);
            }
        }

        function displayOrders(orders) {
            const container = document.getElementById('orderList');
            container.innerHTML = '';

            orders.forEach(order => {
                const statusClass = 
                    order.pay_status === '결제완료' ? 'status-completed' :
                    order.pay_status === '배송중' ? 'status-shipping' :
                    'status-pending';

                container.innerHTML += `
                    <div class="order-item">
                        <div class="order-header">
                            <div>
                                <div class="order-date">${order.pay_date || '날짜 정보 없음'}</div>
                                <div class="order-number">주문번호: #${order.pay_id}</div>
                            </div>
                            <span class="order-status ${statusClass}">${order.pay_status || '진행중'}</span>
                        </div>
                        <div class="order-body">
                            <div class="order-image">🛍️</div>
                            <div class="order-info">
                                <div class="order-title">기념품 주문</div>
                                <div class="order-price">${(order.pay_price || 0).toLocaleString()}원</div>
                            </div>
                        </div>
                    </div>
                `;
            });
        }
    </script>
</body>
</html>

    
