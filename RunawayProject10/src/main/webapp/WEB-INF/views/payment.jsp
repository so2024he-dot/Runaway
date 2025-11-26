    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>결제하기 - Runaway</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Noto Sans KR', sans-serif; background: #f8f9fa; }
        
        header { background: #fff; box-shadow: 0 2px 5px rgba(0,0,0,0.1); position: sticky; top: 0; z-index: 1000; }
        nav { max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center; padding: 1rem 2rem; }
        .logo { font-size: 1.8rem; font-weight: bold; color: #00a8ff; text-decoration: none; }
        
        .page-header { text-align: center; padding: 3rem 2rem; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .page-header h1 { font-size: 2.5rem; margin-bottom: 1rem; }
        
        .container { max-width: 1200px; margin: 0 auto; padding: 2rem; display: grid; grid-template-columns: 1fr 400px; gap: 2rem; }
        
        .payment-form { background: white; padding: 2rem; border-radius: 15px; box-shadow: 0 3px 15px rgba(0,0,0,0.1); }
        .form-section { margin-bottom: 2rem; }
        .form-section h3 { font-size: 1.3rem; color: #333; margin-bottom: 1.5rem; padding-bottom: 0.5rem; border-bottom: 2px solid #00a8ff; }
        
        .form-group { margin-bottom: 1.5rem; }
        .form-group label { display: block; margin-bottom: 0.5rem; font-weight: 600; color: #333; }
        .form-group input, .form-group select { width: 100%; padding: 1rem; border: 2px solid #e0e0e0; border-radius: 10px; font-size: 1rem; }
        .form-group input:focus, .form-group select:focus { outline: none; border-color: #00a8ff; }
        
        .payment-method { display: grid; grid-template-columns: repeat(3, 1fr); gap: 1rem; }
        .method-btn { padding: 1.5rem; border: 2px solid #e0e0e0; border-radius: 10px; text-align: center; cursor: pointer; transition: all 0.3s; }
        .method-btn:hover { border-color: #00a8ff; }
        .method-btn.active { border-color: #00a8ff; background: #e3f2fd; }
        .method-icon { font-size: 2.5rem; margin-bottom: 0.5rem; }
        .method-name { font-weight: 600; color: #333; }
        
        .order-summary { background: white; padding: 2rem; border-radius: 15px; box-shadow: 0 3px 15px rgba(0,0,0,0.1); position: sticky; top: 100px; height: fit-content; }
        .summary-title { font-size: 1.5rem; font-weight: bold; margin-bottom: 1.5rem; color: #333; }
        
        .product-item { display: flex; gap: 1rem; padding: 1rem 0; border-bottom: 1px solid #e0e0e0; }
        .product-image { width: 80px; height: 80px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 10px; display: flex; align-items: center; justify-content: center; font-size: 2.5rem; }
        .product-details { flex: 1; }
        .product-name { font-weight: 600; margin-bottom: 0.3rem; }
        .product-quantity { color: #666; font-size: 0.9rem; }
        .product-price { font-weight: bold; color: #00a8ff; }
        
        .summary-row { display: flex; justify-content: space-between; padding: 0.8rem 0; }
        .summary-label { color: #666; }
        .summary-value { font-weight: 600; color: #333; }
        .total-row { font-size: 1.3rem; padding-top: 1rem; border-top: 2px solid #e0e0e0; margin-top: 1rem; }
        .total-row .summary-value { color: #00a8ff; font-size: 1.5rem; }
        
        .btn-pay { width: 100%; padding: 1.5rem; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; border: none; border-radius: 10px; font-size: 1.2rem; font-weight: bold; cursor: pointer; transition: all 0.3s; margin-top: 1rem; }
        .btn-pay:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4); }
        .btn-pay:disabled { opacity: 0.5; cursor: not-allowed; }
        
        .modal { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 10000; }
        .modal.show { display: flex; align-items: center; justify-content: center; }
        .modal-content { background: white; padding: 3rem; border-radius: 15px; max-width: 500px; text-align: center; animation: slideUp 0.3s; }
        @keyframes slideUp { from { transform: translateY(50px); opacity: 0; } to { transform: translateY(0); opacity: 1; } }
        .modal-icon { font-size: 5rem; margin-bottom: 1rem; }
        .modal-title { font-size: 1.8rem; font-weight: bold; margin-bottom: 1rem; }
        .modal-message { color: #666; margin-bottom: 2rem; line-height: 1.6; }
        .modal-btn { padding: 1rem 2rem; background: #00a8ff; color: white; border: none; border-radius: 10px; font-weight: bold; cursor: pointer; }
        
        @media (max-width: 768px) {
            .container { grid-template-columns: 1fr; }
            .order-summary { position: static; }
            .payment-method { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <header>
        <nav>
            <a href="${pageContext.request.contextPath}/" class="logo">🏃 Runaway</a>
        </nav>
    </header>

    <div class="page-header">
        <h1>💳 결제하기</h1>
        <p>안전하고 간편한 결제 시스템</p>
    </div>

    <div class="container">
        <!-- 결제 정보 입력 -->
        <div class="payment-form">
            <form id="paymentForm">
                <!-- 주문자 정보 -->
                <div class="form-section">
                    <h3>👤 주문자 정보</h3>
                    <div class="form-group">
                        <label>이름 *</label>
                        <input type="text" id="buyerName" name="buyerName" value="${sessionScope.member.member_name}" required>
                    </div>
                    <div class="form-group">
                        <label>전화번호 *</label>
                        <input type="tel" id="buyerTel" name="buyerTel" value="${sessionScope.member.member_phone}" placeholder="01012345678" required>
                    </div>
                    <div class="form-group">
                        <label>이메일 *</label>
                        <input type="email" id="buyerEmail" name="buyerEmail" value="${sessionScope.member.member_email}" placeholder="example@email.com" required>
                    </div>
                </div>

                <!-- 배송지 정보 -->
                <div class="form-section">
                    <h3>📦 배송지 정보</h3>
                    <div class="form-group">
                        <label>받는 사람 *</label>
                        <input type="text" id="receiverName" name="receiverName" required>
                    </div>
                    <div class="form-group">
                        <label>연락처 *</label>
                        <input type="tel" id="receiverTel" name="receiverTel" placeholder="01012345678" required>
                    </div>
                    <div class="form-group">
                        <label>우편번호 *</label>
                        <input type="text" id="postcode" name="postcode" placeholder="우편번호" readonly required>
                        <button type="button" onclick="openPostcode()" style="margin-top: 0.5rem; padding: 0.8rem; background: #00a8ff; color: white; border: none; border-radius: 8px; cursor: pointer;">주소 검색</button>
                    </div>
                    <div class="form-group">
                        <label>주소 *</label>
                        <input type="text" id="address" name="address" readonly required>
                    </div>
                    <div class="form-group">
                        <label>상세주소 *</label>
                        <input type="text" id="detailAddress" name="detailAddress" placeholder="상세주소를 입력하세요" required>
                    </div>
                    <div class="form-group">
                        <label>배송 요청사항</label>
                        <input type="text" id="deliveryMsg" name="deliveryMsg" placeholder="배송 시 요청사항을 입력하세요">
                    </div>
                </div>

                <!-- 결제 수단 -->
                <div class="form-section">
                    <h3>💰 결제 수단</h3>
                    <div class="payment-method">
                        <div class="method-btn" onclick="selectPaymentMethod('card')">
                            <div class="method-icon">💳</div>
                            <div class="method-name">카드결제</div>
                        </div>
                        <div class="method-btn" onclick="selectPaymentMethod('trans')">
                            <div class="method-icon">🏦</div>
                            <div class="method-name">실시간계좌이체</div>
                        </div>
                        <div class="method-btn" onclick="selectPaymentMethod('vbank')">
                            <div class="method-icon">🏪</div>
                            <div class="method-name">가상계좌</div>
                        </div>
                    </div>
                </div>
            </form>
        </div>

        <!-- 주문 요약 -->
        <div class="order-summary">
            <div class="summary-title">📋 주문 요약</div>
            <div id="orderItems"></div>
            
            <div class="summary-row">
                <span class="summary-label">상품 금액</span>
                <span class="summary-value" id="productTotal">0원</span>
            </div>
            <div class="summary-row">
                <span class="summary-label">배송비</span>
                <span class="summary-value" id="deliveryFee">3,000원</span>
            </div>
            <div class="summary-row total-row">
                <span class="summary-label">최종 결제 금액</span>
                <span class="summary-value" id="finalTotal">0원</span>
            </div>
            
            <button class="btn-pay" id="payBtn" onclick="requestPay()" disabled>결제하기</button>
        </div>
    </div>

    <!-- 결제 완료 모달 -->
    <div id="successModal" class="modal">
        <div class="modal-content">
            <div class="modal-icon">✅</div>
            <div class="modal-title">결제가 완료되었습니다!</div>
            <div class="modal-message" id="orderNumber"></div>
            <button class="modal-btn" onclick="goToOrderList()">주문 내역 확인</button>
        </div>
    </div>

    <!-- Daum 우편번호 API -->
    <script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
    
    <script>
        let orderData = {
            items: [],
            paymentMethod: 'card',
            totalAmount: 0
        };

        // 페이지 로드 시 주문 정보 가져오기
        document.addEventListener('DOMContentLoaded', function() {
            loadOrderData();
            
            // 주문자 정보를 배송지에 자동 입력
            document.getElementById('receiverName').value = document.getElementById('buyerName').value;
            document.getElementById('receiverTel').value = document.getElementById('buyerTel').value;
        });

        // 주문 데이터 로드
        function loadOrderData() {
            // URL 파라미터에서 상품 ID 가져오기
            const urlParams = new URLSearchParams(window.location.search);
            const goodsId = urlParams.get('goodsId');
            const quantity = parseInt(urlParams.get('quantity')) || 1;

            if (goodsId) {
                // 단일 상품 결제
                fetchProductData(goodsId, quantity);
            } else {
                // 장바구니에서 결제 (여러 상품)
                loadCartItems();
            }
        }

        // 상품 정보 가져오기
        async function fetchProductData(goodsId, quantity) {
            try {
                const response = await fetch('${pageContext.request.contextPath}/goods/' + goodsId);
                if (response.ok) {
                    const product = await response.json();
                    orderData.items = [{
                        goods_id: product.goods_id,
                        goods_name_kr: product.goods_name_kr,
                        goods_image: product.goods_image,
                        goods_price: product.goods_price,
                        quantity: quantity
                    }];
                    displayOrderItems();
                }
            } catch (error) {
                console.error('상품 정보 로드 실패:', error);
                // 더미 데이터 사용
                orderData.items = [{
                    goods_id: goodsId,
                    goods_name_kr: '런어웨이 메달',
                    goods_image: '🏅',
                    goods_price: 10000,
                    quantity: quantity
                }];
                displayOrderItems();
            }
        }

        // 장바구니 상품 로드
        async function loadCartItems() {
            try {
                const response = await fetch('${pageContext.request.contextPath}/cart/list');
                if (response.ok) {
                    const cartItems = await response.json();
                    orderData.items = cartItems.map(item => ({
                        goods_id: item.goods_id,
                        goods_name_kr: item.goods_name_kr,
                        goods_image: item.goods_image,
                        goods_price: item.goods_price,
                        quantity: item.cart_quantity
                    }));
                    displayOrderItems();
                }
            } catch (error) {
                console.error('장바구니 로드 실패:', error);
            }
        }

        // 주문 상품 표시
        function displayOrderItems() {
            const container = document.getElementById('orderItems');
            let productTotal = 0;

            container.innerHTML = orderData.items.map(item => {
                const itemTotal = item.goods_price * item.quantity;
                productTotal += itemTotal;

                return `
                    <div class="product-item">
                        <div class="product-image">${item.goods_image}</div>
                        <div class="product-details">
                            <div class="product-name">${item.goods_name_kr}</div>
                            <div class="product-quantity">수량: ${item.quantity}개</div>
                        </div>
                        <div class="product-price">${itemTotal.toLocaleString()}원</div>
                    </div>
                `;
            }).join('');

            // 배송비 계산 (5만원 이상 무료)
            const deliveryFee = productTotal >= 50000 ? 0 : 3000;
            const finalTotal = productTotal + deliveryFee;

            document.getElementById('productTotal').textContent = productTotal.toLocaleString() + '원';
            document.getElementById('deliveryFee').textContent = deliveryFee === 0 ? '무료' : deliveryFee.toLocaleString() + '원';
            document.getElementById('finalTotal').textContent = finalTotal.toLocaleString() + '원';

            orderData.totalAmount = finalTotal;
        }

        // 결제 수단 선택
        function selectPaymentMethod(method) {
            orderData.paymentMethod = method;
            
            document.querySelectorAll('.method-btn').forEach(btn => {
                btn.classList.remove('active');
            });
            event.currentTarget.classList.add('active');
            
            validateForm();
        }

        // 우편번호 검색
        function openPostcode() {
            new daum.Postcode({
                oncomplete: function(data) {
                    document.getElementById('postcode').value = data.zonecode;
                    document.getElementById('address').value = data.address;
                    document.getElementById('detailAddress').focus();
                    validateForm();
                }
            }).open();
        }

        // 폼 유효성 검사
        function validateForm() {
            const form = document.getElementById('paymentForm');
            const payBtn = document.getElementById('payBtn');
            
            const isValid = form.checkValidity() && 
                           orderData.paymentMethod && 
                           document.getElementById('postcode').value;
            
            payBtn.disabled = !isValid;
        }

        // 입력 필드 변경 감지
        document.getElementById('paymentForm').addEventListener('input', validateForm);

        // 결제 요청
        async function requestPay() {
            const form = document.getElementById('paymentForm');
            
            if (!form.checkValidity()) {
                alert('필수 항목을 모두 입력해주세요.');
                return;
            }

            if (!orderData.paymentMethod) {
                alert('결제 수단을 선택해주세요.');
                return;
            }

            // 결제 데이터 준비
            const paymentData = {
                merchant_uid: 'order_' + new Date().getTime(),
                name: orderData.items[0].goods_name_kr + (orderData.items.length > 1 ? ' 외 ' + (orderData.items.length - 1) + '개' : ''),
                amount: orderData.totalAmount,
                buyer_name: document.getElementById('buyerName').value,
                buyer_tel: document.getElementById('buyerTel').value,
                buyer_email: document.getElementById('buyerEmail').value,
                buyer_addr: document.getElementById('address').value + ' ' + document.getElementById('detailAddress').value,
                buyer_postcode: document.getElementById('postcode').value,
                pay_method: orderData.paymentMethod,
                delivery_msg: document.getElementById('deliveryMsg').value,
                items: orderData.items
            };

            console.log('결제 요청:', paymentData);

            // 실제 PG사 연동은 여기서 처리
            // 예: IamPort, 토스페이먼츠, 카카오페이 등
            
            // 데모용 처리
            try {
                const response = await fetch('${pageContext.request.contextPath}/payment/process', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(paymentData)
                });

                if (response.ok) {
                    const result = await response.json();
                    showSuccessModal(result.orderId);
                } else {
                    throw new Error('결제 처리 실패');
                }
            } catch (error) {
                console.error('결제 오류:', error);
                
                // 데모용 성공 처리
                setTimeout(() => {
                    showSuccessModal('ORD' + new Date().getTime());
                }, 1000);
            }
        }

        // 결제 완료 모달 표시
        function showSuccessModal(orderId) {
            document.getElementById('orderNumber').innerHTML = 
                `주문번호: <strong>${orderId}</strong><br>주문이 정상적으로 접수되었습니다.`;
            document.getElementById('successModal').classList.add('show');
        }

        // 주문 내역으로 이동
        function goToOrderList() {
            window.location.href = '${pageContext.request.contextPath}/mypage/orders';
        }
    </script>
</body>
</html>

    
