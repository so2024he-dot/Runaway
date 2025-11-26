<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>회원가입 - Runaway</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Noto Sans KR', sans-serif;
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	min-height: 100vh;
	padding: 2rem;
}

.register-container {
	background: white;
	border-radius: 20px;
	box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
	max-width: 600px;
	margin: 0 auto;
	padding: 3rem;
}

.logo {
	text-align: center;
	margin-bottom: 2rem;
}

.logo h1 {
	font-size: 2.5rem;
	color: #667eea;
	margin-bottom: 0.5rem;
}

.logo p {
	color: #666;
	font-size: 0.9rem;
}

.step-indicator {
	display: flex;
	justify-content: center;
	gap: 1rem;
	margin-bottom: 2rem;
}

.step {
	width: 40px;
	height: 40px;
	border-radius: 50%;
	background: #e0e0e0;
	display: flex;
	align-items: center;
	justify-content: center;
	font-weight: bold;
	color: #999;
}

.step.active {
	background: #667eea;
	color: white;
}

.step.completed {
	background: #4caf50;
	color: white;
}

.form-group {
	margin-bottom: 1.5rem;
}

.form-group label {
	display: block;
	margin-bottom: 0.5rem;
	color: #333;
	font-weight: 500;
}

.form-group label .required {
	color: #f44336;
}

.input-group {
	display: flex;
	gap: 0.5rem;
}

.form-group input, .form-group select {
	width: 100%;
	padding: 1rem;
	border: 2px solid #e0e0e0;
	border-radius: 10px;
	font-size: 1rem;
	transition: border-color 0.3s;
}

.form-group input:focus, .form-group select:focus {
	outline: none;
	border-color: #667eea;
}

.form-group input.error {
	border-color: #f44336;
}

.form-group input.success {
	border-color: #4caf50;
}

.help-text {
	font-size: 0.85rem;
	color: #666;
	margin-top: 0.3rem;
}

.error-text {
	font-size: 0.85rem;
	color: #f44336;
	margin-top: 0.3rem;
	display: none;
}

.error-text.show {
	display: block;
}

.success-text {
	font-size: 0.85rem;
	color: #4caf50;
	margin-top: 0.3rem;
	display: none;
}

.success-text.show {
	display: block;
}

.btn {
	padding: 1rem;
	border: none;
	border-radius: 10px;
	font-size: 1rem;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.3s;
}

.btn-check {
	background: white;
	color: #667eea;
	border: 2px solid #667eea;
	padding: 0.8rem 1.5rem;
	white-space: nowrap;
}

.btn-check:hover {
	background: #667eea;
	color: white;
}

.btn-primary {
	width: 100%;
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	color: white;
	margin-top: 1rem;
}

.btn-primary:hover:not(:disabled) {
	transform: translateY(-2px);
	box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
}

.btn-primary:disabled {
	opacity: 0.5;
	cursor: not-allowed;
}

.agreement-section {
	background: #f8f9fa;
	padding: 1.5rem;
	border-radius: 10px;
	margin-bottom: 1.5rem;
}

.agreement-item {
	display: flex;
	align-items: center;
	gap: 0.5rem;
	margin-bottom: 1rem;
	padding: 0.8rem;
	background: white;
	border-radius: 8px;
}

.agreement-item input[type="checkbox"] {
	width: 20px;
	height: 20px;
	cursor: pointer;
}

.agreement-item label {
	flex: 1;
	cursor: pointer;
	margin: 0;
}

.agreement-item .view-link {
	color: #667eea;
	text-decoration: none;
	font-size: 0.9rem;
}

.agreement-item .view-link:hover {
	text-decoration: underline;
}

.agreement-all {
	font-weight: bold;
	border-bottom: 2px solid #e0e0e0;
	padding-bottom: 1rem;
	margin-bottom: 1rem;
}

.back-link {
	text-align: center;
	margin-top: 1.5rem;
}

.back-link a {
	color: #667eea;
	text-decoration: none;
	font-size: 0.9rem;
}

.back-link a:hover {
	text-decoration: underline;
}

