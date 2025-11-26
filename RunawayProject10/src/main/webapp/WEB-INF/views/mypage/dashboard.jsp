    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>마이페이지 - Runaway</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Noto Sans KR', sans-serif;
            background: #f8f9fa;
        }

        /* Header */
        header {
            background: #fff;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        nav {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 2rem;
        }

        .logo {
            font-size: 1.8rem;
            font-weight: bold;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-decoration: none;
        }

        .btn {
            padding: 0.7rem 1.5rem;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s;
        }

        .btn-outline {
            background: white;
            color: #667eea;
            border: 2px solid #667eea;
        }

        .btn-outline:hover {
            background: #667eea;
            color: white;
        }

        /* Container */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
        }

        .page-title {
            font-size: 2rem;
            color: #333;
            margin-bottom: 2rem;
        }

        /* Dashboard Grid */
        .dashboard-grid {
            display: grid;
            grid-template-columns: 280px 1fr;
            gap: 2rem;
        }

        /* Sidebar */
        .sidebar {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            box-shadow: 0 3px 15px rgba(0,0,0,0.1);
            height: fit-content;
            position: sticky;
            top: 100px;
        }

        .user-info {
            text-align: center;
            padding-bottom: 2rem;
            border-bottom: 2px solid #f0f0f0;
            margin-bottom: 2rem;
        }

        .user-avatar {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            color: white;
            margin: 0 auto 1rem;
            font-weight: bold;
        }

        .user-name {
            font-size: 1.2rem;
            font-weight: bold;
            margin-bottom: 0.5rem;
            color: #333;
        }

        .user-email {
            font-size: 0.9rem;
            color: #666;
        }

        .menu-list {
            list-style: none;
        }

        .menu-item {
            margin-bottom: 0.5rem;
        }

        .menu-item a {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            padding: 1rem;
            color: #666;
            text-decoration: none;
            border-radius: 10px;
            transition: all 0.3s;
        }

        .menu-item a:hover {
            background: #f0f0f0;
            color: #667eea;
        }

        .menu-item a.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        /* Main Content */
        .main-content {
            display: flex;
            flex-direction: column;
            gap: 2rem;
        }

        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
        }

        .stat-card {
            background: white;
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.1);
            text-align: center;
            transition: all 0.3s;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0,0,0,0.15);
        }

        .stat-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
        }

        .stat-value {
            font-size: 2rem;
            font-weight: bold;
            color: #667eea;
            margin-bottom: 0.5rem;
        }

        .stat-label {
            font-size: 0.9rem;
            color: #666;
        }

        /* Section Card */
        .section-card {
            background: white;
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.1);
        }

        .section-title {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 1.3rem;
            font-weight: bold;
            margin-bottom: 1.5rem;
            color: #333;
        }

        .view-all {
            font-size: 0.9rem;
            color: #667eea;
            text-decoration: none;
            transition: color 0.3s;
        }

        .view-all:hover {
            color: #764ba2;
        }

        /* Item List */
        .item-list {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }

        .item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem;
            border: 2px solid #f0f0f0;
            border-radius: 10px;
            transition: all 0.3s;
        }

        .item:hover {
            border-color: #667eea;
            background: #f8f9ff;
        }

        .item-info {
            flex: 1;
        }

        .item-title {
            font-weight: bold;
            margin-bottom: 0.3rem;
            color: #333;
        }

        .item-date {
            font-size: 0.85rem;
            color: #666;
        }

        .item-status {
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }

        .status-active {
            background: #e3f2fd;
            color: #2196f3;
        }

        .status-pending {
            background: #fff3e0;
            color: #ff9800;
        }

        .status-completed {
            background: #e8f5e9;
            color: #4caf50;
        }

        .empty-state {
            text-align: center;
            padding: 3rem;
            color: #999;
        }

        .empty-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
        }

        .quick-actions {
            display: flex;
            gap: 1rem;
            flex-wrap: wrap;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 1rem 2rem;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }

        .loading {
            text-align: center;
            padding: 2rem;
        }

        .spinner {
            border: 4px solid #f3f3f3;
            border-top: 4px solid #667eea;
            border-radius: 50%;
            width: 40px;
            height: 40px;
            animation: spin 1s linear infinite;
            margin: 0 auto 1rem;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        @media (max-width: 968px) {
            .dashboard-grid {
                grid-template-columns: 1fr;
            }

            .sidebar {
                position: static;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .quick-actions {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header>
        <nav>
            <a href="${pageContext.request.contextPath}/" class="logo">🏃 Runaway</a>
            <a href="${pageContext.request.contextPath}/member/logout" class="btn btn-outline">로그아웃</a>
        </nav>
    </header>

    <!-- Main Content -->
    <div class="container">
        <h1 class="page-title">마이페이지</h1>

        <div class="dashboard-grid">
            <!-- Sidebar -->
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
                        <a href="${pageContext.request.contextPath}/mypage/dashboard" class="active">
                            📊 대시보드
                        </a>
                    </li>
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/mypage/reservations">
                            📅 예약 내역
                        </a>
                    </li>
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/mypage/orders">
                            🛍️ 주문 내역
                        </a>
                    </li>
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/mypage/profile">
                            ⚙️ 회원정보 수정
                        </a>
                    </li>
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/cart/list">
                            🛒 장바구니
                        </a>
                    </li>
                </ul>
            </aside>

            <!-- Main Dashboard -->
            <main class="main-content">
                <!-- Loading State -->
                <div id="loadingState" class="loading" style="display: none;">
                    <div class="spinner"></div>
                    <p>데이터를 불러오는 중...</p>
                </div>

                <!-- Stats Cards -->
                <div class="stats-grid" id="statsGrid">
                    <div class="stat-card">
                        <div class="stat-icon">📅</div>
                        <div class="stat-value" id="reservationCount">0</div>
                        <div class="stat-label">예약 내역</div>
                    </div>

                    <div class="stat-card">
                        <div class="stat-icon">🛍️</div>
                        <div class="stat-value" id="orderCount">0</div>
                        <div class="stat-label">주문 내역</div>
                    </div>

                    <div class="stat-card">
                        <div class="stat-icon">🛒</div>
                        <div class="stat-value" id="cartCount">0</div>
                        <div class="stat-label">장바구니</div>
                    </div>
                </div>

                <!-- Recent Reservations -->
                <div class="section-card">
                    <div class="section-title">
                        <span>최근 예약 내역</span>
                        <a href="${pageContext.request.contextPath}/mypage/reservations" class="view-all">
                            전체보기 →
                        </a>
                    </div>
                    <div class="item-list" id="recentReservations">
                        <div class="empty-state">
                            <div class="empty-icon">📅</div>
                            <p>예약 내역이 없습니다</p>
                        </div>
                    </div>
                </div>

                <!-- Recent Orders -->
                <div class="section-card">
                    <div class="section-title">
                        <span>최근 주문 내역</span>
                        <a href="${pageContext.request.contextPath}/mypage/orders" class="view-all">
                            전체보기 →
                        </a>
                    </div>
                    <div class="item-list" id="recentOrders">
                        <div class="empty-state">
                            <div class="empty-icon">🛍️</div>
                            <p>주문 내역이 없습니다</p>
                        </div>
                    </div>
                </div>

                <!-- Quick Actions -->
                <div class="section-card">
                    <div class="section-title">빠른 메뉴</div>
                    <div class="quick-actions">
                        <a href="${pageContext.request.contextPath}/reservation" class="btn btn-primary">
                            📅 새 예약하기
                        </a>
                        <a href="${pageContext.request.contextPath}/souvenirs" class="btn btn-outline">
                            🛍️ 상품 둘러보기
                        </a>
                        <a href="${pageContext.request.contextPath}/events" class="btn btn-outline">
                            🎉 이벤트 보기
                        </a>
                    </div>
                </div>
            </main>
        </div>
    </div>

    <script>
        // 페이지 로드 시 데이터 가져오기
        document.addEventListener('DOMContentLoaded', function() {
            console.log('=== 마이페이지 대시보드 로드 ===');
            loadDashboardData();
        });

        async function loadDashboardData() {
            const memberId = ${sessionScope.member.member_id};
            console.log('회원 ID:', memberId);

            showLoading(true);

            try {
                // 통합 대시보드 데이터 API 호출
                const response = await fetch('${pageContext.request.contextPath}/mypage/dashboard/data');
                
                if (response.ok) {
                    const data = await response.json();
                    console.log('대시보드 데이터:', data);

                    if (data.success) {
                        // 통계 업데이트
                        document.getElementById('reservationCount').textContent = data.reservationCount || 0;
                        document.getElementById('orderCount').textContent = data.orderCount || 0;
                        document.getElementById('cartCount').textContent = data.cartCount || 0;
                    }
                }
                
                // 최근 예약 내역
                await loadRecentReservations(memberId);
                
                // 최근 주문 내역
                await loadRecentOrders(memberId);
                
            } catch (error) {
                console.error('대시보드 데이터 로드 실패:', error);
            } finally {
                showLoading(false);
            }
        }

        async function loadRecentReservations(memberId) {
            try {
                console.log('예약 내역 조회 중...');
                
                // 부스 예약
                const boothResponse = await fetch('${pageContext.request.contextPath}/booth/member/' + memberId);
                const booths = boothResponse.ok ? await boothResponse.json() : [];

                // 사물함 예약
                const cabinResponse = await fetch('${pageContext.request.contextPath}/cabin/member/' + memberId);
                const cabins = cabinResponse.ok ? await cabinResponse.json() : [];

                const allReservations = [
                    ...(Array.isArray(booths) ? booths.map(b => ({...b, type: 'booth'})) : []),
                    ...(Array.isArray(cabins) ? cabins.map(c => ({...c, type: 'cabin'})) : [])
                ];

                console.log('예약 내역:', allReservations);

                const container = document.getElementById('recentReservations');

                if (allReservations.length > 0) {
                    container.innerHTML = '';
                    
                    // 최근 3개만 표시
                    allReservations.slice(0, 3).forEach(item => {
                        const isActive = true; // 실제로는 날짜 확인 필요
                        
                        container.innerHTML += `
                            <div class="item">
                                <div class="item-info">
                                    <div class="item-title">
                                        ${item.type === 'booth' ? '🚿 샤워부스' : '🔒 사물함'} 예약
                                    </div>
                                    <div class="item-date">
                                        예약번호: #${item.booth_id || item.cabinet_id}
                                    </div>
                                </div>
                                <span class="item-status ${isActive ? 'status-active' : 'status-completed'}">
                                    ${isActive ? '이용중' : '완료'}
                                </span>
                            </div>
                        `;
                    });
                }
            } catch (error) {
                console.error('예약 내역 조회 실패:', error);
            }
        }

        async function loadRecentOrders(memberId) {
            try {
                console.log('주문 내역 조회 중...');
                
                const response = await fetch('${pageContext.request.contextPath}/pay/member/' + memberId);
                
                if (response.ok) {
                    const orders = await response.json();
                    console.log('주문 내역:', orders);

                    const container = document.getElementById('recentOrders');

                    if (orders && orders.length > 0) {
                        container.innerHTML = '';
                        
                        // 최근 3개만 표시
                        orders.slice(0, 3).forEach(order => {
                            const statusClass = 
                                order.pay_status === '결제완료' ? 'status-active' :
                                order.pay_status === '배송중' ? 'status-pending' :
                                'status-completed';

                            container.innerHTML += `
                                <div class="item">
                                    <div class="item-info">
                                        <div class="item-title">
                                            💳 ${(order.pay_price || 0).toLocaleString()}원
                                        </div>
                                        <div class="item-date">
                                            ${order.pay_date || '날짜 정보 없음'}
                                        </div>
                                    </div>
                                    <span class="item-status ${statusClass}">
                                        ${order.pay_status || '확인중'}
                                    </span>
                                </div>
                            `;
                        });
                    }
                }
            } catch (error) {
                console.error('주문 내역 조회 실패:', error);
            }
        }

        function showLoading(show) {
            const loadingState = document.getElementById('loadingState');
            const statsGrid = document.getElementById('statsGrid');
            
            if (show) {
                loadingState.style.display = 'block';
                statsGrid.style.opacity = '0.5';
            } else {
                loadingState.style.display = 'none';
                statsGrid.style.opacity = '1';
            }
        }
    </script>
</body>
</html>

    
