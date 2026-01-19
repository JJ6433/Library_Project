<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<div class="subvisual book-visual">
    <div class="sub_inner">
        <div class="sub_title">
            <h2>マイライブラリ</h2>
            <p>現在貸出中の図書リストです。</p>
        </div>
    </div>
</div>

<div class="content_wrapper">
    <aside class="side_menu">
        <h3>マイライブラリ</h3>
        <ul>
            <li><a href="${pageContext.request.contextPath}/loan/list.do" class="active">貸出状況</a></li>
            <li><a href="${pageContext.request.contextPath}/loan/history.do">過去の貸出履歴</a></li>
            <li><a href="${pageContext.request.contextPath}/wish/list.do">関心図書一覧</a></li>
            <li><a href="${pageContext.request.contextPath}/reserve/list.do">図書予約申請</a></li>
        </ul>
    </aside>

    <main class="main_content">
        <div class="list_top_info">
            <div class="count">
                貸出中の図書 : <b style="color: #0081c9;">${totalCount}</b>冊 (最大2冊)
            </div>
        </div>

        <div class="book_list_container">
            <c:choose>
                <c:when test="${not empty list}">
                    <c:forEach var="loan" items="${list}">
                        <%-- [수정] style="border-left:..." 제거하여 파란 줄 삭제 --%>
                        <div class="book_item_row">
                            <div class="book_img_box">
                                <a href="${pageContext.request.contextPath}/book/view.do?id=${loan.book_id}">
                                    <img src="${pageContext.request.contextPath}/uploads/${loan.imgfile}" 
                                         onerror="this.src='${pageContext.request.contextPath}/img/no-image.png'">
                                </a>
                            </div>
                            
                            <div class="book_info_box">
                                <span class="tag_category" style="background:#e3f2fd; color:#0081c9;">貸出中</span>
                                
                                <h3><a href="${pageContext.request.contextPath}/book/view.do?id=${loan.book_id}">${loan.title}</a></h3>
                                <div class="book_sub_info">
                                    <span><b>著者</b> ${loan.author}</span>
                                </div>

                                <div class="loan_period_box" style="margin-top: 15px; padding: 15px; background: #f9f9f9; border-radius: 8px;">
                                    <div style="font-size: 14px; color: #555; margin-bottom: 5px;">
                                        📅 <b>貸出日 :</b> ${loan.loan_date}
                                    </div>
                                    <div style="font-size: 15px; color: #d32f2f; font-weight: bold;">
                                        ⏰ <b>返却予定日 :</b> ${loan.return_date} まで
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="no_data" style="padding: 60px 0; text-align: center; color: #999;">
                        現在貸出中の図書がありません。
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </main>
</div>

<%@ include file="../footer.jsp" %>