.password-strength {
	height: 4px;
	background: #e0e0e0;
	border-radius: 2px;
	margin-top: 0.5rem;
	overflow: hidden;
}

.password-strength-bar {
	height: 100%;
	width: 0;
	transition: all 0.3s;
}

.password-strength-bar.weak {
	width: 33%;
	background: #f44336;
}

.password-strength-bar.medium {
	width: 66%;
	background: #ff9800;
}

.password-strength-bar.strong {
	width: 100%;
	background: #4caf50;
}

@media ( max-width : 640px) {
	.register-container {
		padding: 2rem;
	}
	.input-group {
		flex-direction: column;
	}
}
</style>
</head>
<body>
	<div class="register-container">
		<div class="logo">
			<h1>🎪 Runaway</h1>
			<p>회원가입</p>
		</div>

		<div class="step-indicator">
			<div class="step active" id="step1">1</div>
			<div class="step" id="step2">2</div>
		</div>

		<!-- Step 1: 약관 동의 -->
		<div id="agreementStep">
			<div class="agreement-section">
				<div class="agreement-item agreement-all">
					<input type="checkbox" id="agreeAll"> 
					<label for="agreeAll">전체 동의</label>
				</div>

				<div class="agreement-item">
					<input type="checkbox" id="agreeService" class="required-agreement">
					<label for="agreeService"> 
						<span class="required">*</span> 이용약관 동의
					</label> 
					<a href="#" onclick="return false;" class="view-link">보기</a>
				</div>

				<div class="agreement-item">
					<input type="checkbox" id="agreePrivacy" class="required-agreement">
					<label for="agreePrivacy"> 
						<span class="required">*</span> 개인정보 처리방침 동의
					</label> 
					<a href="#" onclick="return false;" class="view-link">보기</a>
				</div>

				<div class="agreement-item">
					<input type="checkbox" id="agreeMarketing"> 
					<label for="agreeMarketing">(선택) 마케팅 정보 수신 동의</label>
				</div>
			</div>

			<button type="button" class="btn btn-primary" id="nextToRegister" disabled>다음</button>
		</div>

		<!-- Step 2: 회원정보 입력 -->
		<form id="registerForm" style="display: none;">
			<div class="form-group">
				<label for="member_email">이메일 <span class="required">*</span></label>
				<input type="email" id="member_email" name="member_email" placeholder="example@email.com" required>
				<span class="help-text">회원가입 후 이메일 변경이 불가능합니다</span>
			</div>

			<div class="form-group">
				<label for="member_pass">비밀번호 <span class="required">*</span></label>
				<input type="password" id="member_pass" name="member_pass" placeholder="8자 이상, 영문/숫자/특수문자 중 2가지 이상" required>
				<div class="password-strength">
					<div class="password-strength-bar" id="passwordStrength"></div>
				</div>
				<span class="help-text">영문, 숫자, 특수문자 중 2가지 이상 조합 (8자 이상)</span> 
				<span class="error-text" id="passwordError">비밀번호 조건을 충족하지 않습니다.</span>
			</div>

			<div class="form-group">
				<label for="member_pass_confirm">비밀번호 확인 <span class="required">*</span></label> 
				<input type="password" id="member_pass_confirm" name="member_pass_confirm" placeholder="비밀번호를 다시 입력하세요" required> 
				<span class="error-text" id="passwordConfirmError">비밀번호가 일치하지 않습니다.</span> 
				<span class="success-text" id="passwordConfirmSuccess">비밀번호가 일치합니다.</span>
			</div>

			<div class="form-group">
				<label for="member_name">이름 <span class="required">*</span></label>
				<input type="text" id="member_name" name="member_name" placeholder="이름을 입력하세요" required>
			</div>

			<div class="form-group">
				<label for="member_phone">전화번호 <span class="required">*</span></label>
				<input type="tel" id="member_phone" name="member_phone" placeholder="01012345678 (숫자만 입력)" required> 
				<span class="error-text" id="phoneError">올바른 전화번호 형식이 아닙니다.</span>
			</div>

			<div class="form-group">
				<label for="member_birth">생년월일 <span class="required">*</span></label>
				<input type="date" id="member_birth" name="member_birth" required>
			</div>

			<div class="form-group">
				<label for="member_gender">성별 <span class="required">*</span></label>
				<select id="member_gender" name="member_gender" required>
					<option value="">선택하세요</option>
					<option value="남성">남성</option>
					<option value="여성">여성</option>
					<option value="기타">기타</option>
				</select>
			</div>

			<div class="form-group">
				<label for="member_addr">주소</label> 
				<input type="text" id="member_addr" name="member_addr" placeholder="부산광역시">
			</div>

			<div style="display: flex; gap: 0.5rem;">
				<button type="button" class="btn btn-check" onclick="goBackToAgreement()" style="flex: 1;">이전</button>
				<button type="submit" class="btn btn-primary" style="flex: 2;" id="submitBtn" disabled>가입하기</button>
			</div>
		</form>

		<div class="back-link">
			<a href="${pageContext.request.contextPath}/member/login">← 로그인 페이지로</a>
		</div>
	</div>

	<script>
        // ========== 유틸리티 함수 ==========
        
        // 이메일 유효성 검사
        function validateEmail(email) {
            const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            return re.test(email);
        }

        // 비밀번호 유효성 검사
        function validatePassword(password) {
            if (password.length < 8) return false;
            
            let count = 0;
            if (/[a-zA-Z]/.test(password)) count++;
            if (/[0-9]/.test(password)) count++;
            if (/[^a-zA-Z0-9]/.test(password)) count++;
            
            return count >= 2;
        }

        // 비밀번호 강도 체크
        function checkPasswordStrength(password) {
            let strength = 0;
            
            if (password.length >= 8) strength++;
            if (/[a-z]/.test(password) && /[A-Z]/.test(password)) strength++;
            if (/[0-9]/.test(password)) strength++;
            if (/[^a-zA-Z0-9]/.test(password)) strength++;
            
            return Math.min(strength, 3);
        }

        // 폼 유효성 검사
        function validateForm() {
            const email = document.getElementById('member_email').value;
            const password = document.getElementById('member_pass').value;
            const passwordConfirm = document.getElementById('member_pass_confirm').value;
            const name = document.getElementById('member_name').value;
            const phone = document.getElementById('member_phone').value;
            const birth = document.getElementById('member_birth').value;
            const gender = document.getElementById('member_gender').value;

            const isValid = validateEmail(email) &&
                            validatePassword(password) &&
                            password === passwordConfirm &&
                            name.trim() !== '' &&
                            phone.length >= 10 &&
                            birth !== '' &&
                            gender !== '';

            document.getElementById('submitBtn').disabled = !isValid;
        }

        // ========== 약관 동의 관련 ==========
        
        document.getElementById('agreeAll').addEventListener('change', function() {
            const checkboxes = document.querySelectorAll('.agreement-item input[type="checkbox"]:not(#agreeAll)');
            checkboxes.forEach(cb => cb.checked = this.checked);
            checkRequiredAgreements();
        });

        document.querySelectorAll('.agreement-item input[type="checkbox"]:not(#agreeAll)').forEach(cb => {
            cb.addEventListener('change', checkRequiredAgreements);
        });

        function checkRequiredAgreements() {
            const requiredAgreements = document.querySelectorAll('.required-agreement');
            const allChecked = Array.from(requiredAgreements).every(cb => cb.checked);
            document.getElementById('nextToRegister').disabled = !allChecked;
        }

        document.getElementById('nextToRegister').addEventListener('click', function() {
            document.getElementById('agreementStep').style.display = 'none';
            document.getElementById('registerForm').style.display = 'block';
            document.getElementById('step1').classList.remove('active');
            document.getElementById('step1').classList.add('completed');
            document.getElementById('step2').classList.add('active');
        });

        function goBackToAgreement() {
            document.getElementById('agreementStep').style.display = 'block';
            document.getElementById('registerForm').style.display = 'none';
            document.getElementById('step1').classList.add('active');
            document.getElementById('step1').classList.remove('completed');
            document.getElementById('step2').classList.remove('active');
        }

        // ========== 비밀번호 강도 체크 ==========
        
        document.getElementById('member_pass').addEventListener('input', function() {
            const password = this.value;
            const strengthBar = document.getElementById('passwordStrength');
            const passwordError = document.getElementById('passwordError');

            const strength = checkPasswordStrength(password);
            
            strengthBar.className = 'password-strength-bar';
            if (strength === 1) strengthBar.classList.add('weak');
            else if (strength === 2) strengthBar.classList.add('medium');
            else if (strength === 3) strengthBar.classList.add('strong');

            if (validatePassword(password)) {
                this.classList.remove('error');
                this.classList.add('success');
                passwordError.classList.remove('show');
            } else {
                this.classList.add('error');
                this.classList.remove('success');
                if (password.length > 0) {
                    passwordError.classList.add('show');
                }
            }

            validateForm();
        });

        // ========== 비밀번호 확인 ==========
        
        document.getElementById('member_pass_confirm').addEventListener('input', function() {
            const password = document.getElementById('member_pass').value;
            const confirmPassword = this.value;
            const confirmError = document.getElementById('passwordConfirmError');
            const confirmSuccess = document.getElementById('passwordConfirmSuccess');

            if (confirmPassword.length > 0) {
                if (password === confirmPassword) {
                    this.classList.remove('error');
                    this.classList.add('success');
                    confirmError.classList.remove('show');
                    confirmSuccess.classList.add('show');
                } else {
                    this.classList.add('error');
                    this.classList.remove('success');
                    confirmError.classList.add('show');
                    confirmSuccess.classList.remove('show');
                }
            }

            validateForm();
        });

        // ========== 전화번호 유효성 검사 ==========
        
        document.getElementById('member_phone').addEventListener('input', function() {
            const phone = this.value.replace(/[^0-9]/g, '');
            this.value = phone;

            const phoneError = document.getElementById('phoneError');
            if (phone.length >= 10 && phone.startsWith('010')) {
                this.classList.remove('error');
                this.classList.add('success');
                phoneError.classList.remove('show');
            } else if (phone.length > 0) {
                this.classList.add('error');
                phoneError.classList.add('show');
            }

            validateForm();
        });

        // ========== 모든 입력 필드 변경 감지 ==========
        
        document.querySelectorAll('#registerForm input, #registerForm select').forEach(field => {
            field.addEventListener('input', validateForm);
            field.addEventListener('change', validateForm);
        });

        // ========== 폼 제출 ==========
        
        document.getElementById('registerForm').addEventListener('submit', async function(e) {
            e.preventDefault();

            const formData = {
                member_email: document.getElementById('member_email').value,
                member_pass: document.getElementById('member_pass').value,
                member_name: document.getElementById('member_name').value,
                member_phone: document.getElementById('member_phone').value,
                member_birth: document.getElementById('member_birth').value,
                member_gender: document.getElementById('member_gender').value,
                member_addr: document.getElementById('member_addr').value || '부산광역시'
            };

            console.log('========== 회원가입 요청 ==========');
            console.log('요청 데이터:', formData);

            try {
                // 기존 Controller에 맞춰 /member/register로 요청
                const response = await fetch('${pageContext.request.contextPath}/member/register', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                    },
                    body: JSON.stringify(formData)
                });

                console.log('응답 상태:', response.status);
                const result = await response.json();
                console.log('서버 응답:', result);

                if (result.success) {
                    alert('회원가입이 완료되었습니다!');
                    window.location.href = '${pageContext.request.contextPath}/member/login';
                } else {
                    alert('회원가입 실패: ' + (result.message || '알 수 없는 오류'));
                }
            } catch (error) {
                console.error('Error:', error);
                alert('회원가입 중 오류가 발생했습니다.');
            }
        });

        // 페이지 로드 완료
        console.log('========== 회원가입 페이지 로드 ==========');
        console.log('Context Path:', '${pageContext.request.contextPath}');
    </script>
</body>
</html>
