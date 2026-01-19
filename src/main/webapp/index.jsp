<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Controller(main.do)를 거쳐오지 않아서 데이터가 없는 경우 재전송
    if (request.getAttribute("newBooks") == null) {
        response.sendRedirect(request.getContextPath() + "/main.do");
        return; 
    }
%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="header.jsp" %>

<div class="mainvisual">
    <div class="visual-inner">
        <div class="search-wrapper">
            <form class="search-form" action="${pageContext.request.contextPath}/book/list.do" method="get">
                <input type="hidden" name="type" value="all"> 
                <%-- 검색어를 입력하세요 -> 検索語を入力してください --%>
                <input type="text" name="keyword" placeholder="検索語を入力してください" autocomplete="off">
                <%-- 검색 -> 検索 --%>
                <button type="submit">検索</button>
            </form>
        </div>
        
        <div class="quick-menu">
            <a href="${pageContext.request.contextPath}/guide/info" class="quick-item">
                <%-- 이용안내 -> 利用案内 --%>
                <div class="icon-box">📄</div> <span>利用案内</span>
            </a>
            
            <a href="${pageContext.request.contextPath}/book/list.do" class="quick-item">
                <%-- 신착도서 -> 新着図書 --%>
                <div class="icon-box">📚</div><span>新着図書</span>
            </a>

            <a href="${pageContext.request.contextPath}/event/list.do" class="quick-item">
                <%-- 프로그램 신청 -> プログラム申込 --%>
                <div class="icon-box">📅</div> <span>プログラム申込</span>
            </a>

            <a href="${pageContext.request.contextPath}/qna/list.do" class="quick-item">
                <%-- Q&A 게시판 -> Q&A掲示板 --%>
                <div class="icon-box">💬</div> <span>Q&A掲示板</span>
            </a>

            <a href="${pageContext.request.contextPath}/loan/list.do" class="quick-item">
                <%-- 내 서재 -> マイライブラリ --%>
                <div class="icon-box">📖</div> <span>マイライブラリ</span>
            </a>
        </div>

        <%-- [상단] 도서관 행사 슬라이드 (DB 연동) --%>
        <div class="event_slide_wrap" onmouseenter="stopEventSlide()" onmouseleave="startEventSlide()">
            <div class="event_track" id="eventTrack">
                <c:choose>
                    <c:when test="${not empty eventList}">
                        <c:forEach var="event" items="${eventList}">
                            <div class="event_item">
                                <a href="${pageContext.request.contextPath}/event/view.do?id=${event.id}">
                                    <img src="${pageContext.request.contextPath}/uploads/${event.imgfile}" 
                                         onerror="this.src='${pageContext.request.contextPath}/img/no-image.png'" 
                                         alt="${event.title}">
                                    
                                    <%-- 진행중 -> 開催中 --%>
                                    <span class="event_badge">開催中</span>
                                    
                                    <div class="event_overlay">
                                        <h3>${event.title}</h3>
                                        <%-- 기간 -> 期間 --%>
                                        <p>📅 期間 : ${event.start_date} ~ ${event.end_date}</p>
                                    </div>
                                </a>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <%-- 데이터가 없을 경우 기본 이미지 표시 --%>
                        <div class="event_item">
                            <img src="${pageContext.request.contextPath}/img/library_banner.jpg" 
                                 onerror="this.src='https://via.placeholder.com/1000x280/0081c9/ffffff?text=Welcome+Library'" 
                                 alt="Basic Banner">
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <%-- 데이터가 2개 이상일 때만 좌우 버튼 표시 --%>
            <c:if test="${fn:length(eventList) > 1}">
                <button class="event_btn prev" onclick="moveEventSlide(-1)">&lt;</button>
                <button class="event_btn next" onclick="moveEventSlide(1)">&gt;</button>
            </c:if>
        </div>
    </div>
</div>

