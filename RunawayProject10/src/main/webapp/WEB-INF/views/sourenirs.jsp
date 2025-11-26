<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>기념품 - Runaway</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Noto Sans KR', sans-serif; line-height: 1.6; color: #333; }
        
        header { background: #fff; box-shadow: 0 2px 5px rgba(0,0,0,0.1); position: sticky; top: 0; z-index: 1000; }
        nav { max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center; padding: 1rem 2rem; }
        .logo { font-size: 1.8rem; font-weight: bold; color: #00a8ff; text-decoration: none; }
        .nav-links { display: flex; list-style: none; gap: 2rem; }
        .nav-links a { text-decoration: none; color: #333; font-weight: 500; transition: color 0.3s; }
        .nav-links a:hover, .nav-links a.active { color: #00a8ff; }
        
        .btn { padding: 0.5rem 1.5rem; border: none; border-radius: 5px; cursor: pointer; font-weight: 500; text-decoration: none; display: inline-block; transition: all 0.3s; }
        .btn-primary { background: #00a8ff; color: white; }
        .btn-primary:hover { background: #0097e6; }
        .btn-outline { background: white; color: #00a8ff; border: 2px solid #00a8ff; }
        
        .cart-btn { position: relative; }
        .cart-badge { position: absolute; top: -8px; right: -8px; background: #ff6b6b; color: white; font-size: 0.75rem; padding: 0.2rem 0.5rem; border-radius: 10px; font-weight: bold; }
        
        .container { max-width: 1200px; margin: 0 auto; padding: 2rem; }
        .page-header { text-align: center; padding: 3rem 2rem; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; margin-bottom: 3rem; }
        .page-header h1 { font-size: 2.5rem; margin-bottom: 1rem; }
        
        .search-filter-section { display: flex; gap: 1rem; margin-bottom: 2rem; flex-wrap: wrap; }
        .search-bar { flex: 1; min-width: 300px; display: flex; gap: 0.5rem; }
        .search-bar input { flex: 1; padding: 1rem; border: 2px solid #e0e0e0; border-radius: 10px; font-size: 1rem; }
        .search-bar input:focus { outline: none; border-color: #00a8ff; }
        .search-bar button { padding: 1rem 2rem; background: #00a8ff; color: white; border: none; border-radius: 10px; cursor: pointer; font-weight: bold; }
        
        .category-filter { display: flex; gap: 0.5rem; flex-wrap: wrap; }
        .category-btn { padding: 0.8rem 1.5rem; background: white; border: 2px solid #e0e0e0; border-radius: 10px; cursor: pointer; transition: all 0.3s; }
        .category-btn:hover, .category-btn.active { background: #00a8ff; color: white; border-color: #00a8ff; }
        
        .products-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 2rem; margin-bottom: 3rem; }
        .product-card { background: white; border-radius: 15px; overflow: hidden; box-shadow: 0 3px 15px rgba(0,0,0,0.1); transition: all 0.3s; cursor: pointer; }
        .product-card:hover { transform: translateY(-10px); box-shadow: 0 5px 25px rgba(0,0,0,0.15); }
        
        .product-image { width: 100%; height: 250px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); display: flex; align-items: center; justify-content: center; font-size: 5rem; color: white; }
        .product-info { padding: 1.5rem; }
        .product-category { display: inline-block; padding: 0.3rem 0.8rem; background: #f0f8ff; color: #00a8ff; border-radius: 5px; font-size: 0.85rem; margin-bottom: 0.5rem; }
        .product-name-kr { font-size: 1.3rem; font-weight: bold; margin-bottom: 0.5rem; color: #333; }
        .product-name-en { font-size: 0.9rem; color: #999; margin-bottom: 1rem; }
        .product-description { font-size: 0.9rem; color: #666; margin-bottom: 1rem; line-height: 1.4; height: 40px; overflow: hidden; text-overflow: ellipsis; }
        
        .product-footer { display: flex; justify-content: space-between; align-items: center; margin-top: 1rem; padding-top: 1rem; border-top: 1px solid #e0e0e0; }
        .product-price { font-size: 1.5rem; color: #00a8ff; font-weight: bold; }
        .product-stock { font-size: 0.85rem; color: #666; }
        .product-stock.low-stock { color: #ff6b6b; font-weight: bold; }
        
        .product-actions { display: flex; gap: 0.5rem; margin-top: 1rem; }
        .product-actions button { flex: 1; padding: 0.8rem; border: none; border-radius: 8px; cursor: pointer; font-weight: 600; transition: all 0.3s; }
        .btn-cart { background: white; color: #00a8ff; border: 2px solid #00a8ff; }
        .btn-cart:hover { background: #00a8ff; color: white; }
        .btn-buy { background: #00a8ff; color: white; }
        .btn-buy:hover { background: #0097e6; }
        
        /* 토스트 알림 스타일 */
        .toast {
            position: fixed;
            top: 100px;
            right: 20px;
            background: white;
            padding: 1rem 1.5rem;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.2);
            display: flex;
            align-items: center;
            gap: 1rem;
            transform: translateX(400px);
            transition: transform 0.3s;
            z-index: 10000;
        }
        
        .toast.show {
            transform: translateX(0);
        }
        
        .toast.success {
            border-left: 4px solid #4caf50;
        }
        
        .toast.error {
            border-left: 4px solid #ff6b6b;
        }
        
        .toast-icon {
            font-size: 1.5rem;
        }
        
        .toast-message {
            flex: 1;
        }
        
        .toast-close {
            background: none;
            border: none;
            font-size: 1.2rem;
            cursor: pointer;
            color: #999;
        }
        
        .empty-state { text-align: center; padding: 4rem 2rem; }
        .empty-state-icon { font-size: 5rem; margin-bottom: 1rem; }
        .empty-state h3 { font-size: 1.5rem; color: #666; margin-bottom: 0.5rem; }
        .empty-state p { color: #999; }
        
        .loading { text-align: center; padding: 4rem 2rem; font-size: 1.2rem; color: #666; }
        footer { background: #333; color: white; padding: 2rem; text-align: center; margin-top: 4rem; }
        
        @media (max-width: 768px) {
            .products-grid { grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); gap: 1rem; }
            .search-filter-section { flex-direction: column; }
            .search-bar { min-width: 100%; }
            .toast { right: 10px; left: 10px; }
        }
    </style>
</head>
<body>
    <header>
        <nav>
            <a href="${pageContext.request.contextPath}/" class="logo">🏃 Runaway</a>
            <ul class="nav-links">
                <li><a href="${pageContext.request.contextPath}/">홈</a></li>
                <li><a href="${pageContext.request.contextPath}/services">서비스</a></li>
                <li><a href="${pageContext.request.contextPath}/souvenirs" class="active">기념품</a></li>
                <li><a href="${pageContext.request.contextPath}/events">이벤트</a></li>
                <li><a href="${pageContext.request.contextPath}/reservation">예약</a></li>
            </ul>
            <div>
                <c:choose>
                    <c:when test="${not empty sessionScope.member}">
                        <a href="${pageContext.request.contextPath}/cart/list" class="btn btn-outline cart-btn">
                            🛒 장바구니
                            <span class="cart-badge" id="cartCount">0</span>
                        </a>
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

    <div class="page-header">
        <h1>🎁 Special Souvenirs</h1>
        <p>러닝의 추억을 간직할 특별한 기념품</p>
    </div>

    <div class="container">
        <div class="search-filter-section">
            <div class="search-bar">
                <input type="text" id="searchInput" placeholder="상품명을 검색하세요..." onkeypress="if(event.key==='Enter') searchProducts()">
                <button onclick="searchProducts()">🔍 검색</button>
            </div>
        </div>

        <div class="category-filter">
            <button class="category-btn active" onclick="filterByCategory('all')">전체</button>
            <button class="category-btn" onclick="filterByCategory('기념품')">기념품</button>
            <button class="category-btn" onclick="filterByCategory('의류')">의류</button>
            <button class="category-btn" onclick="filterByCategory('액세서리')">액세서리</button>
            <button class="category-btn" onclick="filterByCategory('가방')">가방</button>
        </div>

        <div id="loadingState" class="loading" style="display: none;">
            상품을 불러오는 중...
        </div>

        <div class="products-grid" id="productsGrid"></div>

        <div id="emptyState" class="empty-state" style="display: none;">
            <div class="empty-state-icon">📦</div>
            <h3>상품이 없습니다</h3>
            <p>검색 조건을 변경해보세요</p>
        </div>
    </div>

    <!-- 토스트 알림 -->
    <div id="toast" class="toast">
        <span class="toast-icon">✓</span>
        <div class="toast-message" id="toastMessage"></div>
        <button class="toast-close" onclick="hideToast()">✕</button>
    </div>

    <footer>
        <p>&copy; 2025 Runaway. All rights reserved.</p>
    </footer>

    <script>
        let allProducts = [];
        let currentCategory = 'all';

        document.addEventListener('DOMContentLoaded', function() {
            loadProducts();
            loadCartCount();
        });

        async function loadProducts() {
            showLoading(true);
            try {
                const response = await fetch('${pageContext.request.contextPath}/goods/list');
                allProducts = await response.json();
                console.log('상품 데이터:', allProducts);
                displayProducts(allProducts);
            } catch (error) {
                console.error('Error:', error);
                showEmpty(true);
            } finally {
                showLoading(false);
            }
        }

        function displayProducts(products) {
            const grid = document.getElementById('productsGrid');
            const emptyState = document.getElementById('emptyState');

            if (!products || products.length === 0) {
                grid.style.display = 'none';
                emptyState.style.display = 'block';
                return;
            }

            grid.style.display = 'grid';
            emptyState.style.display = 'none';

            grid.innerHTML = products.map(product => `
                <div class="product-card" onclick="viewProduct(${product.goods_id})">
                    <div class="product-image">
                        ${product.goods_image || '🎁'}
                    </div>
                    <div class="product-info">
                        <span class="product-category">${product.goods_category || '기념품'}</span>
                        <div class="product-name-kr">${product.goods_name_kr}</div>
                        <div class="product-name-en">${product.goods_name_en || ''}</div>
                        <div class="product-description">${product.goods_description || ''}</div>
                        <div class="product-footer">
                            <div class="product-price">${product.goods_price.toLocaleString()}원</div>
                            <div class="product-stock ${product.goods_stock < 10 ? 'low-stock' : ''}">
                                재고: ${product.goods_stock}개
                            </div>
                        </div>
                        <div class="product-actions">
                            <button class="btn-cart" onclick="event.stopPropagation(); addToCart(${product.goods_id})">
                                🛒 장바구니
                            </button>
                            <button class="btn-buy" onclick="event.stopPropagation(); buyNow(${product.goods_id})">
                                구매하기
                            </button>
                        </div>
                    </div>
                </div>
            `).join('');
        }

        function filterByCategory(category) {
            currentCategory = category;
            
            document.querySelectorAll('.category-btn').forEach(btn => {
                btn.classList.remove('active');
            });
            event.target.classList.add('active');

            if (category === 'all') {
                displayProducts(allProducts);
            } else {
                const filtered = allProducts.filter(p => p.goods_category === category);
                displayProducts(filtered);
            }
        }

        async function searchProducts() {
            const keyword = document.getElementById('searchInput').value.trim();
            
            if (!keyword) {
                displayProducts(allProducts);
                return;
            }

            showLoading(true);
            try {
                const response = await fetch('${pageContext.request.contextPath}/goods/search?keyword=' + encodeURIComponent(keyword));
                const results = await response.json();
                displayProducts(results);
            } catch (error) {
                console.error('Error:', error);
                showEmpty(true);
            } finally {
                showLoading(false);
            }
        }

        // ✅ 장바구니 추가 함수 (완전 수정)
        async function addToCart(goodsId) {
            console.log('=== 장바구니 추가 시작 ===');
            console.log('상품 ID:', goodsId);
            
            // 로그인 체크
            <c:choose>
                <c:when test="${empty sessionScope.member}">
                    console.log('로그인 안됨 - 로그인 페이지로 이동');
                    showToast('로그인이 필요합니다', 'error');
                    setTimeout(() => {
                        window.location.href = '${pageContext.request.contextPath}/member/login?redirect=${pageContext.request.contextPath}/souvenirs';
                    }, 1000);
                    return;
                </c:when>
                <c:otherwise>
                    console.log('로그인됨 - 회원 ID: ${sessionScope.member.member_id}');
                </c:otherwise>
            </c:choose>

            try {
                const requestData = {
                    goods_id: goodsId,
                    cart_quantity: 1
                };
                
                console.log('요청 데이터:', requestData);
                console.log('요청 URL:', '${pageContext.request.contextPath}/cart/add');

                const response = await fetch('${pageContext.request.contextPath}/cart/add', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'Accept': 'application/json'
                    },
                    body: JSON.stringify(requestData)
                });

                console.log('응답 상태:', response.status);

                // 401 Unauthorized (로그인 안됨)
                if (response.status === 401) {
                    console.log('401 에러 - 로그인 필요');
                    showToast('로그인이 필요합니다', 'error');
                    setTimeout(() => {
                        window.location.href = '${pageContext.request.contextPath}/member/login?redirect=${pageContext.request.contextPath}/souvenirs';
                    }, 1000);
                    return;
                }

                const result = await response.json();
                console.log('응답 데이터:', result);
                
                if (response.ok) {
                    // 성공
                    console.log('장바구니 추가 성공!');
                    showToast('장바구니에 추가되었습니다! 🎉', 'success');
                    
                    // 장바구니 개수 업데이트
                    if (result.cartCount !== undefined) {
                        console.log('장바구니 개수 업데이트:', result.cartCount);
                        document.getElementById('cartCount').textContent = result.cartCount;
                    } else {
                        // cartCount가 없으면 다시 조회
                        loadCartCount();
                    }
                    
                    // 3초 후 장바구니로 이동할지 물어보기
                    setTimeout(() => {
                        if (confirm('장바구니로 이동하시겠습니까?')) {
                            window.location.href = '${pageContext.request.contextPath}/cart/list';
                        }
                    }, 500);
                    
                } else {
                    // 실패 (400, 500 등)
                    console.error('장바구니 추가 실패:', result);
                    showToast(result.message || '장바구니 추가에 실패했습니다', 'error');
                }
                
            } catch (error) {
                console.error('네트워크 오류:', error);
                showToast('네트워크 오류가 발생했습니다', 'error');
            }
        }

        // 바로 구매
        function buyNow(goodsId) {
            console.log('바로 구매:', goodsId);
            
            <c:choose>
                <c:when test="${empty sessionScope.member}">
                    showToast('로그인이 필요합니다', 'error');
                    setTimeout(() => {
                        window.location.href = '${pageContext.request.contextPath}/member/login?redirect=${pageContext.request.contextPath}/souvenirs';
                    }, 1000);
                    return;
                </c:when>
                <c:otherwise>
                    window.location.href = `${pageContext.request.contextPath}/payment/checkout?goods_id=${goodsId}&quantity=1`;
                </c:otherwise>
            </c:choose>
        }

        // 상품 상세 페이지로 이동
        function viewProduct(goodsId) {
            console.log('상품 상세 보기:', goodsId);
            window.location.href = `${pageContext.request.contextPath}/goods/view/${goodsId}`;
        }

        // 장바구니 개수 로드
        async function loadCartCount() {
            <c:if test="${not empty sessionScope.member}">
                try {
                    const response = await fetch('${pageContext.request.contextPath}/cart/count');
                    const count = await response.json();
                    console.log('장바구니 개수:', count);
                    document.getElementById('cartCount').textContent = count;
                } catch (error) {
                    console.error('장바구니 개수 조회 오류:', error);
                }
            </c:if>
        }

        // 토스트 알림 표시
        function showToast(message, type = 'success') {
            const toast = document.getElementById('toast');
            const toastMessage = document.getElementById('toastMessage');
            const toastIcon = toast.querySelector('.toast-icon');
            
            // 메시지 설정
            toastMessage.textContent = message;
            
            // 타입에 따라 스타일 변경
            toast.className = 'toast ' + type;
            
            if (type === 'success') {
                toastIcon.textContent = '✓';
            } else if (type === 'error') {
                toastIcon.textContent = '✕';
            }
            
            // 토스트 표시
            setTimeout(() => {
                toast.classList.add('show');
            }, 100);
            
            // 3초 후 자동 숨김
            setTimeout(() => {
                hideToast();
            }, 3000);
        }

        // 토스트 알림 숨김
        function hideToast() {
            const toast = document.getElementById('toast');
            toast.classList.remove('show');
        }

        function showLoading(show) {
            document.getElementById('loadingState').style.display = show ? 'block' : 'none';
            document.getElementById('productsGrid').style.display = show ? 'none' : 'grid';
        }

        function showEmpty(show) {
            document.getElementById('emptyState').style.display = show ? 'block' : 'none';
            document.getElementById('productsGrid').style.display = show ? 'none' : 'grid';
        }
    </script>
</body>
</html>