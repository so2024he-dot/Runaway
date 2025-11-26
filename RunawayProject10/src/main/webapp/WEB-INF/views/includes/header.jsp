
<invoke name="artifacts">
<parameter name="command">create</parameter>
<parameter name="type">application/vnd.ant.code</parameter>
<parameter name="language">jsp</parameter>
<parameter name="title">includes/header.jsp</parameter>
<parameter name="content"><%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<header class="header">
    <nav class="navbar">
        <div class="logo">
            <a href="${pageContext.request.contextPath}/" style="text-decoration: none;">
                <h1>🏃 Runaway</h1>
            </a>
        </div>
        <ul class="nav-menu">
            <li><a href="${pageContext.request.contextPath}/">홈</a></li>
            <li><a href="${pageContext.request.contextPath}/services">서비스</a></li>
            <li><a href="${pageContext.request.contextPath}/souvenirs">기념품</a></li>
            <li><a href="${pageContext.request.contextPath}/events">이벤트</a></li>
            <li><a href="${pageContext.request.contextPath}/reservation">예약</a></li>
        <c:choose>
            <c:when test="${not empty sessionScope.member}">
                <li>
                    <a href="${pageContext.request.contextPath}/member/mypage" style="color: #4a90e2; font-weight: 700;">
                        ${sessionScope.member.member_name}님
                    </a>
                </li>
                <li><a href="${pageContext.request.contextPath}/member/logout">로그아웃</a></li>
            </c:when>
            <c:otherwise>
                <li><a href="${pageContext.request.contextPath}/member/login">로그인</a></li>
                <li><a href="${pageContext.request.contextPath}/member/register">회원가입</a></li>
            </c:otherwise>
        </c:choose>
    </ul>
</nav>
</header>
</parameter>
</invoke>
