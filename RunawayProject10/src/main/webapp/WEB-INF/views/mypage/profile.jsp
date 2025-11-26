    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>회원정보 수정 - Runaway</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Noto Sans KR', sans-serif; background: #f8f9fa; }

        header { background: #fff; box-shadow: 0 2px 5px rgba(0,0,0,0.1); position: sticky; top: 0; z-index: 1000; }
        nav { max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center; padding: 1rem 2rem; }
        .logo { font-size: 1.8rem; font-weight: bold; color: #00a8ff; text-decoration: none; }

        .container { max-width: 1200px; margin: 0 auto; padding: 2rem; }
        .page-title { font-size: 2rem; color: #333; margin-bottom: 2rem; }

        .dashboard-grid { display: grid; grid-template-columns: 250px 1fr; gap: 2rem; }

        /* Sidebar */
        .sidebar { background: white; border-radius: 15px; padding: 2rem; box-shadow: 0 3px 15px rgba(0,0,0,0.1); height: fit-content; }
        .user-info { text-align: center; padding-bottom: 2rem; border-bottom: 2px solid #f0f0f0; margin-bottom: 2rem; }
        .user-avatar { width: 80px; height: 80px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 2rem; color: white; margin: 0 auto 1rem; }
        .user-name { font-size: 1.2rem; font-weight: bold; margin-bottom: 0.5rem; }
        .user-email { font-size: 0.9rem; color: #666; }

        .menu-list { list-style: none; }
        .menu-item { margin-bottom: 0.5rem; }
        .menu-item a { display: block; padding: 1rem; color: #666; text-decoration: none; border-radius: 10px; transition: all 0.3s; }
        .menu-item a:hover, .menu-item a.active { background: #e3f2fd; color: #00a8ff; }

        /* Profile Form */
        .profile-card { background: white; padding: 2rem; border-radius: 15px; box-shadow: 0 3px 15px rgba(0,0,0,0.1); }
        
        .form-section { margin-bottom: 2rem; padding-bottom: 2rem; border-bottom: 2px solid #f0f0f0; }
        .form-section:last-child { border-bottom: none; margin-bottom: 0; }
        .section-title { font-size: 1.3rem; font-weight: bold; margin-bottom: 1.5rem; color: #333; }

        .form-group { margin-bottom: 1.5rem; }
        .form-group label { display: block; margin-bottom: 0.5rem; color: #333; font-weight: 500; }
        .form-group input, .form-group select { width: 100%; padding: 1rem; border: 2px solid #e0e0e0; border-radius: 10px; font-size: 1rem; transition: border-color 0.3s; }
        .form-group input:focus, .form-group select:focus { outline: none; border-color: #00a8ff; }
        .form-group input:disabled { background: #f5f5f5; cursor: not-allowed; }

        .help-text { font-size: 0.85rem; color: #666; margin-top: 0.3rem; }
        .error-text { font-size: 0.85rem; color: #f44336; margin-top: 0.3rem; display: none; }
        .error-text.show { display: block; }

        .button-group { display: flex; gap: 1rem; justify-content: flex-end; }
        .btn { padding: 1rem 2rem; border: none; border-radius: 10px; font-size: 1rem; font-weight: 600; cursor: pointer; transition: all 0.3s; }
        .btn-primary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4); }
        .btn-secondary { background: white; color: #666; border: 2px solid #e0e0e0; }
        .btn-secondary:hover { background: #f5f5f5; }
        .btn-danger { background: #ff6b6b; color: white; }
        .btn-danger:hover { background: #ff5252; }

        .alert { padding: 1rem 1.5rem; border-radius: 10px; margin-bottom: 1.5rem; display: none; }
        .alert.show { display: block; }
        .alert-success { background: #e8f5e9; color: #4caf50; border-left: 4px solid #4caf50; }
        .alert-error { background: #ffebee; color: #f44336; border-left: 4px solid #f44336; }

        @media (max-width: 968px) {
            .dashboard-grid { grid-template-columns: 1fr; }
            .sidebar { margin-bottom: 2rem; }
        }
    </style>
</head>
<body>
    <header>
        <nav>
            <a href="${pageContext.request.contextPath}/" class="logo">Runaway</a>
            <a href="${pageContext.request.contextPath}/member/logout" class="btn btn-secondary">로그아웃</a>
        </nav>
    </header>

    <div class="container">
        <h1 class="page-title">마이페이지</h1>

        <div class="dashboard-grid">
            <!-- Sidebar -->
            <aside class="sidebar">
                <div class="user-info">
                    <div class="user-avatar">
                        ${sessionScope.member.member_name.substring(0,1)}
                    </div>
                    <div class="user-name">${sessionScope.member.member_name}님</div>
                    <div class="user-email">${sessionScope.member.member_email}</div>
                </div>

                <ul class="menu-list">
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/mypage/dashboard">
                            📊 대시보드
                        </a>
                    </li>
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/mypage/reservations">
                            📅 예약 내역
                        </a>
                    </li>
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/mypage/orders">
                            🛍️ 주문 내역
                        </a>
                    </li>
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/mypage/profile" class="active">
                            ⚙️ 회원정보 수정
                        </a>
                    </li>
                    <li class="menu-item">
                        <a href="${pageContext.request.contextPath}/cart/list">
                            🛒 장바구니
                        </a>
                    </li>
                </ul>
            </aside>

            <!-- Profile Form -->
            <main>
                <div class="profile-card">
                    <div id="alertBox" class="alert"></div>

                    <form id="profileForm">
                        <!-- 기본 정보 -->
                        <div class="form-section">
                            <h2 class="section-title">기본 정보</h2>

                            <div class="form-group">
                                <label>이메일</label>
                                <input type="email" value="${sessionScope.member.member_email}" disabled>
                                <span class="help-text">이메일은 변경할 수 없습니다</span>
                            </div>

                            <div class="form-group">
                                <label>이름</label>
                                <input type="text" id="member_name" name="member_name" value="${sessionScope.member.member_name}" required>
                            </div>

                            <div class="form-group">
                                <label>전화번호</label>
                                <input type="tel" id="member_phone" name="member_phone" value="${sessionScope.member.member_phone}" placeholder="01012345678">
                            </div>

                            <div class="form-group">
                                <label>생년월일</label>
                                <input type="date" id="member_birth" name="member_birth" value="${sessionScope.member.member_birth}">
                            </div>

                            <div class="form-group">
                                <label>성별</label>
                                <select id="member_gender" name="member_gender">
                                    <option value="">선택하세요</option>
                                    <option value="남성" ${sessionScope.member.member_gender == '남성' ? 'selected' : ''}>남성</option>
                                    <option value="여성" ${sessionScope.member.member_gender == '여성' ? 'selected' : ''}>여성</option>
                                    <option value="기타" ${sessionScope.member.member_gender == '기타' ? 'selected' : ''}>기타</option>
                                </select>
                            </div>

                            <div class="form-group">
                                <label>주소</label>
                                <input type="text" id="member_addr" name="member_addr" value="${sessionScope.member.member_addr}" placeholder="부산광역시">
                            </div>
                        </div>

                        <!-- 비밀번호 변경 -->
                        <div class="form-section">
                            <h2 class="section-title">비밀번호 변경</h2>
                            <p style="color: #666; margin-bottom: 1rem;">비밀번호를 변경하지 않으려면 빈칸으로 두세요</p>

                            <div class="form-group">
                                <label>현재 비밀번호</label>
                                <input type="password" id="current_password" name="current_password" placeholder="현재 비밀번호">
                            </div>

                            <div class="form-group">
                                <label>새 비밀번호</label>
                                <input type="password" id="new_password" name="new_password" placeholder="새 비밀번호 (4자 이상)">
                                <span class="error-text" id="passwordError">비밀번호는 4자 이상이어야 합니다</span>
                            </div>

                            <div class="form-group">
                                <label>새 비밀번호 확인</label>
                                <input type="password" id="new_password_confirm" name="new_password_confirm" placeholder="새 비밀번호 확인">
                                <span class="error-text" id="passwordConfirmError">비밀번호가 일치하지 않습니다</span>
                            </div>
                        </div>

                        <!-- 버튼 -->
                        <div class="button-group">
                            <button type="button" class="btn btn-secondary" onclick="location.href='${pageContext.request.contextPath}/mypage/dashboard'">
                                취소
                            </button>
                            <button type="submit" class="btn btn-primary" id="submitBtn">
                                저장하기
                            </button>
                        </div>
                    </form>
                </div>
            </main>
        </div>
    </div>

    <script>
        // 비밀번호 검증
        document.getElementById('new_password').addEventListener('input', function() {
            const password = this.value;
            const error = document.getElementById('passwordError');

            if (password.length > 0 && password.length < 4) {
                error.classList.add('show');
            } else {
                error.classList.remove('show');
            }
        });

        document.getElementById('new_password_confirm').addEventListener('input', function() {
            const password = document.getElementById('new_password').value;
            const confirm = this.value;
            const error = document.getElementById('passwordConfirmError');

            if (confirm.length > 0 && password !== confirm) {
                error.classList.add('show');
            } else {
                error.classList.remove('show');
            }
        });

        // 폼 제출
        document.getElementById('profileForm').addEventListener('submit', async function(e) {
            e.preventDefault();

            const currentPassword = document.getElementById('current_password').value;
            const newPassword = document.getElementById('new_password').value;
            const newPasswordConfirm = document.getElementById('new_password_confirm').value;

            // 비밀번호 변경 검증
            if (newPassword || currentPassword) {
                if (!currentPassword) {
                    showAlert('현재 비밀번호를 입력해주세요', 'error');
                    return;
                }
                if (newPassword.length < 4) {
                    showAlert('새 비밀번호는 4자 이상이어야 합니다', 'error');
                    return;
                }
                if (newPassword !== newPasswordConfirm) {
                    showAlert('새 비밀번호가 일치하지 않습니다', 'error');
                    return;
                }
            }

            const formData = {
                member_name: document.getElementById('member_name').value,
                member_phone: document.getElementById('member_phone').value,
                member_birth: document.getElementById('member_birth').value,
                member_gender: document.getElementById('member_gender').value,
                member_addr: document.getElementById('member_addr').value,
                current_password: currentPassword,
                new_password: newPassword
            };

            console.log('========== 회원정보 수정 요청 ==========');
            console.log(formData);

            try {
                const response = await fetch('${pageContext.request.contextPath}/mypage/update', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    },
                    body: JSON.stringify(formData)
                });

                const result = await response.json();
                console.log('서버 응답:', result);

                if (result.success) {
                    showAlert('회원정보가 수정되었습니다', 'success');
                    
                    // 비밀번호 필드 초기화
                    document.getElementById('current_password').value = '';
                    document.getElementById('new_password').value = '';
                    document.getElementById('new_password_confirm').value = '';

                    // 2초 후 대시보드로 이동
                    setTimeout(() => {
                        location.href = '${pageContext.request.contextPath}/mypage/dashboard';
                    }, 2000);
                } else {
                    showAlert(result.message || '회원정보 수정에 실패했습니다', 'error');
                }
            } catch (error) {
                console.error('Error:', error);
                showAlert('서버 오류가 발생했습니다', 'error');
            }
        });

        function showAlert(message, type) {
            const alertBox = document.getElementById('alertBox');
            alertBox.textContent = message;
            alertBox.className = 'alert alert-' + type + ' show';

            // 3초 후 자동 숨김
            setTimeout(() => {
                alertBox.classList.remove('show');
            }, 3000);
        }
    </script>
</body>
</html>

    