<div class="container main-layout-container">
    <div class="main-content-wrapper">
    
        <div class="main-book-display">
            <%-- 좌측: 신간 도서 패널 --%>
            <div class="book-panel new-books-panel">
                <div class="panel-header">
                    <%-- 신간 도서 -> 新着図書 --%>
                    <h4>🆕 新着図書</h4>
                    <%-- 더보기 -> もっと見る --%>
                    <a href="${pageContext.request.contextPath}/book/list.do" class="more-btn">もっと見る +</a>
                </div>
                <div class="mini-book-list-horizontal">
                    <c:forEach var="newBook" items="${newBooks}">
                        <div class="mini-book-card">
                            <div class="img-box">
                                <a href="${pageContext.request.contextPath}/book/view.do?id=${newBook.id}">
                                    <img src="${pageContext.request.contextPath}/uploads/${newBook.imgfile}" onerror="this.src='${pageContext.request.contextPath}/img/no-image.png'">
                                </a>
                            </div>
                            <div class="mini-info">
                                <span class="title">
                                    <a href="${pageContext.request.contextPath}/book/view.do?id=${newBook.id}">${newBook.title}</a>
                                </span>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>

            <%-- 우측: 추천 도서 슬라이드 패널 --%>
            <div class="book-panel highlight recommend_panel">
                <div class="panel-header">
                    <%-- 추천 도서 -> おすすめ図書 --%>
                    <h4>⭐ おすすめ図書</h4>
                </div>
                
                <div class="mini_slide_wrap" onmouseenter="stopMiniSlide()" onmouseleave="startMiniSlide()">
                    <div class="mini_slide_track" id="miniSlideTrack">
                        <c:choose>
                            <c:when test="${not empty recommendedBooks}">
                                <c:forEach var="recBook" items="${recommendedBooks}">
                                    <div class="mini_slide_item">
                                        <%-- 이미지 클릭 시 이동 --%>
                                        <a href="${pageContext.request.contextPath}/book/view.do?id=${recBook.id}">
                                            <img src="${pageContext.request.contextPath}/uploads/${recBook.imgfile}" 
                                                 onerror="this.src='${pageContext.request.contextPath}/img/no-image.png'"
                                                 class="mini_slide_img">
                                        </a>
                                        
                                        <div class="mini_slide_info">
                                            <%-- 제목 클릭 시 이동 --%>
                                            <h3>
                                                <a href="${pageContext.request.contextPath}/book/view.do?id=${recBook.id}">
                                                    ${recBook.title}
                                                </a>
                                            </h3>
                                            
                                            <p class="author">${recBook.author}</p>
                                            
                                            <%-- 장르(카테고리) 표시 --%>
                                            <span class="mini_slide_category">#${recBook.category}</span>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <div class="mini_slide_item">
                                    <%-- 추천 도서 준비중입니다 -> おすすめ図書準備中です --%>
                                    <p style="color:#999; margin-top: 20px;">おすすめ図書準備中です。</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    
                    <button class="mini_slide_btn prev" onclick="moveMiniSlide(-1)">&lt;</button>
                    <button class="mini_slide_btn next" onclick="moveMiniSlide(1)">&gt;</button>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // ==========================================
    // 1. [상단] 도서관 행사 슬라이드 로직
    // ==========================================
    let currentEventIndex = 0;
    const eventTrack = document.getElementById('eventTrack');
    const eventItems = document.querySelectorAll('.event_item'); 
    const totalEventSlides = eventItems.length;
    let eventSlideInterval;

    function moveEventSlide(direction) {
        if(totalEventSlides <= 1) return;

        currentEventIndex += direction;

        if (currentEventIndex >= totalEventSlides) {
            currentEventIndex = 0;
        } else if (currentEventIndex < 0) {
            currentEventIndex = totalEventSlides - 1;
        }

        if(eventTrack) {
            eventTrack.style.transform = "translateX(-" + (currentEventIndex * 100) + "%)";
        }
    }

    function startEventSlide() {
        clearInterval(eventSlideInterval);
        eventSlideInterval = setInterval(function() {
            moveEventSlide(1);
        }, 4000); // 4초마다 이동
    }

    function stopEventSlide() {
        clearInterval(eventSlideInterval);
    }

    // ==========================================
    // 2. [우측] 추천 도서 미니 슬라이드 로직
    // ==========================================
    let currentMiniIndex = 0;
    const miniTrack = document.getElementById('miniSlideTrack');
    const totalMiniSlides = document.querySelectorAll('.mini_slide_item').length;
    let miniSlideInterval;

    function moveMiniSlide(direction) {
        if(totalMiniSlides === 0) return;

        currentMiniIndex += direction;

        if (currentMiniIndex >= totalMiniSlides) {
            currentMiniIndex = 0;
        } else if (currentMiniIndex < 0) {
            currentMiniIndex = totalMiniSlides - 1;
        }

        if(miniTrack) {
            miniTrack.style.transform = "translateX(-" + (currentMiniIndex * 100) + "%)";
        }
    }

    function startMiniSlide() {
        clearInterval(miniSlideInterval);
        miniSlideInterval = setInterval(function() {
            moveMiniSlide(1);
        }, 5000); // 5초마다 이동
    }

    function stopMiniSlide() {
        clearInterval(miniSlideInterval);
    }

    // ==========================================
    // 3. 페이지 로드 시 슬라이드 자동 시작
    // ==========================================
    window.onload = function() {
        if(totalEventSlides > 1) {
            startEventSlide();
        }
        if(totalMiniSlides > 1) {
            startMiniSlide();
        }
    };
</script>

<%@ include file="footer.jsp" %>