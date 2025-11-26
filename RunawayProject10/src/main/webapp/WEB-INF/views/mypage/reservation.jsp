    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>예약 내역 - Runaway</title>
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

        .tabs { display: flex; gap: 1rem; margin-bottom: 2rem; border-bottom: 2px solid #e0e0e0; }
        .tab { padding: 1rem 1.5rem; cursor: pointer; border: none; background: none; font-size: 1rem; color: #666; transition: all 0.3s; }
        .tab.active { color: #00a8ff; border-bottom: 2px solid #00a8ff; font-weight: bold; }

        .reservation-list { display: grid; gap: 1.5rem; }
        .reservation-item { padding: 1.5rem; border: 2px solid #e0e0e0; border-radius: 15px; display: flex; justify-content: space-between; align-items: center; }
        .reservation-info { flex: 1; }
        .reservation-type { display: inline-block; padding: 0.3rem 0.8rem; background: #e3f2fd; color: #00a8ff; border-radius: 15px; font-size: 0.85rem; margin-bottom: 0.5rem; font-weight: bold; }
        .reservation-number { font-size: 1.1rem; font-weight: bold; margin-bottom: 0.5rem; }
        .reservation-date { font-size: 0.9rem; color: #666; }
        .reservation-status { padding: 0.5rem 1rem; border-radius: 5px; font-size: 0.9rem; font-weight: bold; }
        .status-active { background: #e8f5e9; color: #4caf50; }
        .status-expired { background: #ffebee; color: #f44336; }

        .empty-state { text-align: center; padding: 4rem 2rem; color: #999; }
        .empty-icon { font-size: 4rem; margin-bottom: 1rem; }

        @media (max-width: 968px) {
            .dashboard-grid { grid-template-columns: 1fr; }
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
                        <a href="${pageContext.request.contextPath}/mypage/reservations" class="active">📅 예약 내역</a>
                    </li>
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/mypage/orders">🛍️ 주문 내역</a>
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
                    <h2 class="section-title">예약 내역</h2>

                    <div class="tabs">
                        <button class="tab active" onclick="showTab('booth')">샤워부스</button>
                        <button class="tab" onclick="showTab('cabinet')">사물함</button>
                    </div>

                    <div id="booth-content" class="reservation-list">
                        <div class="empty-state">
                            <div class="empty-icon">🚿</div>
                            <p>샤워부스 예약 내역이 없습니다</p>
                        </div>
                    </div>

                    <div id="cabinet-content" class="reservation-list" style="display: none;">
                        <div class="empty-state">
                            <div class="empty-icon">🔒</div>
                            <p>사물함 예약 내역이 없습니다</p>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>

    <script>
        let currentTab = 'booth';

        // 페이지 로드 시 예약 내역 가져오기
        document.addEventListener('DOMContentLoaded', function() {
            const memberId = ${sessionScope.member.member_id};
            loadReservations(memberId);
        });

        function showTab(tab) {
            currentTab = tab;

            // 탭 활성화 상태 변경
            document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
            event.target.classList.add('active');

            // 콘텐츠 표시/숨김
            document.getElementById('booth-content').style.display = tab === 'booth' ? 'grid' : 'none';
            document.getElementById('cabinet-content').style.display = tab === 'cabinet' ? 'grid' : 'none';
        }

        async function loadReservations(memberId) {
            try {
                // 부스 예약
                const boothResponse = await fetch('${pageContext.request.contextPath}/booth/member/' + memberId);
                const booths = await boothResponse.json();

                if (booths && booths.length > 0) {
                    displayBooths(booths);
                }

                // 사물함 예약
                const cabinResponse = await fetch('${pageContext.request.contextPath}/cabin/member/' + memberId);
                const cabins = await cabinResponse.json();

                if (cabins && cabins.length > 0) {
                    displayCabins(cabins);
                }
            } catch (error) {
                console.error('Error loading reservations:', error);
            }
        }

        function displayBooths(booths) {
            const container = document.getElementById('booth-content');
            container.innerHTML = '';

            booths.forEach(booth => {
                const isActive = booth.booth_status === '사용중';
                container.innerHTML += `
                    <div class="reservation-item">
                        <div class="reservation-info">
                            <span class="reservation-type">🚿 샤워부스</span>
                            <div class="reservation-number">예약번호: #${booth.booth_id}</div>
                            <div class="reservation-date">부스 번호: ${booth.booth_name || booth.booth_id}</div>
                        </div>
                        <span class="reservation-status ${isActive ? 'status-active' : 'status-expired'}">
                            ${isActive ? '이용중' : '이용완료'}
                        </span>
                    </div>
                `;
            });
        }

        function displayCabins(cabins) {
            const container = document.getElementById('cabinet-content');
            container.innerHTML = '';

            cabins.forEach(cabin => {
                const isActive = cabin.cabinet_status === '사용중';
                container.innerHTML += `
                    <div class="reservation-item">
                        <div class="reservation-info">
                            <span class="reservation-type">🔒 사물함</span>
                            <div class="reservation-number">예약번호: #${cabin.cabinet_id}</div>
                            <div class="reservation-date">사물함 번호: ${cabin.cabinet_name || cabin.cabinet_id}</div>
                        </div>
                        <span class="reservation-status ${isActive ? 'status-active' : 'status-expired'}">
                            ${isActive ? '이용중' : '이용완료'}
                        </span>
                    </div>
                `;
            });
        }
    </script>
</body>
</html>

    
