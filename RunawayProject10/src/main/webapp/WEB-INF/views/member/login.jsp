    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>로그인 - Runaway</title>
<style>
* { margin: 0; padding: 0; box-sizing: border-box; }
body { font-family: 'Noto Sans KR', sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 2rem; }

.login-container { background: white; border-radius: 20px; box-shadow: 0 20px 60px rgba(0,0,0,0.3); max-width: 450px; width: 100%; padding: 3rem; animation: slideUp 0.5s ease-out; }
@keyframes slideUp { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }

.logo { text-align: center; margin-bottom: 3rem; }
.logo h1 { font-size: 3rem; color: #667eea; margin-bottom: 0.5rem; }
.logo p { color: #666; font-size: 1rem; }

.form-group { margin-bottom: 1.5rem; }
.form-group label { display: block; margin-bottom: 0.5rem; color: #333; font-weight: 500; }
.form-group input { width: 100%; padding: 15px 18px; border: 2px solid #e0e0e0; border-radius: 10px; font-size: 1rem; transition: all 0.3s; }
.form-group input:focus { outline: none; border-color: #667eea; box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1); }

.btn-login { width: 100%; padding: 16px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; border: none; border-radius: 10px; font-size: 1.1rem; font-weight: 600; cursor: pointer; transition: all 0.3s; margin-top: 10px; }
.btn-login:hover { transform: translateY(-2px); box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4); }
.btn-login:active { transform: translateY(0); }
.btn-login:disabled { opacity: 0.5; cursor: not-allowed; }

.join-link { text-align: center; margin-top: 20px; color: #666; }
.join-link a { color: #667eea; text-decoration: none; font-weight: 600; margin-left: 5px; }
.join-link a:hover { text-decoration: underline; }

.toast { position: fixed; top: 20px; right: 20px; background: white; padding: 16px 24px; border-radius: 10px; box-shadow: 0 10px 30px rgba(0,0,0,0.3); display: none; align-items: center; gap: 12px; z-index: 10000; animation: slideIn 0.3s ease-out; }
@keyframes slideIn { from { opacity: 0; transform: translateX(100px); } to { opacity: 1; transform: translateX(0); } }
.toast.show { display: flex; }
.toast.success { border-left: 4px solid #4caf50; }
.toast.error { border-left: 4px solid #ff6b6b; }
.toast-icon { font-size: 1.5rem; }
.toast-message { flex: 1; font-weight: 500; }
.toast-close { background: none; border: none; font-size: 1.2rem; cursor: pointer; color: #999; }

.loading { display: none; text-align: center; padding: 20px; }
.loading.show { display: block; }
.spinner { border: 4px solid #f3f3f3; border-top: 4px solid #667eea; border-radius: 50%; width: 40px; height: 40px; animation: spin 1s linear infinite; margin: 0 auto; }
@keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
</style>
</head>
<body>
    <div class="toast" id="toast">
        <span class="toast-icon" id="toastIcon">✓</span>
        <span class="toast-message" id="toastMessage">메시지</span>
        <button class="toast-close" onclick="hideToast()">×</button>
    </div>

    <div class="login-container">
        <div class="logo">
            <h1>🎪 Runaway</h1>
            <p>러닝을 즐기는 당신을 위한 공간</p>
        </div>

        <form id="loginForm">
            <div class="form-group">
                <label>이메일</label>
                <input type="email" id="member_email" name="member_email" placeholder="example@email.com" required autofocus>
            </div>

            <div class="form-group">
                <label>비밀번호</label>
                <input type="password" id="member_pass" name="member_pass" placeholder="비밀번호 입력" required>
            </div>

            <div class="loading" id="loading">
                <div class="spinner"></div>
                <p style="margin-top: 10px; color: #666;">로그인 중...</p>
            </div>

            <button type="submit" class="btn-login" id="loginBtn">로그인</button>
        </form>

        <div class="join-link">
            계정이 없으신가요?
            <a href="${pageContext.request.contextPath}/member/register">회원가입</a>
        </div>
    </div>

    <script>
        console.log('========== 로그인 페이지 로드 ==========');
        
        document.getElementById('loginForm').addEventListener('submit', async function(e) {
            e.preventDefault();

            const email = document.getElementById('member_email').value.trim();
            const pass = document.getElementById('member_pass').value;

            if (!email) {
                showToast('이메일을 입력해주세요.', 'error');
                return;
            }

            if (!pass) {
                showToast('비밀번호를 입력해주세요.', 'error');
                return;
            }

            showLoading(true);

            const loginData = {
                member_email: email,
                member_pass: pass
            };

            console.log('========== 로그인 요청 ==========');
            console.log('로그인 데이터:', loginData);

            try {
                const response = await fetch('${pageContext.request.contextPath}/member/login', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    },
                    body: JSON.stringify(loginData)
                });

                console.log('응답 상태:', response.status);

                const result = await response.json();
                console.log('서버 응답:', result);

                showLoading(false);

                if (result.success) {
                    showToast('로그인 성공! 환영합니다!', 'success');
                    
                    setTimeout(() => {
                        const redirectUrl = '${param.redirect}' || '${pageContext.request.contextPath}/';
                        window.location.href = redirectUrl;
                    }, 1000);
                } else {
                    showToast(result.message || '이메일 또는 비밀번호가 일치하지 않습니다.', 'error');
                }

            } catch (error) {
                console.error('로그인 에러:', error);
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
            const loginBtn = document.getElementById('loginBtn');

            if (show) {
                loading.classList.add('show');
                loginBtn.disabled = true;
                loginBtn.style.opacity = '0.5';
            } else {
                loading.classList.remove('show');
                loginBtn.disabled = false;
                loginBtn.style.opacity = '1';
            }
        }
    </script>
</body>
</html>

    
