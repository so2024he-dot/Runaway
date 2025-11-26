package com.itwillbs.persistence;

import java.util.List;
import javax.inject.Inject;
import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;
import com.itwillbs.domain.MemberVO;

/**
 * 회원 관리 DAO 구현체
 * MyBatis SqlSession을 사용하여 데이터베이스 접근
 */
@Repository
public class MemberDAOImpl implements MemberDAO {
    
    @Inject
    private SqlSession sqlSession;
    
    // MyBatis Mapper XML의 namespace
    private static final String NAMESPACE = "com.itwillbs.mapper.MemberMapper";
    
    /**
     * 회원가입
     */
    @Override
    public void insertMember(MemberVO vo) {
        System.out.println("========== MemberDAO.insertMember() ==========");
        System.out.println("이메일: " + vo.getMember_email());
        
        sqlSession.insert(NAMESPACE + ".insertMember", vo);
        
        System.out.println("DB 저장 완료!");
    }
    
    /**
     * 로그인 체크 (이메일로 회원 조회)
     */
    @Override
    public MemberVO loginCheck(MemberVO vo) {
        System.out.println("========== MemberDAO.loginCheck() ==========");
        System.out.println("이메일: " + vo.getMember_email());
        
        MemberVO member = sqlSession.selectOne(NAMESPACE + ".loginCheck", vo);
        
        System.out.println("DB 조회 결과: " + (member != null ? "있음" : "없음"));
        return member;
    }
    
    /**
     * 회원 정보 조회 (ID로)
     */
    @Override
    public MemberVO getMember(int member_id) {
        System.out.println("========== MemberDAO.getMember() ==========");
        System.out.println("회원 ID: " + member_id);
        
        return sqlSession.selectOne(NAMESPACE + ".getMember", member_id);
    }
    
    /**
     * 회원 정보 조회 (이메일로)
     */
    @Override
    public MemberVO getMemberByEmail(String email) {
        System.out.println("========== MemberDAO.getMemberByEmail() ==========");
        System.out.println("이메일: " + email);
        
        return sqlSession.selectOne(NAMESPACE + ".getMemberByEmail", email);
    }
    
    /**
     * 회원 목록 조회
     */
    @Override
    public List<MemberVO> getMemberList() {
        System.out.println("========== MemberDAO.getMemberList() ==========");
        
        return sqlSession.selectList(NAMESPACE + ".getMemberList");
    }
    
    /**
     * 회원 정보 수정
     */
    @Override
    public void updateMember(MemberVO vo) {
        System.out.println("========== MemberDAO.updateMember() ==========");
        System.out.println("회원 ID: " + vo.getMember_id());
        
        sqlSession.update(NAMESPACE + ".updateMember", vo);
        
        System.out.println("DB 수정 완료!");
    }
    
    /**
     * 회원 삭제
     */
    @Override
    public void deleteMember(int member_id) {
        System.out.println("========== MemberDAO.deleteMember() ==========");
        System.out.println("회원 ID: " + member_id);
        
        sqlSession.delete(NAMESPACE + ".deleteMember", member_id);
        
        System.out.println("DB 삭제 완료!");
    }
    
    /**
     * 이메일 중복 체크
     */
    @Override
    public int checkEmailDuplicate(String email) {
        System.out.println("========== MemberDAO.checkEmailDuplicate() ==========");
        System.out.println("확인할 이메일: " + email);
        
        Integer count = sqlSession.selectOne(NAMESPACE + ".checkEmailDuplicate", email);
        
        System.out.println("중복 개수: " + count);
        return count != null ? count : 0;
    }
    
    /**
     * 비밀번호 변경
     */
    @Override
    public void updatePassword(MemberVO vo) {
        System.out.println("========== MemberDAO.updatePassword() ==========");
        System.out.println("회원 ID: " + vo.getMember_id());
        
        sqlSession.update(NAMESPACE + ".updatePassword", vo);
        
        System.out.println("비밀번호 변경 완료!");
    }
}