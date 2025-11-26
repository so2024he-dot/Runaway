package com.itwillbs.controller;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

import javax.inject.Inject;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.itwillbs.domain.MemberVO;
import com.itwillbs.persistence.MemberDAO;

@Controller
@RequestMapping("/member")
public class MemberController {
    
    @Inject
    private MemberDAO memberDAO;
    
    /**
     * 회원가입 페이지
     */
    @GetMapping("/register")
    public String registerPage() {
        System.out.println("========== 회원가입 페이지 ==========");
        return "member/register";
    }
    
    /**
     * 회원가입 처리
     */
    @PostMapping("/register")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> register(@RequestBody MemberVO memberVO) {
        Map<String, Object> result = new HashMap<>();
        
        try {
            System.out.println("========== 회원가입 처리 시작 ==========");
            System.out.println("이메일: " + memberVO.getMember_email());
            System.out.println("이름: " + memberVO.getMember_name());
            System.out.println("전화번호: " + memberVO.getMember_phone());
            System.out.println("생년월일: " + memberVO.getMember_birth());
            System.out.println("성별: " + memberVO.getMember_gender());
            System.out.println("주소: " + memberVO.getMember_addr());
            
            // 이메일 중복 체크
            int count = memberDAO.checkEmailDuplicate(memberVO.getMember_email());
            if (count > 0) {
                result.put("success", false);
                result.put("message", "이미 사용 중인 이메일입니다");
                return ResponseEntity.ok(result);
            }
            
            // DB에 회원 정보 저장
            memberDAO.insertMember(memberVO);
            
            System.out.println("========== 회원가입 완료 ==========");
            
            result.put("success", true);
            result.put("message", "회원가입이 완료되었습니다");
            
        } catch (Exception e) {
            System.err.println("========== 회원가입 오류 ==========");
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "회원가입 중 오류가 발생했습니다: " + e.getMessage());
        }
        
        return ResponseEntity.ok(result);
    }
    
    /**
     * 이메일 중복 확인
     */
    @GetMapping("/check-email")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> checkEmail(@RequestParam("email") String email) {
        Map<String, Object> result = new HashMap<>();
        
        try {
            System.out.println("========== 이메일 중복 확인 ==========");
            System.out.println("확인할 이메일: " + email);
            
            int count = memberDAO.checkEmailDuplicate(email);
            
            if (count > 0) {
                result.put("success", true);
                result.put("isDuplicate", true);
                result.put("message", "이미 사용 중인 이메일입니다");
            } else {
                result.put("success", true);
                result.put("isDuplicate", false);
                result.put("message", "사용 가능한 이메일입니다");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "이메일 확인 중 오류가 발생했습니다");
        }
        
        return ResponseEntity.ok(result);
    }
    
    /**
     * 로그인 페이지
     */
    @GetMapping("/login")
    public String loginPage() {
        System.out.println("========== 로그인 페이지 ==========");
        return "member/login";
    }
    
    /**
     * 로그인 처리
     */
    @PostMapping("/login")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> login(
            @RequestBody Map<String, String> loginData,
            HttpSession session,
            HttpServletResponse response) {
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            String memberEmail = loginData.get("member_email");
            String memberPass = loginData.get("member_pass");
            
            System.out.println("========== 로그인 시도 ==========");
            System.out.println("이메일: " + memberEmail);
            
            // VO 생성
            MemberVO loginVO = new MemberVO();
            loginVO.setMember_email(memberEmail);
            loginVO.setMember_pass(memberPass);
            
            // DB에서 회원 정보 조회
            MemberVO member = memberDAO.loginCheck(loginVO);
            
            if (member != null) {
                // 세션에 회원 정보 저장
                session.setAttribute("member", member);
                session.setMaxInactiveInterval(1800); // 30분
                
                System.out.println("========== 로그인 성공 ==========");
                System.out.println("회원 ID: " + member.getMember_id());
                System.out.println("회원 이름: " + member.getMember_name());
                
                result.put("success", true);
                result.put("message", "로그인 성공");
                result.put("member", member);
                
            } else {
                System.out.println("========== 로그인 실패 ==========");
                result.put("success", false);
                result.put("message", "이메일 또는 비밀번호가 일치하지 않습니다");
            }
            
        } catch (Exception e) {
            System.err.println("========== 로그인 오류 ==========");
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "로그인 중 오류가 발생했습니다");
        }
        
        return ResponseEntity.ok(result);
    }
    
    /**
     * 로그아웃
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        System.out.println("========== 로그아웃 ==========");
        session.invalidate();
        return "redirect:/";
    }
    
    /**
     * 회원정보 수정 처리 (마이페이지용)
     */
    @PostMapping("/mypage/update")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> updateProfile(
            @RequestBody Map<String, String> updateData,
            HttpSession session) {
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            System.out.println("========== 회원정보 수정 ==========");
            
            MemberVO member = (MemberVO) session.getAttribute("member");
            if (member == null) {
                result.put("success", false);
                result.put("message", "로그인이 필요합니다");
                return ResponseEntity.ok(result);
            }
            
            // 현재 비밀번호 확인 (비밀번호 변경 시)
            String newPassword = updateData.get("new_password");
            if (newPassword != null && !newPassword.isEmpty()) {
                String currentPassword = updateData.get("current_password");
                
                MemberVO loginCheck = new MemberVO();
                loginCheck.setMember_email(member.getMember_email());
                loginCheck.setMember_pass(currentPassword);
                
                MemberVO checkResult = memberDAO.loginCheck(loginCheck);
                if (checkResult == null) {
                    result.put("success", false);
                    result.put("message", "현재 비밀번호가 일치하지 않습니다");
                    return ResponseEntity.ok(result);
                }
                
                member.setMember_pass(newPassword);
            }
            
            // 회원정보 업데이트
            member.setMember_name(updateData.get("member_name"));
            member.setMember_phone(updateData.get("member_phone"));
            
            // ✅ 생년월일 처리 (String을 Date로 변환)
            String birthStr = updateData.get("member_birth");
            if (birthStr != null && !birthStr.isEmpty()) {
                try {
                    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                    Date birthDate = sdf.parse(birthStr);
                    member.setMember_birth(birthDate);
                } catch (Exception dateEx) {
                    System.err.println("날짜 변환 오류: " + dateEx.getMessage());
                    // 날짜 변환 실패 시 그냥 넘어감 (기존 값 유지)
                }
            }
            
            member.setMember_gender(updateData.get("member_gender"));
            member.setMember_addr(updateData.get("member_addr"));
            
            memberDAO.updateMember(member);
            
            // 세션 업데이트
            session.setAttribute("member", member);
            
            System.out.println("========== 회원정보 수정 완료 ==========");
            
            result.put("success", true);
            result.put("message", "회원정보가 수정되었습니다");
            
        } catch (Exception e) {
            System.err.println("========== 회원정보 수정 오류 ==========");
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "회원정보 수정 중 오류가 발생했습니다");
        }
        
        return ResponseEntity.ok(result);
    }
}