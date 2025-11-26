package com.itwillbs.persistence;

import java.util.List;
import com.itwillbs.domain.MemberVO;

/**
 * 회원 관리 DAO (Data Access Object)
 * MyBatis를 사용하여 MEMBER 테이블과 통신
 */
public interface MemberDAO {
    
    /**
     * 회원가입
     * @param vo 회원 정보
     */
    void insertMember(MemberVO vo);
    
    /**
     * 로그인 체크 (이메일로 회원 조회)
     * @param vo 로그인 정보 (이메일, 비밀번호)
     * @return 회원 정보
     */
    MemberVO loginCheck(MemberVO vo);
    
    /**
     * 회원 정보 조회 (ID로)
     * @param member_id 회원 ID
     * @return 회원 정보
     */
    MemberVO getMember(int member_id);
    
    /**
     * 회원 정보 조회 (이메일로)
     * @param email 이메일
     * @return 회원 정보
     */
    MemberVO getMemberByEmail(String email);
    
    /**
     * 회원 목록 조회
     * @return 전체 회원 목록
     */
    List<MemberVO> getMemberList();
    
    /**
     * 회원 정보 수정
     * @param vo 수정할 회원 정보
     */
    void updateMember(MemberVO vo);
    
    /**
     * 회원 삭제
     * @param member_id 회원 ID
     */
    void deleteMember(int member_id);
    
    /**
     * 이메일 중복 체크
     * @param email 확인할 이메일
     * @return 중복 개수 (0이면 사용 가능)
     */
    int checkEmailDuplicate(String email);
    
    /**
     * 비밀번호 변경
     * @param vo 회원 정보 (member_id, member_pass)
     */
    void updatePassword(MemberVO vo);  // ⬅️ 이 메서드 추가!
}