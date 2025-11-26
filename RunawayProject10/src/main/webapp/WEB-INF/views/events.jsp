<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>이벤트 - Runaway</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
    body {
        font-family: 'Noto Sans KR', sans-serif;
        line-height: 1.6;
        color: #333;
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
        color: #00a8ff;
        text-decoration: none;
    }

    .nav-links {
        display: flex;
        list-style: none;
        gap: 2rem;
    }

    .nav-links a {
        text-decoration: none;
        color: #333;
        font-weight: 500;
        transition: color 0.3s;
    }

    .nav-links a:hover,
    .nav-links a.active {
        color: #00a8ff;
    }

    .btn {
        padding: 0.5rem 1.5rem;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-weight: 500;
        text-decoration: none;
        display: inline-block;
        transition: all 0.3s;
    }

    .btn-primary {
        background: #00a8ff;
        color: white;
    }

    .btn-primary:hover {
        background: #0097e6;
    }

    .btn-outline {
        background: white;
        color: white;
        border: 2px solid white;
    }

    .btn-outline:hover {
        background: rgba(255, 255, 255, 0.2);
    }

    /* Page Header */
    .page-header {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 4rem 2rem;
        text-align: center;
    }

    .page-header h1 {
        font-size: 3rem;
        margin-bottom: 1rem;
    }

    .page-header p {
        font-size: 1.3rem;
        opacity: 0.9;
    }

    /* Container */
    .container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 4rem 2rem;
    }

    /* Event Grid */
    .event-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
        gap: 2rem;
        margin-bottom: 3rem;
    }

    .event-card {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 2.5rem;
        border-radius: 20px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.2);
        transition: transform 0.3s;
    }

    .event-card:hover {
        transform: translateY(-10px);
    }

    .event-icon {
        font-size: 3rem;
        margin-bottom: 1rem;
    }

    .event-card h3 {
        font-size: 1.8rem;
        margin-bottom: 1rem;
    }

    .event-card p {
        margin-bottom: 1.5rem;
        line-height: 1.8;
    }

    .event-features {
        list-style: none;
        margin: 1.5rem 0;
    }

    .event-features li {
        padding: 0.5rem 0;
        padding-left: 1.5rem;
        position: relative;
    }

    .event-features li:before {
        content: "✓";
        position: absolute;
        left: 0;
        font-weight: bold;
    }

    .event-period {
        background: rgba(255, 255, 255, 0.2);
        padding: 1rem;
        border-radius: 10px;
        margin: 1rem 0;
        text-align: center;
    }

    /* Partner Section */
    .partner-section {
        background: #f8f9fa;
        padding: 3rem;
        border-radius: 20px;
        margin-bottom: 3rem;
    }

    .partner-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        gap: 2rem;
        margin-top: 2rem;
    }

    .partner-card {
        background: white;
        padding: 2rem;
        border-radius: 15px;
        text-align: center;
        box-shadow: 0 3px 10px rgba(0,0,0,0.1);
    }

    .partner-logo {
        font-size: 2rem;
        font-weight: bold;
        color: #00a8ff;
        margin-bottom: 1rem;
    }

    .movie-info {
        margin: 1rem 0;
    }

    .movie-title {
        font-weight: bold;
        margin-bottom: 0.5rem;
    }

    /* Challenge Section */
    .challenge-section {
        background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        color: white;
        padding: 3rem;
        border-radius: 20px;
        margin-bottom: 3rem;
    }

    .challenge-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 2rem;
        margin-top: 2rem;
    }

    .challenge-card {
        background: rgba(255, 255, 255, 0.2);
        padding: 2rem;
        border-radius: 15px;
        text-align: center;
    }

    .challenge-card h4 {
        font-size: 1.5rem;
        margin-bottom: 1rem;
    }

    .distance {
        font-size: 3rem;
        font-weight: bold;
        margin: 1rem 0;
    }

    /* Application Form */
    .application-section {
        background: white;
        padding: 3rem;
        border-radius: 20px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.1);
    }

    .form-group {
        margin-bottom: 1.5rem;
    }

    .form-group label {
        display: block;
        margin-bottom: 0.5rem;
        font-weight: 500;
    }

    .form-group input,
    .form-group select,
    .form-group textarea {
        width: 100%;
        padding: 1rem;
        border: 2px solid #e0e0e0;
        border-radius: 10px;
        font-size: 1rem;
    }

    .form-group input:focus,
    .form-group select:focus,
    .form-group textarea:focus {
        outline: none;
        border-color: #00a8ff;
    }

    /* Footer */
    footer {
        background: #333;
        color: white;
        padding: 2rem;
        text-align: center;
        margin-top: 4rem;
    }

    @media (max-width: 768px) {
        .page-header h1 {
            font-size: 2rem;
        }

        .event-grid,
        .partner-grid,
        .challenge-grid {
            grid-template-columns: 1fr;
        }
    }
