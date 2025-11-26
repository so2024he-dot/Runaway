<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>서비스 소개 - Runaway</title>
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

    /* Service Detail Cards */
    .service-detail {
        background: white;
        border-radius: 20px;
        padding: 3rem;
        margin-bottom: 3rem;
        box-shadow: 0 5px 20px rgba(0,0,0,0.1);
    }

    .service-detail.featured {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
    }

    .service-icon {
        font-size: 4rem;
        margin-bottom: 1rem;
    }

    .service-detail h2 {
        font-size: 2rem;
        margin-bottom: 1rem;
    }

    .service-detail p {
        font-size: 1.1rem;
        line-height: 1.8;
        margin-bottom: 2rem;
    }

    .feature-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 2rem;
        margin: 2rem 0;
    }

    .feature-item {
        background: #f8f9fa;
        padding: 1.5rem;
        border-radius: 15px;
        text-align: center;
    }

    .service-detail.featured .feature-item {
        background: rgba(255, 255, 255, 0.2);
    }

    .feature-item .icon {
        font-size: 2.5rem;
        margin-bottom: 0.5rem;
    }

    .feature-item h4 {
        font-size: 1.2rem;
        margin-bottom: 0.5rem;
    }

    .price-box {
        background: #00a8ff;
        color: white;
        padding: 2rem;
        border-radius: 15px;
        text-align: center;
        margin-top: 2rem;
    }

    .price-box h3 {
        font-size: 2.5rem;
        margin-bottom: 0.5rem;
    }

    .price-box p {
        margin-bottom: 1rem;
    }

    .service-detail.featured .price-box {
        background: white;
        color: #667eea;
    }

    /* Comparison Table */
    .comparison-table {
        margin: 3rem 0;
        overflow-x: auto;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background: white;
        border-radius: 15px;
        overflow: hidden;
        box-shadow: 0 5px 20px rgba(0,0,0,0.1);
    }

    th {
        background: #00a8ff;
        color: white;
        padding: 1.5rem;
        text-align: center;
        font-size: 1.1rem;
    }

    td {
        padding: 1.5rem;
        text-align: center;
        border-bottom: 1px solid #e0e0e0;
    }

    td:first-child {
        font-weight: bold;
        background: #f8f9fa;
    }

    .check {
        color: #4caf50;
        font-size: 1.5rem;
    }

    .cross {
        color: #f44336;
        font-size: 1.5rem;
    }

    /* FAQ Section */
    .faq-section {
        background: #f8f9fa;
        padding: 3rem;
        border-radius: 20px;
        margin-top: 3rem;
    }

    .faq-item {
        background: white;
        padding: 1.5rem;
        border-radius: 10px;
        margin-bottom: 1rem;
        cursor: pointer;
        transition: all 0.3s;
    }

    .faq-item:hover {
        box-shadow: 0 3px 10px rgba(0,0,0,0.1);
    }

    .faq-question {
        font-weight: bold;
        font-size: 1.1rem;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .faq-answer {
        margin-top: 1rem;
        display: none;
        color: #666;
    }

    .faq-item.active .faq-answer {
        display: block;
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

        .service-detail {
            padding: 2rem;
        }

        .feature-grid {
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
                <li><a href="${pageContext.request.contextPath}/services" class="active">서비스</a></li>
                <li><a href="${pageContext.request.contextPath}/souvenirs">기념품</a></li>
                <li><a href="${pageContext.request.contextPath}/events">이벤트</a></li>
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
    <h1>Our Services</h1>
    <p>런너를 위한 완벽한 편의 시설</p>
</div>

<!-- Main Content -->
<div class="container">
    
    <!-- 사물함 서비스 -->
    <div class="service-detail">
        <div class="service-icon">🔒</div>
        <h2>안전한 사물함</h2>
        <p>소중한 물품을 안전하게 보관할 수 있는 최신 디지털 사물함 시스템</p>
        
        <div class="feature-grid">
            <div class="feature-item">
                <div class="icon">🔐</div>
                <h4>디지털 잠금장치</h4>
                <p>최신 디지털 잠금 시스템으로 안전하게 보관</p>
            </div>
            <div class="feature-item">
                <div class="icon">📱</div>
                <h4>모바일 예약</h4>
                <p>스마트폰으로 간편하게 예약</p>
            </div>
            <div class="feature-item">
                <div class="icon">⏰</div>
                <h4>24시간 이용</h4>
                <p>언제든지 자유롭게 이용</p>
            </div>
            <div class="feature-item">
                <div class="icon">💳</div>
                <h4>간편결제</h4>
                <p>다양한 결제 수단 지원</p>
            </div>
        </div>

        <div class="price-box">
            <h3>5,000원</h3>
            <p>1회 이용권 (4시간)</p>
            <a href="${pageContext.request.contextPath}/reservation?service=cabin" class="btn btn-primary">
                예약하기
            </a>
        </div>
    </div>

    <!-- 샤워부스 서비스 -->
    <div class="service-detail">
        <div class="service-icon">🚿</div>
        <h2>깨끗한 샤워부스</h2>
        <p>런닝 후 상쾌하게 씻을 수 있는 프라이빗 샤워 시설</p>
        
        <div class="feature-grid">
            <div class="feature-item">
                <div class="icon">🧴</div>
                <h4>무료 어메니티</h4>
                <p>샴푸, 바디워시, 수건 제공</p>
            </div>
            <div class="feature-item">
                <div class="icon">♨️</div>
                <h4>온수 보장</h4>
                <p>24시간 따뜻한 온수 제공</p>
            </div>
            <div class="feature-item">
                <div class="icon">🧼</div>
                <h4>매일 청소</h4>
                <p>프리미엄 청결 관리</p>
            </div>
            <div class="feature-item">
                <div class="icon">🌬️</div>
                <h4>쾌적한 환경</h4>
                <p>환기 시스템 완비</p>
            </div>
        </div>

        <div class="price-box">
            <h3>7,000원</h3>
            <p>1회 이용권 (30분)</p>
            <a href="${pageContext.request.contextPath}/reservation?service=booth" class="btn btn-primary">
                예약하기
            </a>
        </div>
    </div>

    <!-- 통합 패키지 -->
    <div class="service-detail featured">
        <div class="service-icon">🎁</div>
        <h2>사물함 + 샤워부스 패키지</h2>
        <p>가장 인기있는 선택! 사물함과 샤워부스를 함께 이용하세요</p>
        
        <div class="feature-grid">
            <div class="feature-item">
                <div class="icon">💰</div>
                <h4>2,000원 할인</h4>
                <p>개별 구매보다 저렴</p>
            </div>
            <div class="feature-item">
                <div class="icon">⭐</div>
                <h4>베스트 초이스</h4>
                <p>가장 많이 선택하는 옵션</p>
            </div>
            <div class="feature-item">
                <div class="icon">🎯</div>
                <h4>올인원 솔루션</h4>
                <p>보관부터 샤워까지 한번에</p>
            </div>
            <div class="feature-item">
                <div class="icon">🚀</div>
                <h4>빠른 이용</h4>
                <p>별도 예약 불필요</p>
            </div>
        </div>

        <div class="price-box">
            <h3>10,000원</h3>
            <p>통합 이용권 (4시간)</p>
            <a href="${pageContext.request.contextPath}/reservation?service=both" class="btn btn-primary">
                예약하기
            </a>
        </div>
    </div>

    <!-- 비교표 -->
    <div class="comparison-table">
        <h2 style="text-align: center; margin-bottom: 2rem;">서비스 비교</h2>
        <table>
            <thead>
                <tr>
                    <th>구분</th>
                    <th>사물함</th>
                    <th>샤워부스</th>
                    <th>통합 패키지</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>가격</td>
                    <td>5,000원</td>
                    <td>7,000원</td>
                    <td><strong>10,000원</strong></td>
                </tr>
                <tr>
                    <td>사물함 이용</td>
                    <td><span class="check">✓</span></td>
                    <td><span class="cross">✗</span></td>
                    <td><span class="check">✓</span></td>
                </tr>
                <tr>
                    <td>샤워부스 이용</td>
                    <td><span class="cross">✗</span></td>
                    <td><span class="check">✓</span></td>
                    <td><span class="check">✓</span></td>
                </tr>
                <tr>
                    <td>어메니티 제공</td>
                    <td><span class="cross">✗</span></td>
                    <td><span class="check">✓</span></td>
                    <td><span class="check">✓</span></td>
                </tr>
                <tr>
                    <td>이용 시간</td>
                    <td>4시간</td>
                    <td>30분</td>
                    <td>4시간</td>
                </tr>
                <tr>
                    <td>할인 혜택</td>
                    <td>-</td>
                    <td>-</td>
                    <td><strong>2,000원 할인</strong></td>
                </tr>
            </tbody>
        </table>
    </div>

    <!-- FAQ -->
    <div class="faq-section">
        <h2 style="text-align: center; margin-bottom: 2rem;">자주 묻는 질문</h2>
        
        <div class="faq-item" onclick="toggleFaq(this)">
            <div class="faq-question">
                <span>예약은 어떻게 하나요?</span>
                <span>▼</span>
            </div>
            <div class="faq-answer">
                웹사이트의 '예약' 메뉴에서 원하는 서비스와 시간을 선택하여 예약할 수 있습니다. 
                회원가입 후 로그인하면 더 편리하게 이용하실 수 있습니다.
            </div>
        </div>

        <div class="faq-item" onclick="toggleFaq(this)">
            <div class="faq-question">
                <span>예약 취소는 가능한가요?</span>
                <span>▼</span>
            </div>
            <div class="faq-answer">
                이용 시간 1시간 전까지 마이페이지에서 무료로 취소 가능합니다. 
                1시간 이내 취소 시에는 50%의 취소 수수료가 발생합니다.
            </div>
        </div>

        <div class="faq-item" onclick="toggleFaq(this)">
            <div class="faq-question">
                <span>결제 수단은 무엇이 있나요?</span>
                <span>▼</span>
            </div>
            <div class="faq-answer">
                신용카드, 체크카드, 간편결제(카카오페이, 네이버페이) 등 다양한 결제 수단을 지원합니다.
            </div>
        </div>

        <div class="faq-item" onclick="toggleFaq(this)">
            <div class="faq-question">
                <span>이용 시간을 연장할 수 있나요?</span>
                <span>▼</span>
            </div>
            <div class="faq-answer">
                현장에서 추가 요금을 결제하시면 시간 연장이 가능합니다. 
                다만, 다음 예약자가 있는 경우 연장이 불가할 수 있습니다.
            </div>
        </div>

        <div class="faq-item" onclick="toggleFaq(this)">
            <div class="faq-question">
                <span>수건과 샴푸는 제공되나요?</span>
                <span>▼</span>
            </div>
            <div class="faq-answer">
                샤워부스와 통합 패키지 이용 시 수건, 샴푸, 바디워시가 무료로 제공됩니다.
            </div>
        </div>
    </div>

</div>

<!-- Footer -->
<footer>
    <p>&copy; 2025 Runaway. All rights reserved.</p>
</footer>

<script>
    function toggleFaq(element) {
        element.classList.toggle('active');
    }
</script>
</body>
</html>