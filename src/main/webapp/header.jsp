<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>    

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Library Management System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/mystyle.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard/dist/web/static/pretendard.css">
    <script src="${pageContext.request.contextPath}/js/jquery-3.7.1.min.js"></script>	
    <script src="${pageContext.request.contextPath}/js/jquery.cookie.min.js"></script>
    <script src="${pageContext.request.contextPath}/js/my.js"></script>
</head>
<body> 
    <div class="top_navigation">
        <header class="header_inner">
            <nav class="top_right">
                <ul>
                    <c:choose>
                        <c:when test="${empty sessionScope.userid}">
                            <%-- 로그인 -> ログイン, 회원가입 -> 会員登録 --%>
                            <li><a href="${pageContext.request.contextPath}/mem/login.do">ログイン</a></li>
                            <li><a href="${pageContext.request.contextPath}/mem/join.do">会員登録</a></li>
                        </c:when>
                        <c:otherwise>
                            <%-- 님 -> 様 --%>
                            <li class="user-info"><b>${sessionScope.username}</b>様</li>
                            <%-- 로그아웃 -> ログアウト, 내 정보 -> 会員情報 --%>
                            <li><a href="${pageContext.request.contextPath}/mem/logout.do">ログアウト</a></li>	
                            <li><a href="/mem/mypage.do">会員情報</a></li>	
                        </c:otherwise>
                    </c:choose>
                </ul>
            </nav>
        </header>
    </div>

    <div class="gnb_group">
        <div class="gnb_inner">
            <h1 class="logo">
                <a href="${pageContext.request.contextPath}/index.jsp">
                    <%-- 통합도서관 -> 統合図書館 --%>
                	<span class="logocolor">JSL</span>統合図書館
                </a>
            </h1>
            <nav class="gnb">
                <ul class="nav_1depth">
                    <%-- 1. 자료검색 이용 -> 資料検索・利用 --%>
                    <li>
				        <a href="${pageContext.request.contextPath}/book/list.do">資料検索・利用</a>
				        <ul class="nav_2depth">
                            <%-- 전체 도서 목록 -> 全図書一覧 --%>
				            <li><a href="${pageContext.request.contextPath}/book/list.do">全図書一覧</a></li>
                            <%-- 추천 도서 목록 -> おすすめ図書一覧 --%>
				            <li><a href="${pageContext.request.contextPath}/book/list.do?recommend=Y">おすすめ図書一覧</a></li>
                            
                            <%-- 관리자 전용 메뉴 --%>
				            <c:if test="${sessionScope.userrole eq 'ADMIN'}">
                                <%-- [관리자] 신규 도서 등록 -> [管理者] 新規図書登録 --%>
				                <li><a href="${pageContext.request.contextPath}/book/write.do" style="color:#0081c9; font-weight:bold;">[管理者] 新規図書登録</a></li>
                                <%-- [관리자] 대출 관리 -> [管理者] 貸出管理 --%>
                                <li><a href="${pageContext.request.contextPath}/loan/adminList.do" style="color:#0081c9; font-weight:bold;">[管理者] 貸出管理</a></li>
                                <%-- [관리자] 추천 도서 관리 -> [管理者] おすすめ図書管理 --%>
                                <li><a href="${pageContext.request.contextPath}/book/adminRecommendList.do" style="color:#0081c9; font-weight:bold;">[管理者] おすすめ図書管理</a></li>
				            </c:if>
				        </ul>
				    </li>

                    <%-- 2. 내 서재 -> マイライブラリ --%>
                    <li>
                        <a href="${pageContext.request.contextPath}/loan/list.do">マイライブラリ</a>
                        <ul class="nav_2depth">
                            <%-- 대출 현황 -> 貸出状況 --%>
                            <li><a href="${pageContext.request.contextPath}/loan/list.do">貸出状況</a></li>
                            <%-- 관심도서 목록 -> 関心図書一覧 --%>
                            <li><a href="${pageContext.request.contextPath}/wish/list.do">関心図書一覧</a></li>
                        </ul>
                    </li>

                    <%-- 3. 도서관 행사 -> プログラム --%>
                    <li>
                        <a href="${pageContext.request.contextPath}/event/list.do">プログラム</a>
                        <ul class="nav_2depth">
                            <%-- 행사/프로그램 -> 行事/プログラム --%>
                            <li><a href="${pageContext.request.contextPath}/event/list.do">行事/プログラム</a></li>
                            
                            <%-- 내 신청 현황 -> 申込状況 --%>
                            <li><a href="${pageContext.request.contextPath}/event/myList.do">申込状況</a></li>

                            <c:if test="${sessionScope.userrole eq 'ADMIN'}">
                                <%-- [관리자] 행사 등록 -> [管理者] 行事登録 --%>
                                <li><a href="${pageContext.request.contextPath}/event/write.do" style="color:#0081c9; font-weight:bold;">[管理者] 行事登録</a></li>
                            </c:if>
                            
                            <%-- Q&A 질문하기 -> Q&A質問 --%>
                            <li><a href="${pageContext.request.contextPath}/qna/list.do">Q&A質問</a></li>
                        </ul>
                    </li>

                    <%-- 4. 도서관 안내 -> 図書館案内 --%>
                    <li><a href="${pageContext.request.contextPath}/guide/info">図書館案内</a></li>
                </ul>
            </nav>
        </div>
    </div>
</body>
</html>