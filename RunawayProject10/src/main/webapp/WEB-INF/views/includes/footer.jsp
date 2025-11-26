<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<invoke name="artifacts">
<parameter name="command">create</parameter>
<parameter name="type">application/vnd.ant.code</parameter>
<parameter name="language">jsp</parameter>
<parameter name="title">includes/footer.jsp</parameter>
<parameter name="content"><%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<footer class="footer">
    <div class="container">
        <p>&copy; 2025 Runaway Project. All rights reserved.</p>
        <p>CGV ∙ Lotte Cinema ∙ Megabox</p>
        <p>부산광역시 해운대구 해변로 264 | 문의: 1588-0000</p>
    </div>
</footer>
</parameter>
</invoke>
</body>
</html>