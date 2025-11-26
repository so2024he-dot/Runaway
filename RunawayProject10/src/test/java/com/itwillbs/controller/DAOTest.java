package com.itwillbs.controller;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;

import com.itwillbs.domain.MemberVO;
import com.itwillbs.persistence.MemberDAO;

@RunWith(SpringJUnit4ClassRunner.class)
@ContextConfiguration(
		locations = {"file:src/main/webapp/WEB-INF/spring/root-context.xml"}
		)
public class DAOTest {
	
	@Inject
	MemberDAO mDao;
	@Inject
	private SqlSession sqlSession;
	
	@Test
	public void test() {
		System.out.println(" mDao : "+mDao);
		MemberVO vo = new MemberVO();
		
		///MemberVO result = mDao.loginCheck(vo);
		//MemberVO result = mDao.getMember(2);
		vo.setMember_email("test@test.com");
		vo.setMember_pass("test1234");
		
		System.out.println("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");		
		System.out.println(vo);		
		System.out.println("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");		
		
		
		//mDao.insertMember(vo);
		
		//MemberVO result = mDao.getMember(11);
		// mDao.deleteMember(11);
		//MemberVO result = mDao.loginCheck(vo);
		
		MemberVO result = sqlSession.selectOne("com.itwillbs.mapper.MemberMapper.loginCheck",vo);
		
		
		System.out.println(result);
		System.out.println("2222");
		
		
	}

}
