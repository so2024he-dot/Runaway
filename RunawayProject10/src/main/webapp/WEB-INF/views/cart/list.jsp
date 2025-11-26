    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>장바구니 - Runaway</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Noto Sans KR', sans-serif; background: #f8f9fa; }
        
        /* Header */
        header { background: #fff; box-shadow: 0 2px 5px rgba(0,0,0,0.1); position: sticky; top: 0; z-index: 1000; }
        nav { max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center; padding: 1rem 2rem; }
        .logo { font-size: 1.8rem; font-weight: bold; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; text-decoration: none; }
        .nav-links { display: flex; list-style: none; gap: 2rem; }
        .nav-links a { text-decoration: none; color: #333; font-weight: 500; transition: color 0.3s; }
        .nav-links a:hover, .nav-links a.active { color: #667eea; }
        
        /* Page Header */
        .page-header { text-align: center; padding: 3rem 2rem; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .page-header h1 { font-size: 2.5rem; margin-bottom: 1rem; }
        
        /* Container */
        .container { max-width: 1200px; margin: 0 auto; padding: 2rem; }
        
        /* Cart Content */
        .cart-content { display: grid; grid-template-columns: 1fr 400px; gap: 2rem; }
        
        /* Cart Items */
        .cart-items { background: white; border-radius: 15px; box-shadow: 0 3px 15px rgba(0,0,0,0.1); padding: 2rem; }
        
        /* Toolbar */
        .toolbar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem; padding-bottom: 1rem; border-bottom: 2px solid #e0e0e0; }
        .select-all { display: flex; align-items: center; gap: 1rem; }
        .select-all input { width: 20px; height: 20px; cursor: pointer; }
        .select-all label { font-weight: 600; cursor: pointer; }
        
        .btn-delete-selected { padding: 0.7rem 1.5rem; background: #ff6b6b; color: white; border: none; border-radius: 8px; font-weight: 600; cursor: pointer; transition: all 0.3s; }
        .btn-delete-selected:hover { background: #ff5252; transform: translateY(-2px); }
        .btn-delete-selected:disabled { opacity: 0.5; cursor: not-allowed; transform: none; }
        
        /* Cart Item */
        .cart-item { display: flex; gap: 1.5rem; padding: 1.5rem; border: 2px solid #e0e0e0; border-radius: 15px; margin-bottom: 1rem; transition: all 0.3s; position: relative; }
        .cart-item.selected { border-color: #667eea; background: #f0f4ff; }
        .cart-item:hover { box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        
        .item-checkbox { width: 24px; height: 24px; cursor: pointer; flex-shrink: 0; }
        
        .item-image { width: 120px; height: 120px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 10px; display: flex; align-items: center; justify-content: center; font-size: 3rem; flex-shrink: 0; }
        
        .item-info { flex: 1; }
        .item-category { display: inline-block; padding: 0.3rem 0.8rem; background: #e3f2fd; color: #667eea; border-radius: 15px; font-size: 0.85rem; margin-bottom: 0.5rem; }
        .item-name { font-size: 1.3rem; font-weight: bold; margin-bottom: 0.3rem; color: #333; }
        .item-name-en { font-size: 0.9rem; color: #666; margin-bottom: 0.8rem; }
        .item-price { font-size: 1.3rem; color: #667eea; font-weight: bold; margin-bottom: 0.8rem; }
        
        /* Quantity Controls */
        .quantity-controls { display: flex; align-items: center; gap: 0.5rem; }
        .quantity-btn { width: 35px; height: 35px; border: 2px solid #e0e0e0; border-radius: 8px; background: white; cursor: pointer; font-size: 1.2rem; font-weight: bold; transition: all 0.3s; }
        .quantity-btn:hover { border-color: #667eea; color: #667eea; }
        .quantity-btn:active { transform: scale(0.95); }
        .quantity-input { width: 60px; text-align: center; padding: 0.5rem; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 1rem; font-weight: bold; }
        
        /* Item Actions */
        .item-actions { display: flex; flex-direction: column; gap: 0.5rem; justify-content: center; align-items: flex-end; }
        .btn-remove { padding: 0.6rem 1.2rem; background: white; color: #ff6b6b; border: 2px solid #ff6b6b; border-radius: 8px; cursor: pointer; font-weight: 600; transition: all 0.3s; }
        .btn-remove:hover { background: #ff6b6b; color: white; }
        
        .item-total { font-size: 1.5rem; font-weight: bold; color: #333; text-align: right; margin-bottom: 0.5rem; }
        
        /* Order Summary */
        .order-summary { background: white; border-radius: 15px; box-shadow: 0 3px 15px rgba(0,0,0,0.1); padding: 2rem; position: sticky; top: 100px; height: fit-content; }
        .summary-title { font-size: 1.5rem; font-weight: bold; margin-bottom: 1.5rem; color: #333; }
        
        .summary-row { display: flex; justify-content: space-between; padding: 0.8rem 0; border-bottom: 1px solid #e0e0e0; }
        .summary-label { color: #666; }
        .summary-value { font-weight: 600; color: #333; }
        
        .total-row { font-size: 1.3rem; padding-top: 1rem; border-top: 2px solid #333; margin-top: 1rem; border-bottom: none; }
        .total-row .summary-value { color: #667eea; font-size: 1.8rem; }
        
        .btn-order { width: 100%; padding: 1.5rem; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; border: none; border-radius: 10px; font-size: 1.2rem; font-weight: bold; cursor: pointer; transition: all 0.3s; margin-top: 1rem; }
        .btn-order:hover:not(:disabled) { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4); }
        .btn-order:disabled { opacity: 0.5; cursor: not-allowed; }
        
        .btn-continue { width: 100%; padding: 1rem; background: white; color: #667eea; border: 2px solid #667eea; border-radius: 10px; font-size: 1rem; font-weight: bold; cursor: pointer; transition: all 0.3s; margin-top: 0.5rem; }
        .btn-continue:hover { background: #667eea; color: white; }
        
        /* Empty Cart */
        .empty-cart { text-align: center; padding: 4rem 2rem; background: white; border-radius: 15px; }
        .empty-icon { font-size: 5rem; margin-bottom: 1rem; }
        .empty-title { font-size: 1.5rem; font-weight: bold; color: #333; margin-bottom: 0.5rem; }
        .empty-message { color: #666; margin-bottom: 2rem; }
        
        /* Loading */
        .loading { text-align: center; padding: 4rem 2rem; }
        .spinner { border: 4px solid #f3f3f3; border-top: 4px solid #667eea; border-radius: 50%; width: 50px; height: 50px; animation: spin 1s linear infinite; margin: 0 auto 1rem; }
        @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
        
        /* Toast */
        .toast { position: fixed; top: 100px; right: 20px; background: white; padding: 1rem 1.5rem; border-radius: 10px; box-shadow: 0 5px 20px rgba(0,0,0,0.2); display: flex; align-items: center; gap: 1rem; transform: translateX(400px); transition: transform 0.3s; z-index: 10000; }
        .toast.show { transform: translateX(0); }
        .toast.success { border-left: 4px solid #4caf50; }
        .toast.error { border-left: 4px solid #ff6b6b; }
        .toast-icon { font-size: 1.5rem; }
        .toast-close { background: none; border: none; font-size: 1.2rem; cursor: pointer; color: #999; }

        @media (max-width: 768px) {
            .cart-content { grid-template-columns: 1fr; }
            .cart-item { flex-direction: column; }
            .item-checkbox { position: absolute; top: 1rem; right: 1rem; }
            .item-actions { flex-direction: row; justify-content: space-between; width: 100%; }
            .order-summary { position: static; }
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
                <li><a href="${pageContext.request.contextPath}/souvenirs">기념품</a></li>
                <li><a href="${pageContext.request.contextPath}/events">이벤트</a></li>
                <li><a href="${pageContext.request.contextPath}/cart/list" class="active">장바구니</a></li>
            </ul>
        </nav>
    </header>

    <!-- Page Header -->
    <div class="page-header">
        <h1>🛒 장바구니</h1>
        <p>선택한 상품을 확인하고 주문하세요</p>
    </div>

    <!-- Main Container -->
    <div class="container">
        <!-- Loading State -->
        <div id="loadingState" class="loading" style="display: none;">
            <div class="spinner"></div>
            <p>장바구니를 불러오는 중...</p>
        </div>

        <!-- Cart Content -->
        <div id="cartContent" class="cart-content" style="display: none;">
            <!-- Cart Items -->
            <div class="cart-items">
                <!-- Toolbar -->
                <div class="toolbar">
                    <div class="select-all">
                        <input type="checkbox" id="selectAll" onchange="toggleSelectAll()">
                        <label for="selectAll">전체 선택 (<span id="selectedCount">0</span>개)</label>
                    </div>
                    <button class="btn-delete-selected" id="deleteSelectedBtn" onclick="deleteSelected()" disabled>
                        선택 삭제
                    </button>
                </div>
                
                <!-- Cart Items List -->
                <div id="cartItemsList"></div>
            </div>

            <!-- Order Summary -->
            <div class="order-summary">
                <div class="summary-title">💰 결제 정보</div>
                
                <div class="summary-row">
                    <span class="summary-label">상품 금액</span>
                    <span class="summary-value" id="productTotal">0원</span>
                </div>
                <div class="summary-row">
                    <span class="summary-label">배송비</span>
                    <span class="summary-value" id="deliveryFee">3,000원</span>
                </div>
                <div class="summary-row total-row">
                    <span class="summary-label">총 결제 금액</span>
                    <span class="summary-value" id="finalTotal">0원</span>
                </div>
                
                <button class="btn-order" id="orderBtn" onclick="goToPayment()" disabled>
                    <span id="selectedItemCount">0</span>개 상품 주문하기
                </button>
                <button class="btn-continue" onclick="goToShop()">
                    쇼핑 계속하기
                </button>
            </div>
        </div>

        <!-- Empty Cart -->
        <div id="emptyCart" class="empty-cart" style="display: none;">
            <div class="empty-icon">🛒</div>
            <div class="empty-title">장바구니가 비어있습니다</div>
            <div class="empty-message">원하는 상품을 담아보세요!</div>
            <button class="btn-order" onclick="goToShop()">쇼핑하러 가기</button>
        </div>
    </div>

    <!-- Toast Notification -->
    <div id="toast" class="toast">
        <span class="toast-icon">✓</span>
        <div class="toast-message" id="toastMessage"></div>
        <button class="toast-close" onclick="hideToast()">✕</button>
    </div>

    <script>
        let cartItems = [];
        let selectedItems = new Set();

        // 페이지 로드 시 실행
        document.addEventListener('DOMContentLoaded', function() {
            loadCartItems();
        });

        // 장바구니 데이터 로드
        async function loadCartItems() {
            showLoading(true);

            try {
                const url = '${pageContext.request.contextPath}/cart/items';
                const response = await fetch(url);

                if (response.ok) {
                    const data = await response.json();

                    if (data.success && data.cartList && Array.isArray(data.cartList)) {
                        if (data.cartList.length > 0) {
                            cartItems = data.cartList;
                            displayCartItems();
                        } else {
                            showEmptyCart();
                        }
                    } else {
                        showEmptyCart();
                    }
                } else {
                    showEmptyCart();
                }
            } catch (error) {
                console.error('장바구니 로드 실패:', error);
                showEmptyCart();
            } finally {
                showLoading(false);
            }
        }

        // 장바구니 아이템 표시
        function displayCartItems() {
            const container = document.getElementById('cartItemsList');
            const emptyCart = document.getElementById('emptyCart');
            const cartContent = document.getElementById('cartContent');

            if (!cartItems || cartItems.length === 0) {
                showEmptyCart();
                return;
            }

            emptyCart.style.display = 'none';
            cartContent.style.display = 'grid';
            selectedItems.clear();

            container.innerHTML = cartItems.map(item => {
                const cartId = item.cart_id || 0;
                const goodsNameKr = item.goods_name_kr || '상품명 없음';
                const goodsNameEn = item.goods_name_en || '';
                const goodsPrice = item.goods_price || 0;
                const cartQuantity = item.cart_quantity || 1;
                const goodsImage = item.goods_image || '🎁';
                const goodsCategory = item.goods_category || '기념품';
                const itemTotal = goodsPrice * cartQuantity;

                let itemHtml = '<div class="cart-item" id="item-' + cartId + '" data-item-id="' + cartId + '">';
                itemHtml += '<input type="checkbox" class="item-checkbox" id="check-' + cartId + '" ';
                itemHtml += 'onchange="toggleItemSelection(' + cartId + ')" ';
                itemHtml += 'data-price="' + goodsPrice + '" data-quantity="' + cartQuantity + '">';
                itemHtml += '<div class="item-image">' + goodsImage + '</div>';
                itemHtml += '<div class="item-info">';
                itemHtml += '<span class="item-category">' + goodsCategory + '</span>';
                itemHtml += '<div class="item-name">' + goodsNameKr + '</div>';
                if (goodsNameEn) {
                    itemHtml += '<div class="item-name-en">' + goodsNameEn + '</div>';
                }
                itemHtml += '<div class="item-price">' + goodsPrice.toLocaleString() + '원</div>';
                itemHtml += '<div class="quantity-controls">';
                itemHtml += '<button class="quantity-btn" onclick="updateQuantity(' + cartId + ', -1)">-</button>';
                itemHtml += '<input type="number" class="quantity-input" id="quantity-' + cartId + '" ';
                itemHtml += 'value="' + cartQuantity + '" min="1" readonly>';
                itemHtml += '<button class="quantity-btn" onclick="updateQuantity(' + cartId + ', 1)">+</button>';
                itemHtml += '</div></div>';
                itemHtml += '<div class="item-actions">';
                itemHtml += '<div class="item-total" id="total-' + cartId + '">' + itemTotal.toLocaleString() + '원</div>';
                itemHtml += '<button class="btn-remove" onclick="removeItem(' + cartId + ')">삭제</button>';
                itemHtml += '</div></div>';
                
                return itemHtml;
            }).join('');

            updateSummary();
        }

        // 빈 장바구니 표시
        function showEmptyCart() {
            document.getElementById('emptyCart').style.display = 'block';
            document.getElementById('cartContent').style.display = 'none';
        }

        // 아이템 선택 토글
        function toggleItemSelection(cartId) {
            const checkbox = document.getElementById('check-' + cartId);
            
            if (selectedItems.has(cartId)) {
                selectedItems.delete(cartId);
                document.getElementById('item-' + cartId).classList.remove('selected');
            } else {
                selectedItems.add(cartId);
                document.getElementById('item-' + cartId).classList.add('selected');
            }
            
            updateSelectedCount();
            updateSummary();
        }

        // 전체 선택 토글
        function toggleSelectAll() {
            const selectAll = document.getElementById('selectAll');
            selectedItems.clear();

            cartItems.forEach(item => {
                const checkbox = document.getElementById('check-' + item.cart_id);
                const itemEl = document.getElementById('item-' + item.cart_id);

                if (checkbox && itemEl) {
                    checkbox.checked = selectAll.checked;
                    if (selectAll.checked) {
                        selectedItems.add(item.cart_id);
                        itemEl.classList.add('selected');
                    } else {
                        itemEl.classList.remove('selected');
                    }
                }
            });

            updateSelectedCount();
            updateSummary();
        }

        // 선택 개수 업데이트
        function updateSelectedCount() {
            const count = selectedItems.size;
            document.getElementById('selectedCount').textContent = count;
            document.getElementById('selectedItemCount').textContent = count;
            document.getElementById('deleteSelectedBtn').disabled = count === 0;
            document.getElementById('orderBtn').disabled = count === 0;

            const selectAll = document.getElementById('selectAll');
            selectAll.checked = count > 0 && count === cartItems.length;
        }

        // 수량 변경
        async function updateQuantity(cartId, change) {
            const item = cartItems.find(i => i.cart_id === cartId);
            if (!item) return;

            const newQuantity = item.cart_quantity + change;
            if (newQuantity < 1) return;

            try {
                const response = await fetch('${pageContext.request.contextPath}/cart/update', {
                    method: 'PUT',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ 
                        cart_id: cartId, 
                        cart_quantity: newQuantity 
                    })
                });

                if (response.ok) {
                    const result = await response.json();
                    
                    if (result.success) {
                        item.cart_quantity = newQuantity;
                        
                        // UI 업데이트
                        document.getElementById('quantity-' + cartId).value = newQuantity;
                        const itemTotal = item.goods_price * newQuantity;
                        document.getElementById('total-' + cartId).textContent = itemTotal.toLocaleString() + '원';
                        
                        // 체크박스 데이터 업데이트
                        const checkbox = document.getElementById('check-' + cartId);
                        if (checkbox) {
                            checkbox.setAttribute('data-quantity', newQuantity);
                        }
                        
                        updateSummary();
                        showToast('수량이 변경되었습니다', 'success');
                    }
                }
            } catch (error) {
                console.error('수량 변경 실패:', error);
                showToast('수량 변경에 실패했습니다', 'error');
            }
        }

        // 아이템 삭제
        async function removeItem(cartId) {
            if (!confirm('정말 삭제하시겠습니까?')) return;

            try {
                const response = await fetch('${pageContext.request.contextPath}/cart/delete/' + cartId, {
                    method: 'DELETE'
                });

                if (response.ok) {
                    const result = await response.json();
                    if (result.success) {
                        cartItems = cartItems.filter(i => i.cart_id !== cartId);
                        selectedItems.delete(cartId);
                        
                        if (cartItems.length === 0) {
                            showEmptyCart();
                        } else {
                            displayCartItems();
                        }
                        
                        showToast('상품이 삭제되었습니다', 'success');
                    }
                }
            } catch (error) {
                console.error('삭제 실패:', error);
                showToast('삭제에 실패했습니다', 'error');
            }
        }

        // 선택 삭제
        async function deleteSelected() {
            if (selectedItems.size === 0) return;
            if (!confirm(`선택한 ${selectedItems.size}개 상품을 삭제하시겠습니까?`)) return;

            try {
                const response = await fetch('${pageContext.request.contextPath}/cart/delete-selected', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ 
                        cartIds: Array.from(selectedItems) 
                    })
                });

                if (response.ok) {
                    const result = await response.json();
                    if (result.success) {
                        cartItems = cartItems.filter(i => !selectedItems.has(i.cart_id));
                        selectedItems.clear();
                        
                        if (cartItems.length === 0) {
                            showEmptyCart();
                        } else {
                            displayCartItems();
                        }
                        
                        showToast(result.message || '선택한 상품이 삭제되었습니다', 'success');
                    }
                }
            } catch (error) {
                console.error('삭제 실패:', error);
                showToast('삭제에 실패했습니다', 'error');
            }
        }

        // 결제 정보 업데이트
        function updateSummary() {
            let productTotal = 0;
            
            selectedItems.forEach(cartId => {
                const item = cartItems.find(i => i.cart_id === cartId);
                if (item) {
                    productTotal += item.goods_price * item.cart_quantity;
                }
            });

            const deliveryFee = productTotal > 0 ? 3000 : 0;
            const finalTotal = productTotal + deliveryFee;

            document.getElementById('productTotal').textContent = productTotal.toLocaleString() + '원';
            document.getElementById('deliveryFee').textContent = deliveryFee.toLocaleString() + '원';
            document.getElementById('finalTotal').textContent = finalTotal.toLocaleString() + '원';
        }

        // 주문하기
        function goToPayment() {
            if (selectedItems.size === 0) {
                alert('상품을 선택해주세요');
                return;
            }

            const selectedItemsData = cartItems.filter(item => selectedItems.has(item.cart_id));
            sessionStorage.setItem('orderItems', JSON.stringify(selectedItemsData));
            
            window.location.href = '${pageContext.request.contextPath}/payment/checkout';
        }

        // 쇼핑 계속하기
        function goToShop() {
            window.location.href = '${pageContext.request.contextPath}/souvenirs';
        }

        // 로딩 상태 표시
        function showLoading(show) {
            document.getElementById('loadingState').style.display = show ? 'block' : 'none';
        }

        // 토스트 메시지 표시
        function showToast(message, type = 'success') {
            const toast = document.getElementById('toast');
            const toastMessage = document.getElementById('toastMessage');
            
            toast.className = 'toast ' + type;
            toastMessage.textContent = message;
            toast.classList.add('show');

            setTimeout(() => {
                hideToast();
            }, 3000);
        }

        // 토스트 숨기기
        function hideToast() {
            document.getElementById('toast').classList.remove('show');
        }
    </script>
</body>
</html>

    
