    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Runaway - 부산 해안가 러닝을 위한 완벽한 공간</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Noto Sans KR', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            line-height: 1.6;
            color: #333;
        }

        /* Header */
        header {
            background: rgba(255, 255, 255, 0.98);
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            backdrop-filter: blur(10px);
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
            background-clip: text;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .nav-links {
            display: flex;
            list-style: none;
            gap: 2rem;
            align-items: center;
        }

        .nav-links a {
            text-decoration: none;
            color: #333;
            font-weight: 500;
            transition: all 0.3s;
            padding: 0.5rem 1rem;
            border-radius: 8px;
        }

        .nav-links a:hover {
            background: #f0f0f0;
            color: #667eea;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .cart-icon {
            position: relative;
            font-size: 1.5rem;
            cursor: pointer;
            transition: transform 0.3s;
        }

        .cart-icon:hover {
            transform: scale(1.1);
        }

        .cart-badge {
            position: absolute;
            top: -8px;
            right: -8px;
            background: #ff6b6b;
            color: white;
            border-radius: 50%;
            width: 20px;
            height: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.7rem;
            font-weight: bold;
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
            font-size: 0.95rem;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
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

        /* Hero Section */
        .hero {
            margin-top: 80px;
            height: 600px;
           background-image:
		url('https://images.unsplash.com/photo-1505142468610-359e7d316be0?w=1920');
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 600"><path d="M0,300 Q300,200 600,300 T1200,300 L1200,600 L0,600 Z" fill="rgba(255,255,255,0.1)"/></svg>') no-repeat bottom;
            background-size: cover;
        }

        .hero-content {
            max-width: 800px;
            padding: 2rem;
            position: relative;
            z-index: 1;
        }

        .hero h1 {
            font-size: 3.5rem;
            margin-bottom: 1rem;
            animation: fadeInUp 1s ease;
        }

        .hero p {
            font-size: 1.3rem;
            margin-bottom: 2rem;
            opacity: 0.95;
            animation: fadeInUp 1s ease 0.2s both;
        }

        .hero-buttons {
            display: flex;
            gap: 1rem;
            justify-content: center;
            animation: fadeInUp 1s ease 0.4s both;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Features Section */
        .features {
            padding: 5rem 2rem;
            max-width: 1200px;
            margin: 0 auto;
        }

        .section-title {
            text-align: center;
            font-size: 2.5rem;
            margin-bottom: 3rem;
            color: #333;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }

        .feature-card {
            background: white;
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            transition: all 0.3s;
            text-align: center;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }

        .feature-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
        }

        .feature-card h3 {
            font-size: 1.5rem;
            margin-bottom: 1rem;
            color: #667eea;
        }

        .feature-card p {
            color: #666;
            line-height: 1.8;
        }

        /* Services Preview */
        .services-preview {
     	background-image:
		url('https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=1920');
            padding: 5rem 2rem;
        }

        .services-grid {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 2rem;
        }

        .service-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            transition: all 0.3s;
        }

        .service-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }

        .service-image {
            height: 200px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 4rem;
        }

        .service-content {
            padding: 2rem;
        }

        .service-content h3 {
            font-size: 1.5rem;
            margin-bottom: 1rem;
            color: #333;
        }

        .service-content p {
            color: #666;
            margin-bottom: 1.5rem;
            line-height: 1.8;
        }

        /* CTA Section */
        .cta-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 5rem 2rem;
            text-align: center;
            color: white;
        }

        .cta-section h2 {
            font-size: 2.5rem;
            margin-bottom: 1rem;
        }

        .cta-section p {
            font-size: 1.2rem;
            margin-bottom: 2rem;
            opacity: 0.95;
        }

        .cta-buttons {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn-white {
            background: white;
            color: #667eea;
        }

        .btn-white:hover {
            background: #f0f0f0;
        }

        /* Footer */
        footer {
            background: #2c3e50;
            color: white;
            padding: 3rem 2rem;
        }

        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
        }

        .footer-section h3 {
            margin-bottom: 1rem;
            color: #667eea;
        }

        .footer-section ul {
            list-style: none;
        }

        .footer-section ul li {
            margin-bottom: 0.5rem;
        }

        .footer-section a {
            color: #bbb;
            text-decoration: none;
            transition: color 0.3s;
        }

        .footer-section a:hover {
            color: white;
        }

        .footer-bottom {
            text-align: center;
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 1px solid #444;
            color: #999;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .hero h1 {
                font-size: 2rem;
            }

            .hero p {
                font-size: 1rem;
            }

            .hero-buttons {
                flex-direction: column;
            }

            .nav-links {
                display: none;
            }

            .features-grid,
            .services-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header>
        <nav>
            <a href="${pageContext.request.contextPath}/" class="logo">
                🏃 Runaway
            </a>
            <ul class="nav-links">
                <li><a href="${pageContext.request.contextPath}/">홈</a></li>
                <li><a href="${pageContext.request.contextPath}/services">서비스</a></li>
                <li><a href="${pageContext.request.contextPath}/souvenirs">기념품</a></li>
                <li><a href="${pageContext.request.contextPath}/events">이벤트</a></li>
                <li><a href="${pageContext.request.contextPath}/reservation">예약</a></li>
            </ul>
            <div class="user-info">
                <c:choose>
                    <c:when test="${not empty sessionScope.member}">
                        <a href="${pageContext.request.contextPath}/cart/list" class="cart-icon">
                            🛒
                            <span class="cart-badge" id="cartBadge" style="display: none;">0</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/mypage/dashboard" class="btn btn-primary">
                            ${sessionScope.member.member_name}님
                        </a>
                        <a href="${pageContext.request.contextPath}/member/logout" class="btn btn-outline">
                            로그아웃
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/member/login" class="btn btn-outline">
                            로그인
                        </a>
                        <a href="${pageContext.request.contextPath}/member/register" class="btn btn-primary">
                            회원가입
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </nav>
    </header>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <h1>🏃 Runaway</h1>
            <p>부산 해안가에서 즐기는 최고의 러닝 경험<br>완벽한 시설과 함께하는 당신의 러닝 라이프</p>
            <div class="hero-buttons">
                <a href="${pageContext.request.contextPath}/reservation" class="btn btn-primary" style="font-size: 1.1rem; padding: 1rem 2rem;">
                    지금 예약하기
                </a>
                <a href="${pageContext.request.contextPath}/services" class="btn btn-white" style="font-size: 1.1rem; padding: 1rem 2rem;">
                    서비스 둘러보기
                </a>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features">
        <h2 class="section-title">왜 Runaway인가?</h2>
        <div class="features-grid">
            <div class="feature-card">
                <div class="feature-icon">🌊</div>
                <h3>최고의 위치</h3>
                <p>부산 해안가 최고의 러닝 코스와 함께하는 특별한 경험을 제공합니다.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🏢</div>
                <h3>완벽한 시설</h3>
                <p>샤워실, 사물함, 휴게 공간 등 러너들을 위한 모든 편의시설이 갖춰져 있습니다.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🎯</div>
                <h3>편리한 예약</h3>
                <p>온라인으로 간편하게 예약하고 시간을 효율적으로 관리하세요.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🎁</div>
                <h3>특별한 기념품</h3>
                <p>러닝을 더 특별하게 만들어줄 다양한 기념품을 만나보세요.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">👥</div>
                <h3>커뮤니티</h3>
                <p>같은 열정을 가진 러너들과 함께 성장하는 커뮤니티에 참여하세요.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">⚡</div>
                <h3>24/7 이용</h3>
                <p>언제든지 원하는 시간에 방문하여 러닝을 즐길 수 있습니다.</p>
            </div>
        </div>
    </section>

    <!-- Services Preview -->
    <section class="services-preview">
        <div style="max-width: 1200px; margin: 0 auto;">
            <h2 class="section-title">제공 서비스</h2>
            <div class="services-grid">
                <div class="service-card">
                    <div class="service-image">🏃‍♂️</div>
                    <div class="service-content">
                        <h3>부스 예약</h3>
                        <p>러닝 전후 준비와 휴식을 위한 개인 부스 공간</p>
                        <a href="${pageContext.request.contextPath}/reservation" class="btn btn-primary">
                            예약하기
                        </a>
                    </div>
                </div>
                <div class="service-card">
                    <div class="service-image">🔐</div>
                    <div class="service-content">
                        <h3>사물함</h3>
                        <p>안전하게 소지품을 보관할 수 있는 개인 사물함</p>
                        <a href="${pageContext.request.contextPath}/reservation" class="btn btn-primary">
                            예약하기
                        </a>
                    </div>
                </div>
                <div class="service-card">
                    <div class="service-image">🎁</div>
                    <div class="service-content">
                        <h3>기념품 스토어</h3>
                        <p>러닝을 더 특별하게 만들어줄 다양한 상품</p>
                        <a href="${pageContext.request.contextPath}/souvenirs" class="btn btn-primary">
                            둘러보기
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="cta-section">
        <h2>지금 바로 시작하세요!</h2>
        <p>Runaway와 함께 더 나은 러닝 경험을 만들어보세요</p>
        <div class="cta-buttons">
            <c:choose>
                <c:when test="${empty sessionScope.member}">
                    <a href="${pageContext.request.contextPath}/member/register" class="btn btn-white">
                        무료 회원가입
                    </a>
                    <a href="${pageContext.request.contextPath}/reservation" class="btn btn-outline" style="border-color: white; color: white;">
                        서비스 둘러보기
                    </a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/reservation" class="btn btn-white">
                        예약하기
                    </a>
                    <a href="${pageContext.request.contextPath}/mypage/dashboard" class="btn btn-outline" style="border-color: white; color: white;">
                        마이페이지
                    </a>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="footer-content">
            <div class="footer-section">
                <h3>Runaway</h3>
                <p>부산 해안가 러닝을 위한<br>최고의 공간</p>
            </div>
            <div class="footer-section">
                <h3>서비스</h3>
                <ul>
                    <li><a href="${pageContext.request.contextPath}/services">서비스 소개</a></li>
                    <li><a href="${pageContext.request.contextPath}/reservation">예약하기</a></li>
                    <li><a href="${pageContext.request.contextPath}/souvenirs">기념품</a></li>
                    <li><a href="${pageContext.request.contextPath}/events">이벤트</a></li>
                </ul>
            </div>
            <div class="footer-section">
                <h3>고객지원</h3>
                <ul>
                    <li><a href="${pageContext.request.contextPath}/terms/service">이용약관</a></li>
                    <li><a href="${pageContext.request.contextPath}/terms/privacy">개인정보처리방침</a></li>
                    <li><a href="${pageContext.request.contextPath}/terms/refund">환불규정</a></li>
                </ul>
            </div>
            <div class="footer-section">
                <h3>문의하기</h3>
                <p>이메일: info@runaway.com<br>
                전화: 051-1234-5678<br>
                운영시간: 24시간</p>
            </div>
        </div>
        <div class="footer-bottom">
            <p>&copy; 2024 Runaway. All rights reserved.</p>
        </div>
    </footer>

    <script>
        // 장바구니 개수 로드
        document.addEventListener('DOMContentLoaded', function() {
            <c:if test="${not empty sessionScope.member}">
                loadCartCount();
            </c:if>
        });

        async function loadCartCount() {
            try {
                const response = await fetch('${pageContext.request.contextPath}/cart/count');
                const result = await response.json();
                
                if (result.success && result.cartCount > 0) {
                    const badge = document.getElementById('cartBadge');
                    badge.textContent = result.cartCount;
                    badge.style.display = 'flex';
                }
            } catch (error) {
                console.error('장바구니 개수 조회 실패:', error);
            }
        }
    </script>
</body>
</html>

    
