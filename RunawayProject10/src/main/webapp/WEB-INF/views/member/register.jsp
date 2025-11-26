    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>회원가입 - Runaway</title>
<style>
* { margin: 0; padding: 0; box-sizing: border-box; }
body { font-family: 'Noto Sans KR', sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 2rem; }

.register-container { background: white; border-radius: 20px; box-shadow: 0 20px 60px rgba(0,0,0,0.3); max-width: 500px; width: 100%; padding: 3rem; animation: slideUp 0.5s ease-out; }
@keyframes slideUp { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }

.logo { text-align: center; margin-bottom: 2rem; }
.logo h1 { font-size: 2.5rem; color: #667eea; margin-bottom: 0.5rem; }
.logo p { color: #666; font-size: 0.9rem; }

.form-group { margin-bottom: 1.5rem; }
.form-group label { display: block; margin-bottom: 0.5rem; color: #333; font-weight: 500; }
.form-group label .required { color: #f44336; }
.form-group input, .form-group select { width: 100%; padding: 1rem; border: 2px solid #e0e0e0; border-radius: 10px; font-size: 1rem; transition: border-color 0.3s; }
.form-group input:focus, .form-group select:focus { outline: none; border-color: #667eea; box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1); }

.help-text { font-size: 0.85rem; color: #666; margin-top: 0.3rem; }
.error-text { font-size: 0.85rem; color: #f44336; margin-top: 0.3rem; display: none; }
.error-text.show { display: block; }
.success-text { font-size: 0.85rem; color: #4caf50; margin-top: 0.3rem; display: none; }
.success-text.show { display: block; }

.btn { padding: 1rem; border: none; border-radius: 10px; font-size: 1rem; font-weight: 600; cursor: pointer; transition: all 0.3s; }
.btn-primary { width: 100%; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; margin-top: 1rem; }
.btn-primary:hover:not(:disabled) { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4); }
.btn-primary:disabled { opacity: 0.5; cursor: not-allowed; }

.login-link { text-align: center; margin-top: 1.5rem; color: #666; }
.login-link a { color: #667eea; text-decoration: none; font-weight: 600; margin-left: 5px; }
.login-link a:hover { text-decoration: underline; }

.loading { display: none; text-align: center; padding: 1rem; }
.loading.show { display: block; }
.spinner { border: 4px solid #f3f3f3; border-top: 4px solid #667eea; border-radius: 50%; width: 40px; height: 40px; animation: spin 1s linear infinite; margin: 0 auto; }
@keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }

.toast { position: fixed; top: 20px; right: 20px; background: white; padding: 16px 24px; border-radius: 10px; box-shadow: 0 10px 30px rgba(0,0,0,0.3); display: none; align-items: center; gap: 12px; z-index: 10000; animation: slideIn 0.3s ease-out; }
@keyframes slideIn { from { opacity: 0; transform: translateX(100px); } to { opacity: 1; transform: translateX(0); } }
.toast.show { display: flex; }
.toast.success { border-left: 4px solid #4caf50; }
.toast.error { border-left: 4px solid #ff6b6b; }
.toast-icon { font-size: 1.5rem; }
.toast-message { flex: 1; font-weight: 500; }
.toast-close { background: none; border: none; font-size: 1.2rem; cursor: pointer; color: #999; }
</style>
</head>
<body>
    <div class="toast" id="toast">
        <span class="toast-icon" id="toastIcon">✓</span>
        <span class="toast-message" id="toastMessage">메시지</span>
        <button class="toast-close" onclick="hideToast()">×</button>
    </div>

    <div class="register-container">
        <div class="logo">
            <h1>🎪 Runaway</h1>
            <p>회원가입</p>
        </div>

        <form id="registerForm">
            <div class="form-group">
                <label>이메일 <span class="required">*</span></label>
                <input type="email" id="member_email" name="member_email" placeholder="example@email.com" required>
                <span class="help-text">회원가입 후 이메일 변경이 불가능합니다</span>
            </div>

            <div class="form-group">
                <label>비밀번호 <span class="required">*</span></label>
                <input type="password" id="member_pass" name="member_pass" placeholder="4자 이상 입력" required>
                <span class="help-text">비밀번호는 4자 이상 입력해주세요</span>
                <span class="error-text" id="passwordError">비밀번호는 4자 이상이어야 합니다</span>
            </div>

            <div class="form-group">
                <label>비밀번호 확인 <span class="required">*</span></label>
                <input type="password" id="member_pass_confirm" placeholder="비밀번호 재입력" required>
                <span class="error-text" id="passwordConfirmError">비밀번호가 일치하지 않습니다</span>
                <span class="success-text" id="passwordConfirmSuccess">비밀번호가 일치합니다</span>
            </div>

            <div class="form-group">
                <label>이름 <span class="required">*</span></label>
                <input type="text" id="member_name" name="member_name" placeholder="홍길동" required>
            </div>

            <div class="form-group">
                <label>전화번호</label>
                <input type="tel" id="member_phone" name="member_phone" placeholder="01012345678">
            </div>

            <div class="form-group">
                <label>생년월일</label>
                <input type="date" id="member_birth" name="member_birth">
            </div>

            <div class="form-group">
                <label>성별</label>
                <select id="member_gender" name="member_gender">
                    <option value="">선택하세요</option>
                    <option value="남성">남성</option>
                    <option value="여성">여성</option>
                    <option value="기타">기타</option>
                </select>
            </div>

            <div class="form-group">
                <label>주소</label>
                <input type="text" id="member_addr" name="member_addr" placeholder="부산광역시">
            </div>

            <div class="loading" id="loading">
                <div class="spinner"></div>
                <p style="margin-top: 10px; color: #666;">처리 중...</p>
            </div>

            <button type="submit" class="btn btn-primary" id="submitBtn">가입하기</button>
        </form>

        <div class="login-link">
            이미 계정이 있으신가요?
            <a href="${pageContext.request.contextPath}/member/login">로그인</a>
        </div>
    </div>

    <script>
        console.log('========== 회원가입 페이지 로드 ==========');
        console.log('Context Path:', '${pageContext.request.contextPath}');

        // 비밀번호 검증
        document.getElementById('member_pass').addEventListener('input', function() {
            const password = this.value;
            const error = document.getElementById('passwordError');

            if (password.length > 0 && password.length < 4) {
                error.classList.add('show');
            } else {
                error.classList.remove('show');
            }
        });

        // 비밀번호 확인
        document.getElementById('member_pass_confirm').addEventListener('input', function() {
            const password = document.getElementById('member_pass').value;
            const confirm = this.value;
            const error = document.getElementById('passwordConfirmError');
            const success = document.getElementById('passwordConfirmSuccess');

            if (confirm.length > 0) {
                if (password === confirm) {
                    error.classList.remove('show');
                    success.classList.add('show');
                } else {
                    error.classList.add('show');
                    success.classList.remove('show');
                }
            }
        });

        // 폼 제출
        document.getElementById('registerForm').addEventListener('submit', async function(e) {
            e.preventDefault();

            const password = document.getElementById('member_pass').value;
            const passwordConfirm = document.getElementById('member_pass_confirm').value;

            // 유효성 검증
            if (password.length < 4) {
                showToast('비밀번호는 4자 이상이어야 합니다', 'error');
                return;
            }

            if (password !== passwordConfirm) {
                showToast('비밀번호가 일치하지 않습니다', 'error');
                return;
            }

            // 로딩 표시
            showLoading(true);

            const formData = {
                member_email: document.getElementById('member_email').value.trim(),
                member_pass: password,
                member_name: document.getElementById('member_name').value.trim(),
                member_phone: document.getElementById('member_phone').value.trim(),
                member_birth: document.getElementById('member_birth').value,
                member_gender: document.getElementById('member_gender').value,
                member_addr: document.getElementById('member_addr').value.trim()
            };

            console.log('========== 회원가입 요청 ==========');
            console.log('전송 데이터:', formData);

            try {
                const response = await fetch('${pageContext.request.contextPath}/member/register', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    },
                    body: JSON.stringify(formData)
                });

                console.log('응답 상태:', response.status);

                const result = await response.json();
                console.log('서버 응답:', result);

                showLoading(false);

                if (result.success) {
                    showToast('회원가입이 완료되었습니다!', 'success');
                    
                    // 2초 후 로그인 페이지로 이동
                    setTimeout(() => {
                        window.location.href = '${pageContext.request.contextPath}/member/login';
                    }, 2000);
                } else {
                    showToast(result.message || '회원가입에 실패했습니다', 'error');
                }

            } catch (error) {
                console.error('회원가입 에러:', error);
                showLoading(false);
                showToast('서버 오류가 발생했습니다. 다시 시도해주세요.', 'error');
            }
        });

        function showToast(message, type) {
            const toast = document.getElementById('toast');
            const icon = document.getElementById('toastIcon');
            const msg = document.getElementById('toastMessage');

            icon.textContent = type === 'success' ? '✓' : '⚠';
            msg.textContent = message;
            
            toast.className = 'toast ' + type + ' show';

            setTimeout(() => {
                toast.classList.remove('show');
            }, 4000);
        }

        function hideToast() {
            document.getElementById('toast').classList.remove('show');
        }

        function showLoading(show) {
            const loading = document.getElementById('loading');
            const submitBtn = document.getElementById('submitBtn');

            if (show) {
                loading.classList.add('show');
                submitBtn.disabled = true;
                submitBtn.style.opacity = '0.5';
            } else {
                loading.classList.remove('show');
                submitBtn.disabled = false;
                submitBtn.style.opacity = '1';
            }
        }
    </script>
</body>
</html>

    