</style>
</head>
<body>
    <!-- Header -->
    <header>
        <nav>
            <a href="${pageContext.request.contextPath}/" class="logo">🏃 Runaway</a>
            <ul class="nav-links">
                <li><a href="${pageContext.request.contextPath}/">홈</a></li>
                <li><a href="${pageContext.request.contextPath}/services">서비스</a></li>
                <li><a href="${pageContext.request.contextPath}/souvenirs">기념품</a></li>재시도소계속 <li><a href="${pageContext.request.contextPath}/events" class="active">이벤트</a></li>
                <li><a href="${pageContext.request.contextPath}/reservation">예약</a></li>
            </ul>
            <div>
                <c:choose>
                    <c:when test="${not empty sessionScope.member}">
                        <a href="${pageContext.request.contextPath}/mypage/dashboard" class="btn btn-primary">
                            ${sessionScope.member.member_name}님
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/member/login" class="btn btn-primary">로그인</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </nav>
    </header>
<!-- Page Header -->
<div class="page-header">
    <h1>🎉 Special Events</h1>
    <p>런어웨이와 함께하는 특별한 이벤트</p>
</div>

<!-- Main Content -->
<div class="container">
    
    <!-- Main Events -->
    <div class="event-grid">
        <div class="event-card">
            <div class="event-icon">🎬</div>
            <h3>영화관 협업 이벤트</h3>
            <p>CGV, 롯데시네마, 메가박스와 함께하는 특별한 혜택!</p>
            
            <div class="event-period">
                <strong>📅 이벤트 기간</strong><br>
                2025.01.01 ~ 2025.12.31
            </div>

            <ul class="event-features">
                <li>달리기 완주자에게 영화 관람 할인 쿠폰 제공</li>
                <li>월별 특별 시사회 초대권 추첨</li>
                <li>영화관 음료&팝콘 세트 증정</li>
                <li>누적 10회 이용 시 영화 무료 관람권</li>
            </ul>

            <button class="btn btn-outline" onclick="showMovieEventModal()">
                자세히 보기
            </button>
        </div>

        <div class="event-card">
            <div class="event-icon">🏃‍♂️</div>
            <h3>해변 런닝 챌린지</h3>
            <p>매주 주말 진행되는 해변 러닝 챌린지에 참여하세요!</p>
            
            <div class="event-period">
                <strong>📅 매주 토/일요일</strong><br>
                오전 7시 ~ 오전 9시
            </div>

            <ul class="event-features">
                <li>5km, 10km, 15km 코스 선택 가능</li>
                <li>완주증 발급 및 기념 메달 증정</li>
                <li>상위 10% 참가자 특별 상품 제공</li>
                <li>매월 MVP 선정 및 시상</li>
            </ul>

            <button class="btn btn-outline" onclick="scrollToApplication()">
                챌린지 신청
            </button>
        </div>

        <div class="event-card">
            <div class="event-icon">🎁</div>
            <h3>신규 회원 웰컴 패키지</h3>
            <p>처음 방문하시는 분들을 위한 특별한 혜택!</p>
            
            <div class="event-period">
                <strong>📅 상시 진행</strong><br>
                신규 가입 후 7일간
            </div>

            <ul class="event-features">
                <li>첫 예약 50% 할인</li>
                <li>무료 사물함 이용권 1회 제공</li>
                <li>기념품샵 10% 할인 쿠폰</li>
                <li>친구 추천 시 양쪽 모두 할인</li>
            </ul>

            <button class="btn btn-outline" onclick="location.href='${pageContext.request.contextPath}/member/register'">
                회원가입 하기
            </button>
        </div>
    </div>

    <!-- Partner Section -->
    <div class="partner-section">
        <h2 style="text-align: center; margin-bottom: 1rem;">🎬 파트너 영화관</h2>
        <p style="text-align: center; color: #666; margin-bottom: 2rem;">
            주요 영화관과의 협력으로 더 큰 혜택을 제공합니다
        </p>

        <div class="partner-grid">
            <div class="partner-card">
                <div class="partner-logo">CGV</div>
                <div class="movie-info">
                    <p class="movie-title">📽️ 박스오피스 Top 3</p>
                    <p>1위: Dune Part Two</p>
                    <p>2위: Inside Out 2</p>
                    <p>3위: Bad Boys: Ride or Die</p>
                </div>
                <hr style="margin: 1rem 0; border: none; border-top: 1px solid #e0e0e0;">
                <p><strong>혜택:</strong> 20% 할인 + 콤보 증정</p>
            </div>

            <div class="partner-card">
                <div class="partner-logo">Lotte Cinema</div>
                <div class="movie-info">
                    <p class="movie-title">📽️ 박스오피스 Top 3</p>
                    <p>1위: Furiosa</p>
                    <p>2위: The Boys in the Boat</p>
                    <p>3위: Robot Dreams</p>
                </div>
                <hr style="margin: 1rem 0; border: none; border-top: 1px solid #e0e0e0;">
                <p><strong>혜택:</strong> 프리미엄 좌석 무료 업그레이드</p>
            </div>

            <div class="partner-card">
                <div class="partner-logo">Megabox</div>
                <div class="movie-info">
                    <p class="movie-title">📽️ 박스오피스 Top 3</p>
                    <p>1위: The Fall Guy</p>
                    <p>2위: IF</p>
                    <p>3위: Kung Fu Panda 4</p>
                </div>
                <hr style="margin: 1rem 0; border: none; border-top: 1px solid #e0e0e0;">
                <p><strong>혜택:</strong> 특별 회원가 + 포인트 2배 적립</p>
            </div>
        </div>
    </div>

    <!-- Challenge Section -->
    <div class="challenge-section">
        <h2 style="text-align: center; margin-bottom: 1rem;">🏆 러닝 챌린지 코스</h2>
        <p style="text-align: center; margin-bottom: 2rem; opacity: 0.9;">
            자신에게 맞는 코스를 선택하여 도전하세요!
        </p>

        <div class="challenge-grid">
            <div class="challenge-card">
                <h4>초급 코스</h4>
                <div class="distance">5km</div>
                <p>해운대 해변 왕복</p>
                <p>예상 시간: 30-40분</p>
                <hr style="margin: 1rem 0; border: none; border-top: 1px solid rgba(255,255,255,0.3);">
                <p><strong>완주 보상</strong></p>
                <p>메달 + 음료 쿠폰</p>
            </div>

            <div class="challenge-card">
                <h4>중급 코스</h4>
                <div class="distance">10km</div>
                <p>해운대 - 광안리 코스</p>
                <p>예상 시간: 60-80분</p>
                <hr style="margin: 1rem 0; border: none; border-top: 1px solid rgba(255,255,255,0.3);">
                <p><strong>완주 보상</strong></p>
                <p>메달 + 기념품 할인권</p>
            </div>

            <div class="challenge-card">
                <h4>고급 코스</h4>
                <div class="distance">15km</div>
                <p>부산 해안선 일주</p>
                <p>예상 시간: 90-120분</p>
                <hr style="margin: 1rem 0; border: none; border-top: 1px solid rgba(255,255,255,0.3);">
                <p><strong>완주 보상</strong></p>
                <p>메달 + 영화 관람권</p>
            </div>
        </div>
    </div>

    <!-- Application Form -->
    <div class="application-section" id="applicationForm">
        <h2 style="text-align: center; margin-bottom: 2rem;">챌린지 신청하기</h2>
        
        <c:choose>
            <c:when test="${not empty sessionScope.member}">
                <form onsubmit="submitChallenge(event)">
                    <div class="form-group">
                        <label>이름</label>
                        <input type="text" value="${sessionScope.member.member_name}" readonly>
                    </div>

                    <div class="form-group">
                        <label>이메일</label>
                        <input type="email" value="${sessionScope.member.member_email}" readonly>
                    </div>

                    <div class="form-group">
                        <label>전화번호</label>
                        <input type="tel" value="${sessionScope.member.member_phone}" readonly>
                    </div>

                    <div class="form-group">
                        <label>챌린지 선택 *</label>
                        <select id="challengeType" required>
                            <option value="">선택하세요</option>
                            <option value="5km">초급 코스 (5km)</option>
                            <option value="10km">중급 코스 (10km)</option>
                            <option value="15km">고급 코스 (15km)</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>참가 날짜 *</label>
                        <input type="date" id="challengeDate" required min="${now}">
                    </div>

                    <div class="form-group">
                        <label>티셔츠 사이즈</label>
                        <select id="tshirtSize">
                            <option value="">선택하세요</option>
                            <option value="S">S</option>
                            <option value="M">M</option>
                            <option value="L">L</option>
                            <option value="XL">XL</option>
                            <option value="2XL">2XL</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>요청사항</label>
                        <textarea id="requirements" rows="4" placeholder="특별한 요청사항이 있으시면 작성해주세요"></textarea>
                    </div>

                    <button type="submit" class="btn btn-primary" style="width: 100%; padding: 1rem; font-size: 1.1rem;">
                        신청하기
                    </button>
                </form>
            </c:when>
            <c:otherwise>
                <div style="text-align: center; padding: 3rem;">
                    <p style="font-size: 1.2rem; margin-bottom: 2rem; color: #666;">
                        챌린지 신청을 위해서는 로그인이 필요합니다.
                    </p>
                    <a href="${pageContext.request.contextPath}/member/login?redirect=/events" class="btn btn-primary">
                        로그인하기
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

