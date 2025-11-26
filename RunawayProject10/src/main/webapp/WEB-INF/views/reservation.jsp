<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>예약하기 - Runaway</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Noto Sans KR', sans-serif; background: #f8f9fa; color: #333; }
        
        header { background: #fff; box-shadow: 0 2px 5px rgba(0,0,0,0.1); position: sticky; top: 0; z-index: 1000; }
        nav { max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center; padding: 1rem 2rem; }
        .logo { font-size: 1.8rem; font-weight: bold; color: #00a8ff; text-decoration: none; }
        .nav-links { display: flex; list-style: none; gap: 2rem; }
        .nav-links a { text-decoration: none; color: #333; font-weight: 500; transition: color 0.3s; }
        .nav-links a:hover, .nav-links a.active { color: #00a8ff; }
        
        .btn { padding: 0.5rem 1.5rem; border: none; border-radius: 5px; cursor: pointer; font-weight: 500; text-decoration: none; display: inline-block; transition: all 0.3s; }
        .btn-primary { background: #00a8ff; color: white; }
        
        .container { max-width: 900px; margin: 3rem auto; padding: 0 2rem; }
        
        .page-header {
            text-align: center;
            padding: 3rem 2rem;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 20px;
            margin-bottom: 3rem;
        }
        
        .page-header h1 { font-size: 2.5rem; margin-bottom: 0.5rem; }
        .page-header p { font-size: 1.1rem; opacity: 0.9; }
        
        .reservation-form {
            background: white;
            border-radius: 20px;
            padding: 3rem;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        
        .form-section {
            margin-bottom: 3rem;
            padding-bottom: 3rem;
            border-bottom: 2px solid #f0f0f0;
        }
        
        .form-section:last-child { border-bottom: none; margin-bottom: 0; }
        
        .section-title {
            font-size: 1.5rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 2rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .section-number {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            width: 35px;
            height: 35px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }
        
        .form-group {
            margin-bottom: 2rem;
        }
        
        .form-label {
            display: block;
            font-weight: 600;
            margin-bottom: 0.8rem;
            color: #333;
        }
        
        .required { color: #ff6b6b; }
        
        .form-input {
            width: 100%;
            padding: 1rem;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 1rem;
            transition: all 0.3s;
        }
        
        .form-input:focus {
            outline: none;
            border-color: #00a8ff;
            box-shadow: 0 0 0 3px rgba(0, 168, 255, 0.1);
        }
        
        .time-slots {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 1rem;
        }
        
        .time-slot {
            padding: 1rem;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
            background: white;
        }
        
        .time-slot:hover {
            border-color: #00a8ff;
            background: #f0f8ff;
        }
        
        .time-slot.selected {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-color: transparent;
        }
        
        .time-slot.disabled {
            background: #f5f5f5;
            color: #ccc;
            cursor: not-allowed;
            border-color: #f0f0f0;
        }
        
        .time-slot.disabled:hover {
            background: #f5f5f5;
            border-color: #f0f0f0;
        }
        
        .course-options {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 1rem;
        }
        
        .course-option {
            padding: 2rem;
            border: 2px solid #e0e0e0;
            border-radius: 15px;
            cursor: pointer;
            transition: all 0.3s;
            text-align: center;
        }
        
        .course-option:hover {
            border-color: #00a8ff;
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .course-option.selected {
            border-color: #00a8ff;
            background: #f0f8ff;
        }
        
        .course-emoji { font-size: 3rem; margin-bottom: 1rem; }
        .course-name { font-weight: bold; font-size: 1.1rem; margin-bottom: 0.5rem; }
        .course-distance { color: #666; font-size: 0.9rem; }
        
        .summary-box {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem;
            border-radius: 15px;
            margin-bottom: 2rem;
        }
        
        .summary-title {
            font-size: 1.3rem;
            font-weight: bold;
            margin-bottom: 1.5rem;
        }
        
        .summary-item {
            display: flex;
            justify-content: space-between;
            padding: 0.8rem 0;
            border-bottom: 1px solid rgba(255,255,255,0.2);
        }
        
        .summary-item:last-child { border-bottom: none; }
        
        .submit-button {
            width: 100%;
            padding: 1.5rem;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1.2rem;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .submit-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.4);
        }
        
        .submit-button:disabled {
            background: #ccc;
            cursor: not-allowed;
            transform: none;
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
            .time-slots { grid-template-columns: repeat(3, 1fr); }
            .course-options { grid-template-columns: 1fr; }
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
                <li><a href="${pageContext.request.contextPath}/reservation" class="active">예약</a></li>
            </ul>
            <div>
                <c:choose>
                    <c:when test="${not empty sessionScope.member}">
                        <span style="color: #666; font-weight: 500;">${sessionScope.member.member_name}님</span>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/member/login" class="btn btn-primary">로그인</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </nav>
    </header>

    <div class="container">
        <div class="page-header">
            <h1>🏃‍♂️ 러닝 코스 예약</h1>
            <p>원하는 날짜와 시간을 선택하여 예약해보세요</p>
        </div>

        <div class="reservation-form">
            <!-- 1. 코스 선택 -->
            <div class="form-section">
                <h2 class="section-title">
                    <span class="section-number">1</span>
                    코스 선택
                </h2>
                <div class="course-options" id="courseOptions">
                    <div class="course-option" data-course="5km">
                        <div class="course-emoji">🏃</div>
                        <div class="course-name">5km 코스</div>
                        <div class="course-distance">초보자 추천</div>
                    </div>
                    <div class="course-option" data-course="10km">
                        <div class="course-emoji">🏃‍♀️</div>
                        <div class="course-name">10km 코스</div>
                        <div class="course-distance">중급자 추천</div>
                    </div>
                    <div class="course-option" data-course="half">
                        <div class="course-emoji">🏃‍♂️</div>
                        <div class="course-name">하프 코스</div>
                        <div class="course-distance">21km · 상급자</div>
                    </div>
                </div>
            </div>

            <!-- 2. 날짜 선택 -->
            <div class="form-section">
                <h2 class="section-title">
                    <span class="section-number">2</span>
                    날짜 선택
                </h2>
                <div class="form-group">
                    <label class="form-label">
                        이용 날짜 <span class="required">*</span>
                    </label>
                    <input type="date" 
                           class="form-input" 
                           id="reservationDate" 
                           min="" 
                           onchange="checkAvailability()">
                </div>
            </div>

            <!-- 3. 시간 선택 -->
            <div class="form-section">
                <h2 class="section-title">
                    <span class="section-number">3</span>
                    시간 선택
                </h2>
                <p style="color: #666; margin-bottom: 1rem; font-size: 0.9rem;">
                    원하시는 시간대를 선택해주세요 (회색은 예약 불가)
                </p>
                <div class="time-slots" id="timeSlots">
                    <!-- 시간대 버튼들 -->
                    <div class="time-slot" onclick="selectTime('09:00')" data-time="09:00">
                        <div style="font-size: 1.2rem; font-weight: bold;">09:00</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약가능</div>
                    </div>
                    <div class="time-slot" onclick="selectTime('09:30')" data-time="09:30">
                        <div style="font-size: 1.2rem; font-weight: bold;">09:30</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약가능</div>
                    </div>
                    <div class="time-slot disabled" data-time="10:00">
                        <div style="font-size: 1.2rem; font-weight: bold;">10:00</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약완료</div>
                    </div>
                    <div class="time-slot" onclick="selectTime('10:30')" data-time="10:30">
                        <div style="font-size: 1.2rem; font-weight: bold;">10:30</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약가능</div>
                    </div>
                    <div class="time-slot" onclick="selectTime('11:00')" data-time="11:00">
                        <div style="font-size: 1.2rem; font-weight: bold;">11:00</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약가능</div>
                    </div>
                    <div class="time-slot" onclick="selectTime('11:30')" data-time="11:30">
                        <div style="font-size: 1.2rem; font-weight: bold;">11:30</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약가능</div>
                    </div>
                    <div class="time-slot" onclick="selectTime('13:00')" data-time="13:00">
                        <div style="font-size: 1.2rem; font-weight: bold;">13:00</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약가능</div>
                    </div>
                    <div class="time-slot" onclick="selectTime('13:30')" data-time="13:30">
                        <div style="font-size: 1.2rem; font-weight: bold;">13:30</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약가능</div>
                    </div>
                    <div class="time-slot disabled" data-time="14:00">
                        <div style="font-size: 1.2rem; font-weight: bold;">14:00</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약완료</div>
                    </div>
                    <div class="time-slot" onclick="selectTime('14:30')" data-time="14:30">
                        <div style="font-size: 1.2rem; font-weight: bold;">14:30</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약가능</div>
                    </div>
                    <div class="time-slot" onclick="selectTime('15:00')" data-time="15:00">
                        <div style="font-size: 1.2rem; font-weight: bold;">15:00</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약가능</div>
                    </div>
                    <div class="time-slot" onclick="selectTime('15:30')" data-time="15:30">
                        <div style="font-size: 1.2rem; font-weight: bold;">15:30</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약가능</div>
                    </div>
                    <div class="time-slot disabled" data-time="16:00">
                        <div style="font-size: 1.2rem; font-weight: bold;">16:00</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약완료</div>
                    </div>
                    <div class="time-slot" onclick="selectTime('16:30')" data-time="16:30">
                        <div style="font-size: 1.2rem; font-weight: bold;">16:30</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약가능</div>
                    </div>
                    <div class="time-slot" onclick="selectTime('17:00')" data-time="17:00">
                        <div style="font-size: 1.2rem; font-weight: bold;">17:00</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">예약가능</div>
                    </div>
                </div>
            </div>

            <!-- 4. 예약자 정보 -->
            <div class="form-section">
                <h2 class="section-title">
                    <span class="section-number">4</span>
                    예약자 정보
                </h2>
                <div class="form-group">
                    <label class="form-label">
                        이름 <span class="required">*</span>
                    </label>
                    <input type="text" 
                           class="form-input" 
                           id="userName" 
                           placeholder="이름을 입력하세요"
                           value="${sessionScope.member.member_name}">
                </div>
                <div class="form-group">
                    <label class="form-label">
                        전화번호 <span class="required">*</span>
                    </label>
                    <input type="tel" 
                           class="form-input" 
                           id="userPhone" 
                           placeholder="010-1234-5678"
                           value="${sessionScope.member.member_phone}">
                </div>
                <div class="form-group">
                    <label class="form-label">
                        이메일 <span class="required">*</span>
                    </label>
                    <input type="email" 
                           class="form-input" 
                           id="userEmail" 
                           placeholder="example@email.com"
                           value="${sessionScope.member.member_email}">
                </div>
            </div>

            <!-- 예약 요약 -->
            <div class="summary-box" id="summaryBox" style="display: none;">
                <div class="summary-title">📋 예약 정보</div>
                <div class="summary-item">
                    <span>코스</span>
                    <span id="summaryCourse">-</span>
                </div>
                <div class="summary-item">
                    <span>날짜</span>
                    <span id="summaryDate">-</span>
                </div>
                <div class="summary-item">
                    <span>시간</span>
                    <span id="summaryTime">-</span>
                </div>
                <div class="summary-item">
                    <span>예약자</span>
                    <span id="summaryName">-</span>
                </div>
            </div>

            <!-- 제출 버튼 -->
            <button class="submit-button" onclick="submitReservation()" id="submitBtn" disabled>
                예약하기
            </button>
        </div>
    </div>

    <div id="toast" class="toast">
        <span class="toast-icon">✓</span>
        <div class="toast-message" id="toastMessage"></div>
        <button class="toast-close" onclick="hideToast()" style="background: none; border: none; cursor: pointer; color: #999;">✕</button>
    </div>

    <script>
        let reservationData = {
            course: null,
            date: null,
            time: null,
            userName: '',
            userPhone: '',
            userEmail: ''
        };

        // 시간대 배열
        const timeSlots = [
            '09:00', '09:30', '10:00', '10:30', '11:00',
            '11:30', '13:00', '13:30', '14:00', '14:30',
            '15:00', '15:30', '16:00', '16:30', '17:00'
        ];

        // 예약된 시간 (더미 데이터)
        const bookedSlots = ['09:00', '10:00', '14:00', '16:00'];

        // 페이지 로드 시 초기화
        document.addEventListener('DOMContentLoaded', function() {
            console.log('=== 예약 페이지 초기화 ===');
            initializeDatePicker();
            loadUserInfo();
            initializeCourseSelection();
            initializeTimeSlots();
        });

        // 코스 선택 이벤트 초기화
        function initializeCourseSelection() {
            const courseOptions = document.querySelectorAll('.course-option');
            courseOptions.forEach(option => {
                option.addEventListener('click', function() {
                    const course = this.getAttribute('data-course');
                    selectCourse(course, this);
                });
            });
            console.log('코스 선택 이벤트 등록 완료');
        }

        // 시간 슬롯 이벤트 초기화
        function initializeTimeSlots() {
            const timeSlots = document.querySelectorAll('.time-slot:not(.disabled)');
            timeSlots.forEach(slot => {
                slot.addEventListener('click', function() {
                    const time = this.getAttribute('data-time');
                    selectTime(time);
                });
            });
            console.log('시간 선택 이벤트 등록 완료');
        }

        // 날짜 선택기 초기화
        function initializeDatePicker() {
            const today = new Date();
            const dateInput = document.getElementById('reservationDate');
            
            // 오늘 날짜를 최소값으로 설정
            dateInput.min = today.toISOString().split('T')[0];
            
            // 기본값을 내일로 설정
            const tomorrow = new Date(today);
            tomorrow.setDate(tomorrow.getDate() + 1);
            dateInput.value = tomorrow.toISOString().split('T')[0];
            
            // 초기 날짜 설정
            reservationData.date = dateInput.value;
        }

        // 시간대 생성
        function generateTimeSlots() {
            const container = document.getElementById('timeSlots');
            container.innerHTML = timeSlots.map(time => {
                const isBooked = bookedSlots.includes(time);
                const className = isBooked ? 'time-slot disabled' : 'time-slot';
                const onclick = isBooked ? '' : `onclick="selectTime('${time}')"`;
                
                return `
                    <div class="${className}" ${onclick} data-time="${time}">
                        <div style="font-size: 1.2rem; font-weight: bold;">${time}</div>
                        <div style="font-size: 0.8rem; margin-top: 0.3rem;">
                            ${isBooked ? '예약완료' : '예약가능'}
                        </div>
                    </div>
                `;
            }).join('');
        }

        // 사용자 정보 로드
        function loadUserInfo() {
            <c:if test="${not empty sessionScope.member}">
                reservationData.userName = '${sessionScope.member.member_name}';
                reservationData.userPhone = '${sessionScope.member.member_phone}' || '';
                reservationData.userEmail = '${sessionScope.member.member_email}';
            </c:if>
        }

        // 코스 선택
        function selectCourse(course, element) {
            console.log('코스 선택:', course);
            
            // 모든 코스 옵션에서 selected 클래스 제거
            document.querySelectorAll('.course-option').forEach(option => {
                option.classList.remove('selected');
            });
            
            // 선택한 코스에 selected 클래스 추가
            if (element) {
                element.classList.add('selected');
            } else {
                const selectedOption = document.querySelector(`[data-course="${course}"]`);
                if (selectedOption) {
                    selectedOption.classList.add('selected');
                }
            }
            
            reservationData.course = course;
            console.log('예약 데이터:', reservationData);
            updateSummary();
            validateForm();
        }

        // 날짜 변경 확인
        function checkAvailability() {
            const dateInput = document.getElementById('reservationDate');
            reservationData.date = dateInput.value;
            
            // 시간대 초기화
            document.querySelectorAll('.time-slot').forEach(slot => {
                slot.classList.remove('selected');
            });
            reservationData.time = null;
            
            updateSummary();
            validateForm();
        }

        // 시간 선택
        function selectTime(time) {
            // 모든 시간 슬롯에서 selected 클래스 제거
            document.querySelectorAll('.time-slot:not(.disabled)').forEach(slot => {
                slot.classList.remove('selected');
            });
            
            // 클릭한 시간 슬롯에 selected 클래스 추가
            const clickedSlot = document.querySelector(`[data-time="${time}"]`);
            if (clickedSlot && !clickedSlot.classList.contains('disabled')) {
                clickedSlot.classList.add('selected');
            }
            
            reservationData.time = time;
            console.log('선택된 시간:', time);
            updateSummary();
            validateForm();
        }

        // 예약 요약 업데이트
        function updateSummary() {
            const summaryBox = document.getElementById('summaryBox');
            
            if (reservationData.course || reservationData.date || reservationData.time) {
                summaryBox.style.display = 'block';
                
                // 코스 이름 매핑
                const courseNames = {
                    '5km': '5km 코스 (초보자)',
                    '10km': '10km 코스 (중급자)',
                    'half': '하프 코스 (21km)'
                };
                
                document.getElementById('summaryCourse').textContent = 
                    reservationData.course ? courseNames[reservationData.course] : '-';
                
                document.getElementById('summaryDate').textContent = 
                    reservationData.date ? formatDate(reservationData.date) : '-';
                
                document.getElementById('summaryTime').textContent = 
                    reservationData.time || '-';
                
                const userName = document.getElementById('userName').value;
                document.getElementById('summaryName').textContent = userName || '-';
            }
        }

        // 날짜 포맷팅
        function formatDate(dateString) {
            const date = new Date(dateString);
            const days = ['일', '월', '화', '수', '목', '금', '토'];
            const year = date.getFullYear();
            const month = date.getMonth() + 1;
            const day = date.getDate();
            const dayOfWeek = days[date.getDay()];
            
            return `${year}년 ${month}월 ${day}일 (${dayOfWeek})`;
        }

        // 폼 유효성 검사
        function validateForm() {
            const userName = document.getElementById('userName').value.trim();
            const userPhone = document.getElementById('userPhone').value.trim();
            const userEmail = document.getElementById('userEmail').value.trim();
            
            const isValid = 
                reservationData.course &&
                reservationData.date &&
                reservationData.time &&
                userName &&
                userPhone &&
                userEmail;
            
            document.getElementById('submitBtn').disabled = !isValid;
        }

        // 입력 필드 변경 감지
        document.getElementById('userName').addEventListener('input', function() {
            updateSummary();
            validateForm();
        });

        document.getElementById('userPhone').addEventListener('input', validateForm);
        document.getElementById('userEmail').addEventListener('input', validateForm);

        // 예약 제출
        async function submitReservation() {
            console.log('=== 예약 제출 시작 ===');
            console.log('예약 데이터:', reservationData);
            
            // 로그인 체크
            <c:choose>
                <c:when test="${empty sessionScope.member}">
                    console.log('로그인 안됨');
                    showToast('로그인이 필요합니다', 'error');
                    setTimeout(() => {
                        window.location.href = '${pageContext.request.contextPath}/member/login?redirect=/reservation';
                    }, 1500);
                    return;
                </c:when>
                <c:otherwise>
                    console.log('로그인됨 - 회원: ${sessionScope.member.member_name}');
                </c:otherwise>
            </c:choose>

            // 데이터 수집
            reservationData.userName = document.getElementById('userName').value.trim();
            reservationData.userPhone = document.getElementById('userPhone').value.trim();
            reservationData.userEmail = document.getElementById('userEmail').value.trim();

            console.log('최종 예약 데이터:', reservationData);

            // 유효성 검사
            if (!reservationData.course) {
                showToast('코스를 선택해주세요', 'error');
                return;
            }
            if (!reservationData.date) {
                showToast('날짜를 선택해주세요', 'error');
                return;
            }
            if (!reservationData.time) {
                showToast('시간을 선택해주세요', 'error');
                return;
            }
            if (!reservationData.userName) {
                showToast('이름을 입력해주세요', 'error');
                return;
            }
            if (!reservationData.userPhone) {
                showToast('전화번호를 입력해주세요', 'error');
                return;
            }
            if (!reservationData.userEmail) {
                showToast('이메일을 입력해주세요', 'error');
                return;
            }

            // 코스 이름 매핑
            const courseNames = {
                '5km': '5km 코스',
                '10km': '10km 코스',
                'half': '하프 코스 (21km)'
            };

            // 날짜 포맷팅
            const dateObj = new Date(reservationData.date);
            const formattedDate = formatDate(reservationData.date);

            // 확인 메시지
            const confirmMessage = 
                `${formattedDate} ${reservationData.time}\n` +
                `${courseNames[reservationData.course]}\n\n` +
                `예약하시겠습니까?`;

            if (!confirm(confirmMessage)) {
                console.log('예약 취소됨');
                return;
            }

            // 버튼 비활성화
            const submitBtn = document.getElementById('submitBtn');
            const originalText = submitBtn.textContent;
            submitBtn.disabled = true;
            submitBtn.textContent = '예약 처리 중...';

            // 예약 처리 시뮬레이션
            setTimeout(() => {
                console.log('예약 완료!');
                showToast('✅ 예약이 완료되었습니다!', 'success');
                
                // 2초 후 페이지 새로고침 또는 다른 페이지로 이동
                setTimeout(() => {
                    const goToMypage = confirm('예약이 완료되었습니다!\n\n마이페이지에서 예약 내역을 확인하시겠습니까?');
                    if (goToMypage) {
                        alert('마이페이지는 준비 중입니다.\n페이지를 새로고침합니다.');
                        location.reload();
                    } else {
                        location.reload();
                    }
                }, 2000);
            }, 1500);

            // 실제 API 연결 시 사용할 코드 (주석 처리)
            /*
            try {
                const response = await fetch('${pageContext.request.contextPath}/reservation/create', {
                    method: 'POST',
                    headers: { 
                        'Content-Type': 'application/json',
                        'Accept': 'application/json'
                    },
                    body: JSON.stringify(reservationData)
                });

                console.log('API 응답 상태:', response.status);

                if (!response.ok) {
                    throw new Error('예약 실패');
                }

                const result = await response.json();
                console.log('API 응답:', result);

                showToast('예약이 완료되었습니다! 🎉', 'success');
                
                setTimeout(() => {
                    if (confirm('예약 내역을 확인하시겠습니까?')) {
                        window.location.href = '${pageContext.request.contextPath}/mypage/reservations';
                    } else {
                        location.reload();
                    }
                }, 1500);

            } catch (error) {
                console.error('예약 오류:', error);
                showToast('예약 중 오류가 발생했습니다', 'error');
                submitBtn.disabled = false;
                submitBtn.textContent = originalText;
            }
            */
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
    </script>
</body>
</html>