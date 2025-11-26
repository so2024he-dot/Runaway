<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>결제 완료 - Runaway</title>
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
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 2rem;
    }

    .complete-container {
        background: white;
        border-radius: 20px;
        padding: 3rem;
        max-width: 600px;
        width: 100%;
        text-align: center;
        box-shadow: 0 10px 40px rgba(0,0,0,0.2);
    }

    .success-icon {
        width: 100px;
        height: 100px;
        background: linear-gradient(135deg, #4caf50, #45a049);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 3rem;
        margin: 0 auto 2rem;
        color: white;
        animation: scaleIn 0.5s ease-out;
    }

    @keyframes scaleIn {
        from {
            transform: scale(0);
        }
        to {
            transform: scale(1);
        }
    }

    h1 {
        font-size: 2rem;
        margin-bottom: 1rem;
        color: #333;
    }

    .message {
        font-size: 1.1rem;
        color: #666;
        margin-bottom: 2rem;
    }

    .order-info {
        background: #f8f9fa;
        padding: 2rem;
        border-radius: 15px;
        margin-bottom: 2rem;
        text-align: left;
    }

    .info-item {
        display: flex;
        justify-content: space-between;
        padding: 1rem 0;
        border-bottom: 1px solid #e0e0e0;
    }

    .info-item:last-child {
        border-bottom: none;
    }

    .info-label {
        color: #666;
    }

    .info-value {
        font-weight: bold;
    }

    .amount {
        font-size: 2rem;
        color: #00a8ff;
        font-weight: bold;
    }

    .button-group {
        display: flex;
        gap: 1rem;
        margin-top: 2rem;
    }

    .btn {
        flex: 1;
        padding: 1rem;
        border: none;
        border-radius: 10px;
        font-size: 1rem;
        font-weight: bold;
        cursor: pointer;
        transition: all 0.3s;
        text-decoration: none;
        display: inline-block;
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
        color: #00a8ff;
        border: 2px solid #00a8ff;
    }

    .btn-outline:hover {
        background: #f0f8ff;
    }

    @media (max-width: 640px) {
        .complete-container {
            padding: 2rem;
        }

        .button-group {
            flex-direction: column;
        }
    }
</style>
</head>
<body>
    <div class="complete-container">
        <div class="success-icon">✓</div>
    <h1>결제가 완료되었습니다!</h1>
    <p class="message">주문해주셔서 감사합니다</p>

    <div class="order-info">
        <div class="info-item">
            <span class="info-label">주문자</span>
            <span class="info-value">${sessionScope.member.member_name}</span>
        </div>
        <div class="info-item">
            <span class="info-label">이메일</span>
            <span class="info-value">${sessionScope.member.member_email}</span>
        </div>
        <div class="info-item">
            <span class="info-label">결제 금액</span>
            <span class="amount"><%= request.getParameter("amount") != null ? Integer.parseInt(request.getParameter("amount")) : 0 %>원</span>
        </div>
        <div class="info-item">
            <span class="info-label">결제 방법</span>
            <span class="info-value">카드 결제</span>
        </div>
    </div>

    <p style="color: #666; font-size: 0.9rem; margin-bottom: 2rem;">
        주문 내역은 마이페이지에서 확인하실 수 있습니다
    </p>

    <div class="button-group">
        <a href="${pageContext.request.contextPath}/mypage/dashboard" class="btn btn-primary">
            마이페이지
        </a>
        <a href="${pageContext.request.contextPath}/" class="btn btn-outline">
            메인으로
        </a>
    </div>
</div>

<script>
    // 3초 후 자동으로 마이페이지로 이동 (선택사항)
    // setTimeout(() => {
    //     location.href = '${pageContext.request.contextPath}/mypage/dashboard';
    // }, 3000);
</script>
</body>
</html>