</div>

<!-- Footer -->
<footer>
    <p>&copy; 2025 Runaway. All rights reserved.</p>
</footer>

<script>
    // 현재 날짜 설정 (최소 날짜)
    document.addEventListener('DOMContentLoaded', function() {
        const dateInput = document.getElementById('challengeDate');
        if (dateInput) {
            const today = new Date();
            const tomorrow = new Date(today);
            tomorrow.setDate(tomorrow.getDate() + 1);
            dateInput.min = tomorrow.toISOString().split('T')[0];
        }
    });

    // 영화 이벤트 모달
    function showMovieEventModal() {
        alert('영화관 협업 이벤트 상세 내용:\n\n' +
              '1. 런닝 완주 후 앱에서 인증\n' +
              '2. 영화관 할인 쿠폰 자동 발급\n' +
              '3. 제휴 영화관에서 사용 가능\n' +
              '4. 유효기간: 발급일로부터 30일\n\n' +
              '자세한 내용은 마이페이지에서 확인하세요!');
    }

    // 신청 폼으로 스크롤
    function scrollToApplication() {
        document.getElementById('applicationForm').scrollIntoView({ 
            behavior: 'smooth' 
        });
    }

    // 챌린지 신청
    async function submitChallenge(event) {
        event.preventDefault();

        const challengeData = {
            member_id: ${not empty sessionScope.member ? sessionScope.member.member_id : 0},
            challenge_type: document.getElementById('challengeType').value,
            challenge_date: document.getElementById('challengeDate').value,
            tshirt_size: document.getElementById('tshirtSize').value,
            requirements: document.getElementById('requirements').value
        };

        try {
            const response = await fetch('${pageContext.request.contextPath}/events/apply', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(challengeData)
            });

            if (response.ok) {
                alert('챌린지 신청이 완료되었습니다!\n마이페이지에서 신청 내역을 확인하실 수 있습니다.');
                location.href = '${pageContext.request.contextPath}/mypage/dashboard';
            } else {
                alert('신청 중 오류가 발생했습니다. 다시 시도해주세요.');
            }
        } catch (error) {
            console.error('Error:', error);
            alert('신청 중 오류가 발생했습니다.');
        }
    }
</script>
</body>
</html>