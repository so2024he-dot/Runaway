<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>상품 상세 - Runaway</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Noto Sans KR', sans-serif; line-height: 1.6; color: #333; background: #f8f9fa; }
        
        header { background: #fff; box-shadow: 0 2px 5px rgba(0,0,0,0.1); position: sticky; top: 0; z-index: 1000; }
        nav { max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center; padding: 1rem 2rem; }
        .logo { font-size: 1.8rem; font-weight: bold; color: #00a8ff; text-decoration: none; }
        .nav-links { display: flex; list-style: none; gap: 2rem; }
        .nav-links a { text-decoration: none; color: #333; font-weight: 500; transition: color 0.3s; }
        .nav-links a:hover { color: #00a8ff; }
        
        .btn { padding: 0.5rem 1.5rem; border: none; border-radius: 5px; cursor: pointer; font-weight: 500; text-decoration: none; display: inline-block; transition: all 0.3s; }
        .btn-primary { background: #00a8ff; color: white; }
        .btn-outline { background: white; color: #00a8ff; border: 2px solid #00a8ff; }
        
        .container { max-width: 1200px; margin: 2rem auto; padding: 0 2rem; }
        .breadcrumb { margin-bottom: 2rem; color: #666; font-size: 0.9rem; }
        .breadcrumb a { color: #00a8ff; text-decoration: none; }
        
        .product-detail { background: white; border-radius: 20px; padding: 3rem; box-shadow: 0 5px 20px rgba(0,0,0,0.1); }
        
        .product-main { display: grid; grid-template-columns: 1fr 1fr; gap: 4rem; margin-bottom: 3rem; }
        
        .product-image-section { position: sticky; top: 100px; height: fit-content; }
        .product-image-large { 
            width: 100%; 
            height: 500px; 
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 10rem;
            color: white;
            margin-bottom: 1rem;
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.3);
        }
        
        .product-image-thumbnails {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 1rem;
        }
        
        .thumbnail {
            width: 100%;
            height: 100px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            color: white;
            cursor: pointer;
            opacity: 0.6;
            transition: all 0.3s;
        }
        
        .thumbnail:hover, .thumbnail.active {
            opacity: 1;
            transform: scale(1.05);
        }
        
        .product-info-section { }
        
        .product-category-badge {
            display: inline-block;
            padding: 0.5rem 1rem;
            background: #f0f8ff;
            color: #00a8ff;
            border-radius: 20px;
            font-size: 0.9rem;
            margin-bottom: 1rem;
        }
        
        .product-title {
            font-size: 2.5rem;
            font-weight: bold;
            margin-bottom: 0.5rem;
            color: #333;
        }
        
        .product-title-en {
            font-size: 1.2rem;
            color: #999;
            margin-bottom: 2rem;
        }
        
        .product-rating {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            margin-bottom: 2rem;
            padding-bottom: 2rem;
            border-bottom: 2px solid #f0f0f0;
        }
        
        .stars { color: #ffd700; font-size: 1.2rem; }
        .rating-text { color: #666; }
        
        .product-price-section {
            background: #f8f9fa;
            padding: 2rem;
            border-radius: 15px;
            margin-bottom: 2rem;
        }
        
        .price-label { color: #666; font-size: 0.9rem; margin-bottom: 0.5rem; }
        .product-price { font-size: 2.5rem; color: #00a8ff; font-weight: bold; }
        .price-original { color: #999; text-decoration: line-through; margin-left: 1rem; }
        .price-discount { color: #ff6b6b; font-weight: bold; margin-left: 0.5rem; }
        
        .product-stock {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 1px solid #e0e0e0;
        }
        
        .stock-status {
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-weight: bold;
            font-size: 0.9rem;
        }
        
        .stock-status.available { background: #e8f5e9; color: #4caf50; }
        .stock-status.low { background: #fff3e0; color: #ff9800; }
        .stock-status.out { background: #ffebee; color: #f44336; }
        
        .product-description {
            margin-bottom: 2rem;
            line-height: 1.8;
            color: #666;
        }
        
        .product-features {
            background: #f8f9fa;
            padding: 2rem;
            border-radius: 15px;
            margin-bottom: 2rem;
        }
        
        .feature-title {
            font-size: 1.2rem;
            font-weight: bold;
            margin-bottom: 1rem;
            color: #333;
        }
        
        .feature-list {
            list-style: none;
        }
        
        .feature-item {
            padding: 0.8rem 0;
            border-bottom: 1px solid #e0e0e0;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .feature-item:last-child { border-bottom: none; }
        .feature-icon { color: #00a8ff; }
        
        .quantity-selector {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 2rem;
        }
        
        .quantity-label {
            font-weight: bold;
            color: #333;
        }
        
        .quantity-control {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            padding: 0.5rem;
        }
        
        .quantity-control button {
            width: 40px;
            height: 40px;
            border: none;
            background: #f0f0f0;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 1.2rem;
            transition: all 0.3s;
        }
        
        .quantity-control button:hover {
            background: #00a8ff;
            color: white;
        }
        
        .quantity-control input {
            width: 60px;
            text-align: center;
            border: none;
            font-weight: bold;
            font-size: 1.2rem;
        }
        
        .total-price-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem;
            border-radius: 15px;
            margin-bottom: 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .total-label { font-size: 1.2rem; }
        .total-price { font-size: 2rem; font-weight: bold; }
        
        .action-buttons {
            display: grid;
            grid-template-columns: 1fr 2fr;
            gap: 1rem;
        }
        
        .action-buttons button {
            padding: 1.5rem;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-weight: bold;
            font-size: 1.1rem;
            transition: all 0.3s;
        }
        
        .btn-cart-add {
            background: white;
            color: #00a8ff;
            border: 2px solid #00a8ff;
        }
        
        .btn-cart-add:hover {
            background: #00a8ff;
            color: white;
        }
        
        .btn-buy-now {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-buy-now:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.4);
        }
        
        .product-tabs {
            margin-top: 3rem;
        }
        
        .tab-buttons {
            display: flex;
            gap: 1rem;
            border-bottom: 2px solid #e0e0e0;
            margin-bottom: 2rem;
        }
        
        .tab-button {
            padding: 1rem 2rem;
            background: none;
            border: none;
            cursor: pointer;
            font-weight: bold;
            color: #999;
            transition: all 0.3s;
            border-bottom: 3px solid transparent;
        }
        
        .tab-button.active {
            color: #00a8ff;
            border-bottom-color: #00a8ff;
        }
        
        .tab-content {
            display: none;
            padding: 2rem;
            background: #f8f9fa;
            border-radius: 15px;
        }
        
        .tab-content.active {
            display: block;
        }
        
        .detail-image {
            width: 100%;
            height: 400px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 8rem;
            color: white;
            margin: 1rem 0;
        }
        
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
        
        .toast.show { transform: translateX(0); }
        .toast.success { border-left: 4px solid #4caf50; }
        .toast.error { border-left: 4px solid #ff6b6b; }
        
        @media (max-width: 768px) {
            .product-main { grid-template-columns: 1fr; gap: 2rem; }
            .action-buttons { grid-template-columns: 1fr; }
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
                <li><a href="${pageContext.request.contextPath}/souvenirs">기념품</a></li>
                <li><a href="${pageContext.request.contextPath}/events">이벤트</a></li>
            </ul>
            <div>
                <c:choose>
                    <c:when test="${not empty sessionScope.member}">
                        <a href="${pageContext.request.contextPath}/cart/list" class="btn btn-outline">🛒 장바구니</a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/member/login" class="btn btn-primary">로그인</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </nav>
    </header>

    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/">홈</a> > 
            <a href="${pageContext.request.contextPath}/souvenirs">기념품</a> > 
            <span id="breadcrumbName">상품 상세</span>
        </div>

        <div class="product-detail">
            <div class="product-main">
                <!-- 왼쪽: 이미지 섹션 -->
                <div class="product-image-section">
                    <div class="product-image-large" id="mainImage">🎁</div>
                    <div class="product-image-thumbnails">
                        <div class="thumbnail active" onclick="changeImage(this, '🎁')">🎁</div>
                        <div class="thumbnail" onclick="changeImage(this, '📦')">📦</div>
                        <div class="thumbnail" onclick="changeImage(this, '✨')">✨</div>
                        <div class="thumbnail" onclick="changeImage(this, '🎀')">🎀</div>
                    </div>
                </div>

                <!-- 오른쪽: 상품 정보 섹션 -->
                <div class="product-info-section">
                    <span class="product-category-badge" id="productCategory">기념품</span>
                    <h1 class="product-title" id="productNameKr">상품명</h1>
                    <p class="product-title-en" id="productNameEn">Product Name</p>

                    <div class="product-rating">
                        <span class="stars">⭐⭐⭐⭐⭐</span>
                        <span class="rating-text">(4.8 / 5.0) · 리뷰 128개</span>
                    </div>

                    <div class="product-price-section">
                        <p class="price-label">판매가</p>
                        <div>
                            <span class="product-price" id="productPrice">0원</span>
                            <span class="price-original">50,000원</span>
                            <span class="price-discount">30% OFF</span>
                        </div>
                        <div class="product-stock">
                            <span class="stock-status available" id="stockStatus">재고 충분</span>
                            <span class="rating-text" id="stockCount">재고: 100개</span>
                        </div>
                    </div>

                    <div class="product-description" id="productDescription">
                        상품 설명이 여기에 표시됩니다.
                    </div>

                    <div class="product-features">
                        <h3 class="feature-title">🎯 상품 특징</h3>
                        <ul class="feature-list" id="featureList">
                            <li class="feature-item"><span class="feature-icon">✓</span> 고품질 소재 사용</li>
                            <li class="feature-item"><span class="feature-icon">✓</span> 친환경 패키징</li>
                            <li class="feature-item"><span class="feature-icon">✓</span> 무료 배송</li>
                            <li class="feature-item"><span class="feature-icon">✓</span> 교환/환불 가능</li>
                        </ul>
                    </div>

                    <div class="quantity-selector">
                        <span class="quantity-label">수량</span>
                        <div class="quantity-control">
                            <button onclick="decreaseQuantity()">-</button>
                            <input type="number" id="quantity" value="1" min="1" readonly>
                            <button onclick="increaseQuantity()">+</button>
                        </div>
                    </div>

                    <div class="total-price-section">
                        <span class="total-label">총 결제금액</span>
                        <span class="total-price" id="totalPrice">0원</span>
                    </div>

                    <div class="action-buttons">
                        <button class="btn-cart-add" onclick="addToCart()">🛒 장바구니</button>
                        <button class="btn-buy-now" onclick="buyNow()">💳 바로 구매하기</button>
                    </div>
                </div>
            </div>

            <!-- 탭 섹션 -->
            <div class="product-tabs">
                <div class="tab-buttons">
                    <button class="tab-button active" onclick="switchTab('detail')">상세정보</button>
                    <button class="tab-button" onclick="switchTab('review')">리뷰 (128)</button>
                    <button class="tab-button" onclick="switchTab('qa')">Q&A (15)</button>
                    <button class="tab-button" onclick="switchTab('delivery')">배송/교환/반품</button>
                </div>

                <div id="tab-detail" class="tab-content active">
                    <h3 style="margin-bottom: 1rem;">📝 상세 설명</h3>
                    <p style="line-height: 1.8; margin-bottom: 2rem;" id="detailDescription">
                        러닝을 사랑하는 모든 분들을 위한 특별한 기념품입니다. 
                        대회의 추억을 오래 간직하실 수 있도록 정성껏 제작되었습니다.
                    </p>
                    <div class="detail-image" id="detailImage">🎁</div>
                    <h3 style="margin: 2rem 0 1rem;">🎨 제품 사양</h3>
                    <ul style="line-height: 2;">
                        <li>• 브랜드: Runaway Official</li>
                        <li>• 원산지: 대한민국</li>
                        <li>• 제조일자: 2025년</li>
                        <li>• 품질보증: 1년</li>
                    </ul>
                </div>

                <div id="tab-review" class="tab-content">
                    <h3>⭐ 고객 리뷰</h3>
                    <p style="color: #666; margin-top: 1rem;">평균 평점: 4.8 / 5.0 (128개 리뷰)</p>
                    <p style="margin-top: 2rem; color: #999;">리뷰 기능은 준비 중입니다.</p>
                </div>

                <div id="tab-qa" class="tab-content">
                    <h3>❓ 상품 Q&A</h3>
                    <p style="margin-top: 2rem; color: #999;">Q&A 기능은 준비 중입니다.</p>
                </div>

                <div id="tab-delivery" class="tab-content">
                    <h3>🚚 배송 정보</h3>
                    <ul style="line-height: 2; margin-top: 1rem;">
                        <li>• 배송비: 무료배송</li>
                        <li>• 배송기간: 주문 후 2-3일 소요</li>
                        <li>• 교환/반품: 수령 후 7일 이내 가능</li>
                        <li>• 반품비용: 왕복 배송비 고객 부담</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <div id="toast" class="toast">
        <span class="toast-icon">✓</span>
        <div class="toast-message" id="toastMessage"></div>
        <button class="toast-close" onclick="hideToast()" style="background: none; border: none; cursor: pointer;">✕</button>
    </div>

    <script>
        // 더미 상품 데이터
        const dummyProducts = {
            1: { goods_id: 1, goods_name_kr: '런어웨이 메달', goods_name_en: 'Runaway Medal', goods_description: '완주 기념 금속 메달로, 대회의 감동을 영원히 간직하세요. 고급 금속 재질에 정교한 각인이 특징입니다.', goods_price: 15000, goods_stock: 100, goods_category: '기념품', goods_image: '🏅' },
            2: { goods_id: 2, goods_name_kr: '런어웨이 티셔츠', goods_name_en: 'Runaway T-Shirt', goods_description: '공식 대회 티셔츠입니다. 면 100% 소재로 착용감이 뛰어나며, 흡습속건 기능이 있어 러닝 시 쾌적합니다.', goods_price: 35000, goods_stock: 50, goods_category: '의류', goods_image: '👕' },
            3: { goods_id: 3, goods_name_kr: '러닝 코스 지도', goods_name_en: 'Running Course Map', goods_description: '대회 공식 코스를 상세하게 표시한 지도입니다. 방수 코팅 처리되어 있어 야외에서도 사용 가능합니다.', goods_price: 8000, goods_stock: 200, goods_category: '기념품', goods_image: '🗺️' },
            4: { goods_id: 4, goods_name_kr: '스포츠 텀블러', goods_name_en: 'Sports Tumbler', goods_description: '보온·보냉 기능이 뛰어난 스테인리스 텀블러입니다. 500ml 용량으로 러닝 중 수분 보충에 최적입니다.', goods_price: 25000, goods_stock: 80, goods_category: '액세서리', goods_image: '☕' },
            5: { goods_id: 5, goods_name_kr: '러닝 모자', goods_name_en: 'Running Cap', goods_description: '통풍 메쉬 소재의 러닝 전용 캡입니다. 자외선 차단 기능과 땀 흡수 기능이 있어 여름철 러닝에 적합합니다.', goods_price: 18000, goods_stock: 60, goods_category: '의류', goods_image: '🧢' },
            6: { goods_id: 6, goods_name_kr: '스포츠 백팩', goods_name_en: 'Sports Backpack', goods_description: '러닝용 경량 백팩입니다. 방수 기능과 다양한 수납공간이 있어 실용적입니다. 15L 용량.', goods_price: 55000, goods_stock: 30, goods_category: '가방', goods_image: '🎒' },
            7: { goods_id: 7, goods_name_kr: '손목밴드', goods_name_en: 'Wrist Band', goods_description: '땀 흡수력이 뛰어난 손목밴드 2개 세트입니다. 신축성 좋은 면 소재로 편안한 착용감을 제공합니다.', goods_price: 12000, goods_stock: 150, goods_category: '액세서리', goods_image: '⌚' },
            8: { goods_id: 8, goods_name_kr: '에너지바 세트', goods_name_en: 'Energy Bar Set', goods_description: '러닝 중 빠른 에너지 보충을 위한 에너지바 10개 세트입니다. 천연 재료만 사용하여 건강합니다.', goods_price: 18000, goods_stock: 100, goods_category: '기념품', goods_image: '🍫' }
        };

        let currentProduct = null;
        let currentQuantity = 1;

        // 페이지 로드 시 상품 정보 표시
        document.addEventListener('DOMContentLoaded', function() {
            const goodsId = getGoodsIdFromURL();
            loadProduct(goodsId);
        });

        function getGoodsIdFromURL() {
            const path = window.location.pathname;
            const match = path.match(/\/goods\/view\/(\d+)/);
            return match ? parseInt(match[1]) : 1;
        }

        async function loadProduct(goodsId) {
            try {
                // API 시도
                const response = await fetch('${pageContext.request.contextPath}/goods/' + goodsId);
                if (response.ok) {
                    currentProduct = await response.json();
                } else {
                    throw new Error('API 실패');
                }
            } catch (error) {
                // 더미 데이터 사용
                console.log('더미 데이터 사용');
                currentProduct = dummyProducts[goodsId] || dummyProducts[1];
            }
            
            displayProduct(currentProduct);
        }

        function displayProduct(product) {
            // 기본 정보
            document.getElementById('breadcrumbName').textContent = product.goods_name_kr;
            document.getElementById('productCategory').textContent = product.goods_category;
            document.getElementById('productNameKr').textContent = product.goods_name_kr;
            document.getElementById('productNameEn').textContent = product.goods_name_en;
            document.getElementById('productDescription').textContent = product.goods_description;
            document.getElementById('productPrice').textContent = product.goods_price.toLocaleString() + '원';
            document.getElementById('stockCount').textContent = '재고: ' + product.goods_stock + '개';
            
            // 재고 상태
            const stockStatus = document.getElementById('stockStatus');
            if (product.goods_stock > 50) {
                stockStatus.textContent = '재고 충분';
                stockStatus.className = 'stock-status available';
            } else if (product.goods_stock > 10) {
                stockStatus.textContent = '재고 부족';
                stockStatus.className = 'stock-status low';
            } else {
                stockStatus.textContent = '품절 임박';
                stockStatus.className = 'stock-status low';
            }
            
            // 이미지
            const emoji = product.goods_image || '🎁';
            document.getElementById('mainImage').textContent = emoji;
            document.getElementById('detailImage').textContent = emoji;
            
            // 상세 설명
            document.getElementById('detailDescription').textContent = product.goods_description;
            
            // 특징 목록 (카테고리별로 다르게)
            const features = getProductFeatures(product.goods_category);
            const featureList = document.getElementById('featureList');
            featureList.innerHTML = features.map(f => 
                `<li class="feature-item"><span class="feature-icon">✓</span> ${f}</li>`
            ).join('');
            
            updateTotalPrice();
        }

        function getProductFeatures(category) {
            const features = {
                '기념품': ['고품질 소재 사용', '친환경 패키징', '무료 배송', '1년 품질 보증'],
                '의류': ['면 100% 소재', '흡습속건 기능', '신축성 우수', '세탁기 사용 가능'],
                '액세서리': ['내구성 우수', '가볍고 휴대 편리', '방수 기능', '다양한 색상'],
                '가방': ['방수 소재', '다수 수납공간', '튼튼한 지퍼', '인체공학적 디자인']
            };
            return features[category] || features['기념품'];
        }

        function changeImage(element, emoji) {
            document.querySelectorAll('.thumbnail').forEach(t => t.classList.remove('active'));
            element.classList.add('active');
            document.getElementById('mainImage').textContent = emoji;
        }

        function increaseQuantity() {
            const input = document.getElementById('quantity');
            const max = currentProduct.goods_stock;
            if (currentQuantity < max) {
                currentQuantity++;
                input.value = currentQuantity;
                updateTotalPrice();
            } else {
                showToast('재고가 부족합니다', 'error');
            }
        }

        function decreaseQuantity() {
            const input = document.getElementById('quantity');
            if (currentQuantity > 1) {
                currentQuantity--;
                input.value = currentQuantity;
                updateTotalPrice();
            }
        }

        function updateTotalPrice() {
            const total = currentProduct.goods_price * currentQuantity;
            document.getElementById('totalPrice').textContent = total.toLocaleString() + '원';
        }

        function switchTab(tabName) {
            // 버튼 활성화
            document.querySelectorAll('.tab-button').forEach(btn => btn.classList.remove('active'));
            event.target.classList.add('active');
            
            // 탭 내용 표시
            document.querySelectorAll('.tab-content').forEach(content => content.classList.remove('active'));
            document.getElementById('tab-' + tabName).classList.add('active');
        }

        async function addToCart() {
            <c:choose>
                <c:when test="${empty sessionScope.member}">
                    showToast('로그인이 필요합니다', 'error');
                    setTimeout(() => {
                        window.location.href = '${pageContext.request.contextPath}/member/login';
                    }, 1000);
                    return;
                </c:when>
            </c:choose>

            if (currentQuantity > currentProduct.goods_stock) {
                showToast('재고가 부족합니다', 'error');
                return;
            }

            try {
                const response = await fetch('${pageContext.request.contextPath}/cart/add', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({
                        goods_id: currentProduct.goods_id,
                        cart_quantity: currentQuantity
                    })
                });

                const result = await response.json();
                
                if (response.ok) {
                    showToast(`장바구니에 ${currentQuantity}개가 추가되었습니다! 🎉`, 'success');
                    setTimeout(() => {
                        if (confirm('장바구니로 이동하시겠습니까?')) {
                            window.location.href = '${pageContext.request.contextPath}/cart/list';
                        }
                    }, 1000);
                } else {
                    showToast(result.message || '장바구니 추가에 실패했습니다', 'error');
                }
            } catch (error) {
                console.error('Error:', error);
                showToast('오류가 발생했습니다', 'error');
            }
        }

        function buyNow() {
            <c:choose>
                <c:when test="${empty sessionScope.member}">
                    showToast('로그인이 필요합니다', 'error');
                    setTimeout(() => {
                        window.location.href = '${pageContext.request.contextPath}/member/login';
                    }, 1000);
                    return;
                </c:when>
                <c:otherwise>
                    if (currentQuantity > currentProduct.goods_stock) {
                        showToast('재고가 부족합니다', 'error');
                        return;
                    }
                    
                    showToast('결제 페이지로 이동합니다', 'success');
                    setTimeout(() => {
                        // 결제 페이지가 있다면 이동
                        // window.location.href = `${pageContext.request.contextPath}/payment/checkout?goods_id=${currentProduct.goods_id}&quantity=${currentQuantity}`;
                        alert('결제 기능은 준비 중입니다.');
                    }, 1000);
                </c:otherwise>
            </c:choose>
        }

        function showToast(message, type = 'success') {
            const toast = document.getElementById('toast');
            const toastMessage = document.getElementById('toastMessage');
            const toastIcon = toast.querySelector('.toast-icon');
            
            toastMessage.textContent = message;
            toast.className = 'toast ' + type;
            
            if (type === 'success') {
                toastIcon.textContent = '✓';
            } else if (type === 'error') {
                toastIcon.textContent = '✕';
            }
            
            setTimeout(() => {
                toast.classList.add('show');
            }, 100);
            
            setTimeout(() => {
                hideToast();
            }, 3000);
        }

        function hideToast() {
            document.getElementById('toast').classList.remove('show');
        }