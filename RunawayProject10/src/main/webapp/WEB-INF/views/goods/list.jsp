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
        body { font-family: 'Noto Sans KR', sans-serif; line-height: 1.6; color: #333; background: #f8f9fa; }
        
        header { background: #fff; box-shadow: 0 2px 5px rgba(0,0,0,0.1); position: sticky; top: 0; z-index: 1000; }
        nav { max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center; padding: 1rem 2rem; }
        .logo { font-size: 1.8rem; font-weight: bold; color: #00a8ff; text-decoration: none; }
        .nav-links { display: flex; list-style: none; gap: 2rem; }
        .nav-links a { text-decoration: none; color: #333; font-weight: 500; transition: color 0.3s; }
        .nav-links a:hover, .nav-links a.active { color: #00a8ff; }
        
        .btn { padding: 0.7rem 1.5rem; border: none; border-radius: 10px; cursor: pointer; font-weight: 600; text-decoration: none; display: inline-block; transition: all 0.3s; }
        .btn-primary { background: #00a8ff; color: white; }
        .btn-primary:hover { background: #0097e6; transform: translateY(-2px); }
        .btn-outline { background: white; color: #00a8ff; border: 2px solid #00a8ff; }
        .btn-outline:hover { background: #00a8ff; color: white; }
        
        .cart-btn { position: relative; }
        .cart-badge { position: absolute; top: -8px; right: -8px; background: #ff6b6b; color: white; font-size: 0.75rem; padding: 0.2rem 0.5rem; border-radius: 10px; font-weight: bold; }
        
        .data-source-badge { position: fixed; bottom: 20px; right: 20px; background: white; padding: 0.8rem 1.2rem; border-radius: 10px; box-shadow: 0 3px 15px rgba(0,0,0,0.2); font-size: 0.9rem; z-index: 1000; transition: opacity 0.3s; }
        .data-source-badge.db { border-left: 4px solid #4caf50; }
        .data-source-badge.dummy { border-left: 4px solid #ff9800; }
        
        .container { max-width: 1200px; margin: 0 auto; padding: 2rem; }
        .page-header { text-align: center; padding: 4rem 2rem; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; margin-bottom: 3rem; }
        .page-header h1 { font-size: 2.5rem; margin-bottom: 1rem; animation: fadeInDown 0.8s; }
        .page-header p { font-size: 1.2rem; opacity: 0.9; animation: fadeInUp 0.8s; }
        
        .toolbar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem; background: white; padding: 1rem 2rem; border-radius: 15px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .select-all-container { display: flex; align-items: center; gap: 1rem; }
        .select-all-checkbox { width: 20px; height: 20px; cursor: pointer; }
        .bulk-actions { display: flex; gap: 1rem; }
        .btn-bulk { padding: 0.6rem 1.2rem; border: none; border-radius: 8px; cursor: pointer; font-weight: 600; transition: all 0.3s; }
        .btn-add-selected { background: #00a8ff; color: white; }
        .btn-add-selected:hover { background: #0097e6; }
        .btn-add-selected:disabled { opacity: 0.5; cursor: not-allowed; }
        
        .search-filter-section { background: white; padding: 2rem; border-radius: 15px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); margin-bottom: 2rem; }
        .search-bar { display: flex; gap: 1rem; margin-bottom: 1.5rem; }
        .search-bar input { flex: 1; padding: 1rem; border: 2px solid #e0e0e0; border-radius: 10px; font-size: 1rem; transition: border-color 0.3s; }
        .search-bar input:focus { outline: none; border-color: #00a8ff; }
        .search-bar button { padding: 1rem 2rem; background: #00a8ff; color: white; border: none; border-radius: 10px; cursor: pointer; font-weight: bold; transition: all 0.3s; }
        .search-bar button:hover { background: #0097e6; transform: scale(1.05); }
        
        .category-filter { display: flex; gap: 1rem; flex-wrap: wrap; }
        .category-btn { padding: 0.8rem 1.5rem; background: white; border: 2px solid #e0e0e0; border-radius: 25px; cursor: pointer; transition: all 0.3s; font-weight: 500; }
        .category-btn:hover { border-color: #00a8ff; color: #00a8ff; transform: translateY(-2px); }
        .category-btn.active { background: #00a8ff; color: white; border-color: #00a8ff; }
        
        .products-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 2rem; margin-top: 2rem; }
        .product-card { background: white; border-radius: 15px; overflow: hidden; box-shadow: 0 3px 15px rgba(0,0,0,0.1); transition: all 0.3s; position: relative; animation: fadeIn 0.5s; }
        .product-card:hover { transform: translateY(-10px); box-shadow: 0 5px 25px rgba(0,0,0,0.15); }
        .product-card.selected { border: 3px solid #00a8ff; }
        
        .product-checkbox { position: absolute; top: 15px; left: 15px; width: 24px; height: 24px; cursor: pointer; z-index: 10; }
        
        .product-image { width: 100%; height: 250px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); display: flex; align-items: center; justify-content: center; font-size: 6rem; transition: all 0.3s; cursor: pointer; }
        .product-card:hover .product-image { transform: scale(1.1); }
        
        .product-info { padding: 1.5rem; }
        .product-category { display: inline-block; padding: 0.3rem 0.8rem; background: #e3f2fd; color: #00a8ff; border-radius: 15px; font-size: 0.85rem; margin-bottom: 0.8rem; }
        .product-name-kr { font-size: 1.3rem; font-weight: bold; margin-bottom: 0.3rem; color: #333; }
        .product-name-en { font-size: 0.9rem; color: #666; margin-bottom: 0.8rem; }
        .product-description { font-size: 0.95rem; color: #777; margin-bottom: 1rem; line-height: 1.5; height: 40px; overflow: hidden; text-overflow: ellipsis; }
        
        .product-footer { display: flex; justify-content: space-between; align-items: center; padding-top: 1rem; border-top: 1px solid #f0f0f0; margin-bottom: 1rem; }
        .product-price { font-size: 1.5rem; color: #00a8ff; font-weight: bold; }
        .product-stock { font-size: 0.9rem; color: #4caf50; }
        .product-stock.low-stock { color: #ff9800; font-weight: bold; }
        .product-stock.out-of-stock { color: #f44336; font-weight: bold; }
        
        .product-actions { display: flex; gap: 0.5rem; }
        .product-actions button { flex: 1; padding: 0.8rem; border: none; border-radius: 8px; cursor: pointer; font-weight: 600; transition: all 0.3s; }
        .product-actions button:disabled { opacity: 0.5; cursor: not-allowed; }
        .btn-cart { background: white; color: #00a8ff; border: 2px solid #00a8ff; }
        .btn-cart:hover:not(:disabled) { background: #00a8ff; color: white; transform: scale(1.05); }
        .btn-buy { background: #00a8ff; color: white; }
        .btn-buy:hover:not(:disabled) { background: #0097e6; transform: scale(1.05); }
        
        .loading { text-align: center; padding: 4rem 2rem; }
        .spinner { border: 4px solid #f3f3f3; border-top: 4px solid #00a8ff; border-radius: 50%; width: 50px; height: 50px; animation: spin 1s linear infinite; margin: 0 auto 1rem; }
        @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
        
        .toast { position: fixed; top: 100px; right: 20px; background: white; padding: 1rem 1.5rem; border-radius: 10px; box-shadow: 0 5px 20px rgba(0,0,0,0.2); display: flex; align-items: center; gap: 1rem; transform: translateX(400px); transition: transform 0.3s; z-index: 10000; }
        .toast.show { transform: translateX(0); }
        .toast.success { border-left: 4px solid #4caf50; }
        .toast.error { border-left: 4px solid #ff6b6b; }
        .toast-icon { font-size: 1.5rem; }
        .toast-message { flex: 1; }
        .toast-close { background: none; border: none; font-size: 1.2rem; cursor: pointer; color: #999; }
        
        .empty-state { text-align: center; padding: 4rem 2rem; }
        .empty-state-icon { font-size: 5rem; margin-bottom: 1rem; }
        footer { background: #333; color: white; padding: 2rem; text-align: center; margin-top: 4rem; }
        
        @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes fadeInDown { from { opacity: 0; transform: translateY(-20px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes fadeInUp { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        
        @media (max-width: 768px) {
            .products-grid { grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); gap: 1rem; }
            .search-bar { flex-direction: column; }
            .page-header h1 { font-size: 2rem; }
            .toolbar { flex-direction: column; gap: 1rem; }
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
        <!-- 일괄 선택 툴바 -->
        <div class="toolbar">
            <div class="select-all-container">
                <input type="checkbox" id="selectAll" class="select-all-checkbox" onchange="toggleSelectAll()">
                <label for="selectAll" style="cursor: pointer; font-weight: 600;">전체 선택</label>
                <span id="selectedCount" style="color: #00a8ff;">(0개 선택됨)</span>
            </div>
            <div class="bulk-actions">
                <button class="btn-bulk btn-add-selected" id="addSelectedBtn" onclick="addSelectedToCart()" disabled>
                    선택 상품 장바구니 담기
                </button>
            </div>
        </div>

        <div class="search-filter-section">
            <div class="search-bar">
                <input type="text" id="searchInput" placeholder="상품명을 검색하세요..." onkeypress="if(event.key==='Enter') searchProducts()">
                <button onclick="searchProducts()">🔍 검색</button>
            </div>

            <div class="category-filter">
                <button class="category-btn active" onclick="filterByCategory('전체')">전체</button>
                <button class="category-btn" onclick="filterByCategory('기념품')">기념품</button>
                <button class="category-btn" onclick="filterByCategory('의류')">의류</button>
                <button class="category-btn" onclick="filterByCategory('액세서리')">액세서리</button>
                <button class="category-btn" onclick="filterByCategory('가방')">가방</button>
            </div>
        </div>

        <div id="loadingState" class="loading" style="display: none;">
            <div class="spinner"></div>
            <p>상품을 불러오는 중...</p>
        </div>

        <div class="products-grid" id="productsGrid"></div>
        
        <div id="emptyState" class="empty-state" style="display: none;">
            <div class="empty-state-icon">🔍</div>
            <h3>검색 결과가 없습니다</h3>
            <p>다른 검색어를 입력해보세요</p>
        </div>
    </div>

    <div id="dataSourceBadge" class="data-source-badge" style="display: none;"></div>

    <div id="toast" class="toast">
        <span class="toast-icon">✓</span>
        <div class="toast-message" id="toastMessage"></div>
        <button class="toast-close" onclick="hideToast()">✕</button>
    </div>

    <footer>
        <p>&copy; 2025 Runaway. All rights reserved.</p>
    </footer>

    <script>
        const DUMMY_PRODUCTS = [
            { goods_id: 1, goods_name_kr: '런어웨이 메달', goods_name_en: 'Runaway Medal', goods_description: '완주자를 위한 특별 기념 메달', goods_price: 10000, goods_stock: 100, goods_category: '기념품', goods_image: '🏅' },
            { goods_id: 2, goods_name_kr: '런어웨이 티셔츠', goods_name_en: 'Runaway T-Shirt', goods_description: '고급 드라이핏 소재의 러닝 티셔츠', goods_price: 25000, goods_stock: 50, goods_category: '의류', goods_image: '👕' },
            { goods_id: 3, goods_name_kr: '런닝 코스 지도', goods_name_en: 'Running Course Map', goods_description: '부산 해안가 런닝 코스 지도', goods_price: 5000, goods_stock: 200, goods_category: '액세서리', goods_image: '🗺️' },
            { goods_id: 4, goods_name_kr: '텀블러', goods_name_en: 'Tumbler', goods_description: '보온/보냉 기능의 스테인리스 텀블러', goods_price: 18000, goods_stock: 80, goods_category: '액세서리', goods_image: '☕' },
            { goods_id: 5, goods_name_kr: '러닝 양말', goods_name_en: 'Running Socks', goods_description: '통기성 좋은 기능성 러닝 양말', goods_price: 8000, goods_stock: 150, goods_category: '의류', goods_image: '🧦' },
            { goods_id: 6, goods_name_kr: '스포츠 타월', goods_name_en: 'Sports Towel', goods_description: '속건성 마이크로화이버 타월', goods_price: 12000, goods_stock: 100, goods_category: '액세서리', goods_image: '🏃' },
            { goods_id: 7, goods_name_kr: '런닝 캡', goods_name_en: 'Running Cap', goods_description: 'UV 차단 기능의 런닝 캡', goods_price: 15000, goods_stock: 70, goods_category: '의류', goods_image: '🧢' },
            { goods_id: 8, goods_name_kr: '물병', goods_name_en: 'Water Bottle', goods_description: '750ml 경량 스포츠 물병', goods_price: 9000, goods_stock: 120, goods_category: '액세서리', goods_image: '💧' },
            { goods_id: 9, goods_name_kr: '런닝 백팩', goods_name_en: 'Running Backpack', goods_description: '경량 방수 런닝 백팩', goods_price: 35000, goods_stock: 40, goods_category: '가방', goods_image: '🎒' },
            { goods_id: 10, goods_name_kr: '암밴드', goods_name_en: 'Armband', goods_description: '스마트폰 수납 암밴드', goods_price: 7000, goods_stock: 5, goods_category: '액세서리', goods_image: '📱' }
        ];

        let allProducts = [];
        let currentCategory = '전체';
        let isUsingDummyData = false;
        let selectedProducts = new Set();

        document.addEventListener('DOMContentLoaded', function() {
            console.log('=== 기념품 페이지 로드 ===');
            loadProducts();
            loadCartCount();
        });

        async function loadProducts() {
            console.log('📦 상품 데이터 로딩 시작...');
            showLoading(true);
            
            try {
                const url = '${pageContext.request.contextPath}/goods/list';
                console.log('🔍 MySQL API 호출 시도:', url);
                
                const controller = new AbortController();
                const timeoutId = setTimeout(() => controller.abort(), 3000);
                
                const response = await fetch(url, {
                    method: 'GET',
                    headers: { 'Content-Type': 'application/json' },
                    signal: controller.signal
                });
                
                clearTimeout(timeoutId);
                console.log('API 응답 상태:', response.status);
                
                if (response.ok) {
                    const products = await response.json();
                    console.log('✅ MySQL 데이터 수신:', products);
                    
                    if (products && Array.isArray(products) && products.length > 0) {
                        allProducts = products;
                        isUsingDummyData = false;
                        showDataSourceBadge('db', products.length);
                        console.log('✅ MySQL 데이터 사용:', allProducts.length + '개');
                        displayProducts(allProducts);
                    } else {
                        throw new Error('빈 데이터 또는 잘못된 형식');
                    }
                } else {
                    throw new Error('API 호출 실패: ' + response.status);
                }
            } catch (error) {
                console.warn('⚠️ MySQL 연결 실패:', error.message);
                console.log('🔄 더미 데이터로 전환...');
                
                allProducts = DUMMY_PRODUCTS.map(p => ({...p}));
                isUsingDummyData = true;
                showDataSourceBadge('dummy', allProducts.length);
                console.log('✅ 더미 데이터 사용:', allProducts.length + '개');
                displayProducts(allProducts);
            } finally {
                showLoading(false);
            }
        }

        function showDataSourceBadge(type, count) {
            const badge = document.getElementById('dataSourceBadge');
            badge.className = 'data-source-badge ' + type;
            
            if (type === 'db') {
                badge.innerHTML = '<strong>💾 MySQL 연동</strong><br>' + count + '개 상품';
            } else {
                badge.innerHTML = '<strong>📦 샘플 데이터</strong><br>' + count + '개 상품';
            }
            
            badge.style.display = 'block';
            setTimeout(() => { badge.style.opacity = '0.7'; }, 5000);
        }

        function displayProducts(products) {
            console.log('🎨 상품 렌더링:', products.length + '개');
            
            const grid = document.getElementById('productsGrid');
            const emptyState = document.getElementById('emptyState');

            if (!products || products.length === 0) {
                grid.innerHTML = '';
                emptyState.style.display = 'block';
                return;
            }

            emptyState.style.display = 'none';
            selectedProducts.clear();
            updateSelectedCount();

            grid.innerHTML = products.map((p, index) => {
                const stockClass = p.goods_stock == 0 ? 'out-of-stock' : 
                                  p.goods_stock < 10 ? 'low-stock' : '';
                const stockText = p.goods_stock == 0 ? '품절' : '재고 ' + p.goods_stock + '개';
                const isDisabled = p.goods_stock == 0;
                
                return '<div class="product-card" id="card-' + p.goods_id + '" style="animation-delay: ' + (index * 0.05) + 's">' +
                    '<input type="checkbox" class="product-checkbox" id="check-' + p.goods_id + '" ' + 
                    'onchange="toggleProductSelection(' + p.goods_id + ')" ' + (isDisabled ? 'disabled' : '') + '>' +
                    '<div class="product-image" onclick="viewProduct(' + p.goods_id + ')">' + (p.goods_image || '🎁') + '</div>' +
                    '<div class="product-info">' +
                        '<span class="product-category">' + (p.goods_category || '기념품') + '</span>' +
                        '<div class="product-name-kr">' + (p.goods_name_kr || '상품명') + '</div>' +
                        '<div class="product-name-en">' + (p.goods_name_en || 'Product Name') + '</div>' +
                        '<div class="product-description">' + (p.goods_description || '상품 설명') + '</div>' +
                        '<div class="product-footer">' +
                            '<div class="product-price">' + (p.goods_price || 0).toLocaleString() + '원</div>' +
                            '<div class="product-stock ' + stockClass + '">' + stockText + '</div>' +
                        '</div>' +
                        '<div class="product-actions">' +
                            '<button class="btn-cart" onclick="addToCart(' + p.goods_id + ')" ' + (isDisabled ? 'disabled' : '') + '>🛒 장바구니</button>' +
                            '<button class="btn-buy" onclick="buyNow(' + p.goods_id + ')" ' + (isDisabled ? 'disabled' : '') + '>구매하기</button>' +
                        '</div>' +
                    '</div>' +
                '</div>';
            }).join('');

            console.log('✅ 렌더링 완료');
        }

        function toggleProductSelection(goodsId) {
            if (selectedProducts.has(goodsId)) {
                selectedProducts.delete(goodsId);
                document.getElementById('card-' + goodsId).classList.remove('selected');
            } else {
                selectedProducts.add(goodsId);
                document.getElementById('card-' + goodsId).classList.add('selected');
            }
            updateSelectedCount();
        }

        function toggleSelectAll() {
            const selectAllCheckbox = document.getElementById('selectAll');
            const isChecked = selectAllCheckbox.checked;
            
            selectedProducts.clear();
            
            allProducts.forEach(p => {
                if (p.goods_stock > 0) {
                    const checkbox = document.getElementById('check-' + p.goods_id);
                    const card = document.getElementById('card-' + p.goods_id);
                    
                    if (checkbox && card) {
                        checkbox.checked = isChecked;
                        if (isChecked) {
                            selectedProducts.add(p.goods_id);
                            card.classList.add('selected');
                        } else {
                            card.classList.remove('selected');
                        }
                    }
                }
            });
            
            updateSelectedCount();
        }

        function updateSelectedCount() {
            document.getElementById('selectedCount').textContent = '(' + selectedProducts.size + '개 선택됨)';
            document.getElementById('addSelectedBtn').disabled = selectedProducts.size === 0;
            
            const selectAllCheckbox = document.getElementById('selectAll');
            const availableProducts = allProducts.filter(p => p.goods_stock > 0).length;
            selectAllCheckbox.checked = selectedProducts.size > 0 && selectedProducts.size === availableProducts;
        }

        async function addSelectedToCart() {
            if (selectedProducts.size === 0) {
                showToast('선택된 상품이 없습니다', 'error');
                return;
            }

            const selectedIds = Array.from(selectedProducts);
            const selectedItems = allProducts.filter(p => selectedIds.includes(p.goods_id));
            
            console.log('🛒 선택 상품 장바구니 추가:', selectedIds);
            
            if (isUsingDummyData) {
                showToast(selectedItems.length + '개 상품이 장바구니에 추가되었습니다! 🎉', 'success');
                updateCartCount(selectedItems.length);
                selectedProducts.clear();
                updateSelectedCount();
                document.getElementById('selectAll').checked = false;
                document.querySelectorAll('.product-card').forEach(card => card.classList.remove('selected'));
                document.querySelectorAll('.product-checkbox').forEach(cb => cb.checked = false);
                
                setTimeout(() => {
                    if (confirm('장바구니로 이동하시겠습니까?')) {
                        window.location.href = '${pageContext.request.contextPath}/cart/list';
                    }
                }, 800);
            } else {
                let successCount = 0;
                let failCount = 0;
                
                for (const goodsId of selectedIds) {
                    try {
                        const response = await fetch('${pageContext.request.contextPath}/cart/add', {
                            method: 'POST',
                            headers: { 'Content-Type': 'application/json' },
                            body: JSON.stringify({ goods_id: goodsId, cart_quantity: 1 })
                        });
                        
                        if (response.ok) {
                            successCount++;
                        } else {
                            failCount++;
                        }
                    } catch (error) {
                        console.error('에러:', error);
                        failCount++;
                    }
                }
                
                if (successCount > 0) {
                    showToast(successCount + '개 상품이 장바구니에 추가되었습니다! ' + 
                        (failCount > 0 ? '(' + failCount + '개 실패)' : '🎉'), 'success');
                    loadCartCount();
                    selectedProducts.clear();
                    updateSelectedCount();
                    document.getElementById('selectAll').checked = false;
                    document.querySelectorAll('.product-card').forEach(card => card.classList.remove('selected'));
                    document.querySelectorAll('.product-checkbox').forEach(cb => cb.checked = false);
                    
                    setTimeout(() => {
                        if (confirm('장바구니로 이동하시겠습니까?')) {
                            window.location.href = '${pageContext.request.contextPath}/cart/list';
                        }
                    }, 800);
                } else {
                    showToast('장바구니 추가에 실패했습니다', 'error');
                }
            }
        }

        function filterByCategory(category) {
            currentCategory = category;
            console.log('카테고리 필터:', category);
            
            document.querySelectorAll('.category-btn').forEach(btn => {
                btn.classList.remove('active');
                if (btn.textContent === category) {
                    btn.classList.add('active');
                }
            });

            if (category === '전체') {
                displayProducts(allProducts);
            } else {
                const filtered = allProducts.filter(p => p.goods_category === category);
                console.log('필터링 결과:', filtered.length + '개');
                displayProducts(filtered);
            }
        }

        function searchProducts() {
            const keyword = document.getElementById('searchInput').value.trim();
            console.log('검색 키워드:', keyword);
            
            if (!keyword) {
                if (currentCategory === '전체') {
                    displayProducts(allProducts);
                } else {
                    filterByCategory(currentCategory);
                }
                return;
            }

            const results = allProducts.filter(p => 
                (p.goods_name_kr && p.goods_name_kr.includes(keyword)) || 
                (p.goods_name_en && p.goods_name_en.toLowerCase().includes(keyword.toLowerCase())) ||
                (p.goods_description && p.goods_description.includes(keyword))
            );
            console.log('검색 결과:', results.length + '개');
            displayProducts(results);
        }

        async function addToCart(goodsId) {
            console.log('🛒 장바구니 추가:', goodsId);
            
            const product = allProducts.find(p => p.goods_id === goodsId);
            
            if (isUsingDummyData) {
                if (product) {
                    showToast(product.goods_name_kr + '이(가) 장바구니에 추가되었습니다! 🎉', 'success');
                    updateCartCount(1);
                    
                    setTimeout(() => {
                        if (confirm('장바구니로 이동하시겠습니까?')) {
                            window.location.href = '${pageContext.request.contextPath}/cart/list';
                        }
                    }, 800);
                }
            } else {
                try {
                    const response = await fetch('${pageContext.request.contextPath}/cart/add', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/json' },
                        body: JSON.stringify({ goods_id: goodsId, cart_quantity: 1 })
                    });

                    if (response.ok) {
                        showToast(product.goods_name_kr + '이(가) 장바구니에 추가되었습니다! 🎉', 'success');
                        loadCartCount();
                        
                        setTimeout(() => {
                            if (confirm('장바구니로 이동하시겠습니까?')) {
                                window.location.href = '${pageContext.request.contextPath}/cart/list';
                            }
                        }, 800);
                    } else {
                        showToast('장바구니 추가에 실패했습니다', 'error');
                    }
                } catch (error) {
                    console.error('에러:', error);
                    showToast('오류가 발생했습니다', 'error');
                }
            }
        }

        function buyNow(goodsId) {
            const product = allProducts.find(p => p.goods_id === goodsId);
            if (product) {
                showToast(product.goods_name_kr + ' 결제 페이지로 이동합니다...', 'success');
                setTimeout(() => {
                    window.location.href = '${pageContext.request.contextPath}/payment?goodsId=' + goodsId + '&quantity=1';
                }, 800);
            }
        }

        function viewProduct(goodsId) {
            console.log('상품 상세:', goodsId);
            const product = allProducts.find(p => p.goods_id === goodsId);
            if (product) {
                alert('상품명: ' + product.goods_name_kr + '\n영문명: ' + product.goods_name_en + 
                      '\n가격: ' + product.goods_price.toLocaleString() + '원\n재고: ' + product.goods_stock + '개\n설명: ' + 
                      product.goods_description + '\n\n상세 페이지는 추후 구현 예정입니다.');
            }
        }

        async function loadCartCount() {
            try {
                const response = await fetch('${pageContext.request.contextPath}/cart/count');
                if (response.ok) {
                    const count = await response.json();
                    document.getElementById('cartCount').textContent = count || 0;
                }
            } catch (error) {
                console.error('장바구니 개수 조회 오류:', error);
                document.getElementById('cartCount').textContent = '0';
            }
        }

        function updateCartCount(increment) {
            const cartBadge = document.getElementById('cartCount');
            if (cartBadge) {
                const currentCount = parseInt(cartBadge.textContent) || 0;
                cartBadge.textContent = currentCount + increment;
            }
        }

        function showToast(message, type) {
            const toast = document.getElementById('toast');
            const toastMessage = document.getElementById('toastMessage');
            const toastIcon = toast.querySelector('.toast-icon');
            
            toast.className = 'toast ' + type;
            toastMessage.textContent = message;
            toastIcon.textContent = type === 'success' ? '✓' : '⚠';
            
            setTimeout(() => toast.classList.add('show'), 100);
            setTimeout(() => toast.classList.remove('show'), 3000);
        }

        function hideToast() {
            document.getElementById('toast').classList.remove('show');
        }

        function showLoading(show) {
            document.getElementById('loadingState').style.display = show ? 'block' : 'none';
            document.getElementById('productsGrid').style.display = show ? 'none' : 'grid';
            document.getElementById('emptyState').style.display = 'none';
        }
    </script>
</body>
</html>