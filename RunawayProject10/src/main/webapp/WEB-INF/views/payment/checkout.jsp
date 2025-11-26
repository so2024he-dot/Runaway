<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>결제 - Runaway</title>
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
        background: #f8f9fa;
    }

    /* Header */
    header {
        background: #fff;
        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        padding: 1rem 0;
    }

    nav {
        max-width: 1200px;
        margin: 0 auto;
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 0 2rem;
    }

    .logo {
        font-size: 1.8rem;
        font-weight: bold;
        color: #00a8ff;
        text-decoration: none;
    }

    /* Container */
    .container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 3rem 2rem;
    }

    .page-title {
        font-size: 2.5rem;
        margin-bottom: 2rem;
        text-align: center;
    }

    /* Checkout Grid */
    .checkout-grid {
        display: grid;
        grid-template-columns: 1.5fr 1fr;
        gap: 2rem;
    }

    /* Card */
    .card {
        background: white;
        padding: 2rem;
        border-radius: 15px;
        box-shadow: 0 3px 15px rgba(0,0,0,0.1);
        margin-bottom: 2rem;
    }

    .card-title {
        font-size: 1.5rem;
        margin-bottom: 1.5rem;
        padding-bottom: 1rem;
        border-bottom: 2px solid #e0e0e0;
    }

    /* Form Group */
    .form-group {
        margin-bottom: 1.5rem;
    }

    .form-group label {
        display: block;
        margin-bottom: 0.5rem;
        font-weight: 500;
        color: #333;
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

    .form-group input[readonly] {
        background: #f8f9fa;
    }

    /* Order Items */
    .order-item {
        display: flex;
        gap: 1rem;
        padding: 1rem;
        border: 2px solid #e0e0e0;
        border-radius: 10px;
        margin-bottom: 1rem;
    }

    .order-item-image {
        width: 80px;
        height: 80px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border-radius: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 2rem;
        color: white;
    }

    .order-item-info {
        flex: 1;
    }

    .order-item-name {
        font-weight: bold;
        margin-bottom: 0.3rem;
    }

    .order-item-quantity {
        color: #666;
        font-size: 0.9rem;
    }

    .order-item-price {
        font-size: 1.2rem;
        color: #00a8ff;
        font-weight: bold;
        text-align: right;
    }

    /* Payment Methods */
    .payment-methods {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 1rem;
    }

    .payment-method {
        padding: 1.5rem;
        border: 2px solid #e0e0e0;
        border-radius: 10px;
        text-align: center;
        cursor: pointer;
        transition: all 0.3s;
    }

    .payment-method:hover {
        border-color: #00a8ff;
    }

    .payment-method.selected {
        border-color: #00a8ff;
        background: #f0f8ff;
    }

    .payment-method-icon {
        font-size: 2rem;
        margin-bottom: 0.5rem;
    }

    /* Summary */
    .summary-item {
        display: flex;
        justify-content: space-between;
        padding: 1rem 0;
        border-bottom: 1px solid #e0e0e0;
    }

    .summary-total {
        display: flex;
        justify-content: space-between;
        padding: 1.5rem 0;
        font-size: 1.5rem;
        font-weight: bold;
        color: #00a8ff;
    }

    /* Agreement */
    .agreement {
        background: #f8f9fa;
        padding: 1.5rem;
        border-radius: 10px;
        margin: 1.5rem 0;
    }

    .agreement label {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        cursor: pointer;
    }

    .agreement input[type="checkbox"] {
        width: 20px;
        height: 20px;
        cursor: pointer;
    }

    /* Buttons */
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
        width: 100%;
        padding: 1.5rem;
        font-size: 1.2rem;
    }

    .btn-primary:hover {
        background: #0097e6;
    }

    .btn-primary:disabled {
        background: #ccc;
        cursor: not-allowed;
    }

    .btn-outline {
        background: white;
        color: #00a8ff;
        border: 2px solid #00a8ff;
        width: 100%;
        padding: 1rem;
        margin-bottom: 1rem;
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
        .checkout-grid {
            grid-template-columns: 1fr;
        }

        .payment-methods {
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
            <div>
                <span>${sessionScope.member.member_name}님</span>
            </div>
        </nav>
    </header>
<!-- Main Content -->
<div class="container">
    <h1 class="page-title">💳 주문/결제</h1>

    <div class="checkout-grid">
        
        <!-- Left Column -->
        <div>
            <!-- Delivery Info -->
            <div class="card">
                <h3 class="card-title">배송 정보</h3>
                
                <div class="form-group">
                    <label>이름</label>
                    <input type="text" value="${sessionScope.member.member_name}" readonly>
                </div>

                <div class="form-group">
                    <label>연락처</label>
                    <input type="tel" value="${sessionScope.member.member_phone}" readonly>
                </div>

                <div class="form-group">
                    <label>이메일</label>
                    <input type="email" value="${sessionScope.member.member_email}" readonly>
                </div>

                <div class="form-group">
                    <label>배송 주소</label>
                    <input type="text" id="address" placeholder="배송 받으실 주소를 입력하세요" 
                           value="${sessionScope.member.member_addr}">
                </div>

                <div class="form-group">
                    <label>배송 요청사항</label>
                    <textarea id="deliveryMessage" rows="3" 
                              placeholder="배송 시 요청사항을 입력하세요"></textarea>
                </div>
            </div>

            <!-- Payment Method -->
            <div class="card">
                <h3 class="card-title">결제 수단</h3>
                
                <div class="payment-methods">
                    <div class="payment-method" onclick="selectPayment(this, 'card')">
                        <div class="payment-method-icon">💳</div>
                        <div>신용/체크카드</div>
                    </div>
                    <div class="payment-method" onclick="selectPayment(this, 'kakao')">
                        <div class="payment-method-icon">💛</div>
                        <div>카카오페이</div>
                    </div>
                    <div class="payment-method" onclick="selectPayment(this, 'naver')">
                        <div class="payment-method-icon">💚</div>
                        <div>네이버페이</div>
                    </div>
                    <div class="payment-method" onclick="selectPayment(this, 'toss')">
                        <div class="payment-method-icon">💙</div>
                        <div>토스</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right Column -->
        <div>
            <!-- Order Summary -->
            <div class="card">
                <h3 class="card-title">주문 상품</h3>
                <div id="orderItems">
                    <!-- JavaScript로 동적 생성 -->
                </div>
            </div>

            <!-- Price Summary -->
            <div class="card">
                <h3 class="card-title">결제 금액</h3>
                
                <div class="summary-item">
                    <span>상품 금액</span>
                    <span id="subtotal">0원</span>
                </div>
                <div class="summary-item">
                    <span>배송비</span>
                    <span>무료</span>
                </div>
                <div class="summary-item">
                    <span>할인</span>
                    <span id="discount">0원</span>
                </div>
                <div class="summary-total">
                    <span>총 결제 금액</span>
                    <span id="total">0원</span>
                </div>

                <div class="agreement">
                    <label>
                        <input type="checkbox" id="agreeAll" onchange="updatePayButton()">
                        <span>주문 내용을 확인했으며, 결제에 동의합니다</span>
                    </label>
                </div>

                <button class="btn btn-primary" id="payButton" onclick="processPayment()" disabled>
                    결제하기
                </button>
                <button class="btn btn-outline" onclick="history.back()">
                    이전으로
                </button>
            </div>
        </div>

    </div>
</div>

<!-- Footer -->
<footer>
    <p>&copy; 2025 Runaway. All rights reserved.</p>
</footer>

<script>
    let checkoutItems = [];
    let selectedPaymentMethod = '';

    // 페이지 로드 시
    document.addEventListener('DOMContentLoaded', function() {
        loadCheckoutItems();
    });

    // 결제 상품 로드
    function loadCheckoutItems() {
        // 세션 스토리지에서 상품 정보 가져오기
        const storedItems = sessionStorage.getItem('checkoutItems');
        
        if (storedItems) {
            checkoutItems = JSON.parse(storedItems);
        } else {
            // URL 파라미터에서 단일 상품 정보 가져오기
            const urlParams = new URLSearchParams(window.location.search);
            const goodsId = urlParams.get('goods_id');
            
            if (goodsId) {
                // 단일 상품 구매
                fetch('${pageContext.request.contextPath}/goods/' + goodsId)
                    .then(response => response.json())
                    .then(goods => {
                        checkoutItems = [{...goods, quantity: 1}];
                        renderCheckout();
                    })
                    .catch(error => {
                        console.error('Error:', error);
                        alert('상품 정보를 불러올 수 없습니다.');
                        history.back();
                    });
                return;
            }
        }

        renderCheckout();
    }

    // 결제 화면 렌더링
    function renderCheckout() {
        if (checkoutItems.length === 0) {
            alert('결제할 상품이 없습니다.');
            location.href = '${pageContext.request.contextPath}/souvenirs';
            return;
        }

        const container = document.getElementById('orderItems');
        
        container.innerHTML = checkoutItems.map(item => {
            const price = parseInt(item.my_info_02 || 0);
            return `
                <div class="order-item">
                    <div class="order-item-image">
                        ${item.goods_poster || '🎁'}
                    </div>
                    <div class="order-item-info">
                        <div class="order-item-name">${item.goods_name_kr}</div>
                        <div class="order-item-quantity">${item.quantity || 1}개</div>
                    </div>
                    <div class="order-item-price">
                        ${(price * (item.quantity || 1)).toLocaleString()}원
                    </div>
                </div>
            `;
        }).join('');

        updateSummary();
    }

    // 요약 정보 업데이트
    function updateSummary() {
        const subtotal = checkoutItems.reduce((sum, item) => {
            const price = parseInt(item.my_info_02 || 0);
            const quantity = item.quantity || 1;
            return sum + (price * quantity);
        }, 0);

        document.getElementById('subtotal').textContent = subtotal.toLocaleString() + '원';
        document.getElementById('discount').textContent = '0원';
        document.getElementById('total').textContent = subtotal.toLocaleString() + '원';
    }

    // 결제 수단 선택
    function selectPayment(element, method) {
        // 모든 결제 수단 선택 해제
        document.querySelectorAll('.payment-method').forEach(el => {
            el.classList.remove('selected');
        });

        // 선택한 결제 수단 활성화
        element.classList.add('selected');
        selectedPaymentMethod = method;
        
        updatePayButton();
    }

    // 결제 버튼 상태 업데이트
    function updatePayButton() {
        const agreeChecked = document.getElementById('agreeAll').checked;
        const paymentSelected = selectedPaymentMethod !== '';
        
        document.getElementById('payButton').disabled = !(agreeChecked && paymentSelected);
    }

    // 결제 처리
    async function processPayment() {
        const address = document.getElementById('address').value.trim();
        const deliveryMessage = document.getElementById('deliveryMessage').value.trim();

        if (!address) {
            alert('배송 주소를 입력해주세요.');
            return;
        }

        if (!selectedPaymentMethod) {
            alert('결제 수단을 선택해주세요.');
            return;
        }

        // 결제 확인
        const totalAmount = checkoutItems.reduce((sum, item) => {
            const price = parseInt(item.my_info_02 || 0);
            const quantity = item.quantity || 1;
            return sum + (price * quantity);
        }, 0);

        if (!confirm(`${totalAmount.toLocaleString()}원을 결제하시겠습니까?`)) {
            return;
        }

        try {
            // 결제 정보 생성
            const paymentData = {
                member_id: ${sessionScope.member.member_id},
                pay_price: totalAmount,
                pay_method: selectedPaymentMethod,
                items: checkoutItems.map(item => ({
                    goods_id: item.goods_id,
                    quantity: item.quantity || 1,
                    price: parseInt(item.my_info_02 || 0)
                })),
                delivery_address: address,
                delivery_message: deliveryMessage
            };

            // 결제 API 호출
            const response = await fetch('${pageContext.request.contextPath}/pay/process', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(paymentData)
            });

            if (response.ok) {
                // 세션 스토리지 클리어
                sessionStorage.removeItem('checkoutItems');
                
                // 결제 완료 페이지로 이동
                location.href = '${pageContext.request.contextPath}/payment/complete?amount=' + totalAmount;
            } else {
                throw new Error('결제 실패');
            }
        } catch (error) {
            console.error('Error:', error);
            alert('결제 중 오류가 발생했습니다. 다시 시도해주세요.');
        }
    }
</script>
</body>
</html>