<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<div class="subvisual book-visual">
    <div class="sub_inner">
        <div class="sub_title">
            <h2>マイライブラリ</h2>
            <p>登録した関心図書リストです。</p>
        </div>
    </div>
</div>

<div class="content_wrapper" style="min-height: 500px;">
    <%-- サイドメニュー (必要時include) --%>
    <aside class="side_menu">
        <h3>マイライブラリ</h3>
        <ul>
            <li><a href="/loan/list">貸出状況</a></li>
            <li><a href="/loan/history">過去の貸出履歴</a></li>
            <li><a href="${pageContext.request.contextPath}/wish/list.do" class="active">関心図書一覧</a></li>
            <li><a href="/reserve/list">図書予約申請</a></li>
        </ul>
    </aside>

    <main class="main_content">
        <div class="list_top_info">
            <div class="count">
                計 <b>${totalCount}</b>冊
            </div>
        </div>

        <div class="book_list_container">
            <c:choose>
                <c:when test="${not empty list}">
                    <c:forEach var="wish" items="${list}">
                        <div class="book_item_row" style="position: relative;">
                            <div class="book_img_box">
                                <a href="${pageContext.request.contextPath}/book/view.do?id=${wish.book_id}">
                                    <img src="${pageContext.request.contextPath}/uploads/${wish.imgfile}" 
                                         onerror="this.src='${pageContext.request.contextPath}/img/no-image.png'">
                                </a>
                            </div>
                            
                            <div class="book_info_box">
                                <div class="book_sub_info">
                                    <span class="status ${wish.status == '대출가능' ? 'available' : 'unavailable'}">${wish.status}</span>
                                </div>
                                
                                <h3><a href="${pageContext.request.contextPath}/book/view.do?id=${wish.book_id}">${wish.title}</a></h3>
                                
                                <div class="book_sub_info">
                                    <span><b>著者</b> ${wish.author}</span>
                                    <span><b>登録日</b> ${wish.regdate}</span>
                                </div>
                                
                                <div class="book_bottom_btns">
                                    <a href="${pageContext.request.contextPath}/book/view.do?id=${wish.book_id}" class="btn_view_more">詳細を見る</a>
                                    <button type="button" onclick="deleteWish(${wish.wish_id})" class="btn_wish_sm" style="background:#666; color:#fff;">削除</button>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="no_data" style="padding: 50px 0; text-align: center; color: #999;">
                        関心図書がありません。
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </main>
</div>

<script>
    function deleteWish(id) {
        if(confirm("関心図書一覧から削除しますか？")) {
            location.href = "${pageContext.request.contextPath}/wish/delete.do?id=" + id;
        }
    }
</script>

<%@ include file="../footer.jsp" %>