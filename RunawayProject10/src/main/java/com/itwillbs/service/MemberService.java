package com.itwillbs.service;

import java.util.List;
import javax.inject.Inject;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.itwillbs.domain.MemberVO;
import com.itwillbs.persistence.MemberDAO;

/**
 * 회원 관리 Service
 * - 회원가입, 로그인, 회원정보 조회/수정/삭제
 */
@Service
public class MemberService {
    
    @Inject
    private MemberDAO memberDAO;
    
    /**
     * 회원가입
     * 
     * 비즈니스 로직:
     * 1. 이메일 중복 체크
     * 2. 유효성 검증
     * 3. 회원 정보 등록
     * 
     * @param vo 회원 정보
     * @throws RuntimeException 이메일 중복 시
     */
    @Transactional
    public void registerMember(MemberVO vo) {
        System.out.println("========== MemberService.registerMember() ==========");
        System.out.println("이메일: " + vo.getMember_email());
        System.out.println("이름: " + vo.getMember_name());
        
        // 이메일 중복 체크
        if (checkEmailDuplicate(vo.getMember_email())) {
            throw new RuntimeException("이미 사용 중인 이메일입니다.");
        }
        
        // 필수 입력 검증
        if (vo.getMember_email() == null || vo.getMember_email().trim().isEmpty()) {
            throw new RuntimeException("이메일을 입력해주세요.");
        }
        
        if (vo.getMember_pass() == null || vo.getMember_pass().trim().isEmpty()) {
            throw new RuntimeException("비밀번호를 입력해주세요.");
        }
        
        if (vo.getMember_name() == null || vo.getMember_name().trim().isEmpty()) {
            throw new RuntimeException("이름을 입력해주세요.");
        }
        
        // 회원가입 처리
        memberDAO.insertMember(vo);
        
        System.out.println("회원가입 완료: " + vo.getMember_email());
    }
    
    /**
     * 로그인 체크
     * 
     * @param vo 로그인 정보 (이메일, 비밀번호)
     * @return 회원 정보 (로그인 성공 시) / null (실패 시)
     */
    public MemberVO loginCheck(MemberVO vo) {
        System.out.println("========== MemberService.loginCheck() ==========");
        System.out.println("이메일: " + vo.getMember_email());
        
        // 이메일로 회원 정보 조회
        MemberVO member = memberDAO.loginCheck(vo);
        
        if (member != null) {
            System.out.println("회원 정보 조회 성공: " + member.getMember_email());
            
            // 비밀번호 확인
            if (member.getMember_pass().equals(vo.getMember_pass())) {
                System.out.println("로그인 성공");
                return member;
            } else {
                System.out.println("비밀번호 불일치");
                return null;
            }
        } else {
            System.out.println("회원 정보 없음");
            return null;
        }
    }
    
    /**
     * 회원 정보 조회 (ID로)
     * 
     * @param member_id 회원 ID
     * @return 회원 정보
     */
    public MemberVO getMember(int member_id) {
        System.out.println("========== MemberService.getMember() ==========");
        System.out.println("회원 ID: " + member_id);
        
        MemberVO member = memberDAO.getMember(member_id);
        
        if (member != null) {
            System.out.println("회원 조회 성공: " + member.getMember_name());
        } else {
            System.out.println("회원을 찾을 수 없습니다.");
        }
        
        return member;
    }
    
    /**
     * 회원 정보 조회 (이메일로)
     * 
     * @param email 이메일
     * @return 회원 정보
     */
    public MemberVO getMemberByEmail(String email) {
        System.out.println("========== MemberService.getMemberByEmail() ==========");
        System.out.println("이메일: " + email);
        
        MemberVO member = memberDAO.getMemberByEmail(email);
        
        if (member != null) {
            System.out.println("회원 조회 성공: " + member.getMember_name());
        } else {
            System.out.println("회원을 찾을 수 없습니다.");
        }
        
        return member;
    }
    
    /**
     * 회원 목록 조회
     * 
     * @return 전체 회원 목록
     */
    public List<MemberVO> getMemberList() {
        System.out.println("========== MemberService.getMemberList() ==========");
        
        List<MemberVO> memberList = memberDAO.getMemberList();
        
        System.out.println("조회된 회원 수: " + (memberList != null ? memberList.size() : 0));
        
        return memberList;
    }
    
    /**
     * 회원 정보 수정
     * 
     * @param vo 수정할 회원 정보
     */
    @Transactional
    public void modifyMember(MemberVO vo) {
        System.out.println("========== MemberService.modifyMember() ==========");
        System.out.println("회원 ID: " + vo.getMember_id());
        
        // 회원 정보 수정
        memberDAO.updateMember(vo);
        
        System.out.println("회원 정보 수정 완료!");
    }
    
    /**
     * 회원 탈퇴
     * 
     * @param member_id 회원 ID
     */
    @Transactional
    public void removeMember(int member_id) {
        System.out.println("========== MemberService.removeMember() ==========");
        System.out.println("회원 ID: " + member_id);
        
        // 회원 탈퇴
        memberDAO.deleteMember(member_id);
        
        System.out.println("회원 탈퇴 완료!");
    }
    
    /**
     * 이메일 중복 체크
     * 
     * @param email 확인할 이메일
     * @return true (중복) / false (사용 가능)
     */
    public boolean checkEmailDuplicate(String email) {
        System.out.println("========== MemberService.checkEmailDuplicate() ==========");
        System.out.println("확인할 이메일: " + email);
        
        int count = memberDAO.checkEmailDuplicate(email);
        boolean isDuplicate = count > 0;
        
        System.out.println("중복 여부: " + (isDuplicate ? "중복" : "사용 가능"));
        
        return isDuplicate;
    }
    
    /**
     * 비밀번호 변경
     * updateMember를 사용하여 비밀번호만 변경
     * 
     * @param vo 회원 정보 (member_id, member_pass)
     */
    @Transactional
    public void updatePassword(MemberVO vo) {
        System.out.println("========== MemberService.updatePassword() ==========");
        System.out.println("회원 ID: " + vo.getMember_id());
        
        if (vo.getMember_pass() == null || vo.getMember_pass().trim().isEmpty()) {
            throw new RuntimeException("비밀번호를 입력해주세요.");
        }
        
        // ✅ 수정: updatePassword 대신 updateMember 사용
        memberDAO.updateMember(vo);
        
        System.out.println("비밀번호 변경 완료!");
    }
    
    /**
     * 회원 정보 유효성 검증
     * 
     * @param vo 회원 정보
     * @throws RuntimeException 유효성 검증 실패 시
     */
    private void validateMember(MemberVO vo) {
        if (vo.getMember_email() == null || vo.getMember_email().trim().isEmpty()) {
            throw new RuntimeException("이메일을 입력해주세요.");
        }
        
        if (vo.getMember_pass() == null || vo.getMember_pass().trim().isEmpty()) {
            throw new RuntimeException("비밀번호를 입력해주세요.");
        }
        
        if (vo.getMember_name() == null || vo.getMember_name().trim().isEmpty()) {
            throw new RuntimeException("이름을 입력해주세요.");
        }
        
        // 이메일 형식 검증 (간단한 정규식)
        String emailRegex = "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$";
        if (!vo.getMember_email().matches(emailRegex)) {
            throw new RuntimeException("올바른 이메일 형식이 아닙니다.");
        }
        
        // 비밀번호 길이 검증
        if (vo.getMember_pass().length() < 4) {
            throw new RuntimeException("비밀번호는 4자 이상이어야 합니다.");
        }
    }
}