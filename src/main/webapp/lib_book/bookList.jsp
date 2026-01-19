<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<%@ include file="../header.jsp" %>

<div class="subvisual book-visual">
    <div class="sub_inner">
        <div class="sub_title">
            <h2>資料検索・利用</h2>
            <p>JSL統合図書館が保有する最新図書を確認して貸出してみてください。</p>
        </div>
    </div>
</div>

<div class="content_wrapper">
    <aside class="side_menu">
        <h3>資料タイプ</h3>
        <ul>
            <%-- [수정] DB 데이터와 일치하도록 keyword 파라미터를 일본어로 변경 --%>
            <li><a href="list.do" class="${empty param.keyword && param.type != 'category' ? 'active' : ''}">全図書</a></li>
            <li><a href="list.do?type=category&keyword=小説" class="${param.keyword == '小説' ? 'active' : ''}">小説</a></li>
            <li><a href="list.do?type=category&keyword=人文学" class="${param.keyword == '人文学' ? 'active' : ''}">人文学</a></li>
            <li><a href="list.do?type=category&keyword=科学" class="${param.keyword == '科学' ? 'active' : ''}">科学</a></li>
            <li><a href="list.do?type=category&keyword=自己啓発" class="${param.keyword == '自己啓発' ? 'active' : ''}">自己啓発</a></li>
        </ul>
    </aside>

    <main class="main_content">
        <div class="list_top_info">
            <div class="count">
                総登録図書 : <b>${totalCount}</b>冊
            </div>
            <div class="search">
                <form name="bookSearch" method="get" action="/book/list.do" onsubmit="return checkSearch();" class="list_search_form">
                    <select name="type">
                        <option value="all" ${param.type == 'all' ? 'selected' : ''}>全体</option>
                        <option value="title" ${param.type == 'title' ? 'selected' : ''}>図書名</option>
                        <option value="author" ${param.type == 'author' ? 'selected' : ''}>著者</option>
                    </select>
                    <%-- 검색어 입력 필드 --%>
                    <input type="text" name="keyword" value="${param.type == 'category' ? '' : param.keyword}" placeholder="検索語を入力してください">
                    <button type="submit">検索</button>
                </form>
            </div>
        </div>

        <div class="book_list_container">
            <c:choose>
                <c:when test="${not empty list}">
                    <c:forEach var="book" items="${list}">
                        <div class="book_item_row">
                            <div class="book_img_box">
                                <a href="${pageContext.request.contextPath}/book/view.do?id=${book.id}">
                                    <img src="${pageContext.request.contextPath}/uploads/${book.imgfile}" 
                                         onerror="this.src='${pageContext.request.contextPath}/img/no-image.png'" 
                                         alt="${book.title}">
                                </a>
                            </div>
                            
                            <div class="book_info_box">
                                <span class="tag_category">${book.category}</span>
                                <div class="book_sub_info">
                                    <span><b>登録番号</b> No.${book.id}</span>
                                    <%-- [수정] 상태값 비교를 일본어 DB 데이터('貸出可能')로 변경 --%>
                                    <span class="status ${book.status == '貸出可能' ? 'available' : 'unavailable'}">${book.status}</span>
                                </div>
                                
                                <h3><a href="${pageContext.request.contextPath}/book/view.do?id=${book.id}">${book.title}</a></h3>
                                
                                <div class="book_sub_info">
                                    <span><b>著者</b> ${book.author}</span>
                                    <span><b>出版社</b> ${book.publisher}</span>
                                    <span><b>発行年度</b> ${book.pub_year}年</span>
                                </div>
                                
                                <div class="book_sub_info" style="margin-top: -5px;">
                                    <span style="color: #888;"><b>ISBN</b> ${not empty book.isbn ? book.isbn : '情報なし'}</span>
                                </div>

                                <div class="book_desc_text">
                                    ${book.description}
                                </div>
                                
                                <div class="book_bottom_btns">
                                    <a href="${pageContext.request.contextPath}/book/view.do?id=${book.id}" class="btn_view_more">詳細を見る ></a>
                                    <button class="btn_wish_sm book_wish" data-bookid="${book.id}">❤️ 関心図書に追加</button>

                                    <%-- 관리자 전용 추천 버튼 --%>
                                    <c:if test="${sessionScope.userrole == 'ADMIN'}">
                                        <button type="button" onclick="toggleRecommend(this, ${book.id}, '${book.recommend}')"
                                                style="margin-left: 10px; padding: 8px 16px; border-radius: 4px; border: 1px solid #f39c12; 
                                                       background: ${book.recommend == 'Y' ? '#f39c12' : '#fff'}; 
                                                       color: ${book.recommend == 'Y' ? '#fff' : '#f39c12'}; 
                                                       cursor: pointer; font-weight: bold;">
                                            <c:choose>
                                                <c:when test="${book.recommend == 'Y'}">⭐ おすすめ中</c:when>
                                                <c:otherwise>☆ おすすめする</c:otherwise>
                                            </c:choose>
                                        </button>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="no_data">検索された図書結果がありません。</div>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="pagination">
            <c:if test="${startPage > 1}">
                <a href="/book/list.do?type=${param.type}&keyword=${param.keyword}&page=${startPage - 1}" class="prev_btn">&lt;</a>
            </c:if>
            
            <c:forEach begin="${startPage}" end="${endPage}" var="p">
                <a href="/book/list.do?type=${param.type}&keyword=${param.keyword}&page=${p}"
                   ${p == currentPage ? 'class="active"' : ''}>${p}</a>
            </c:forEach>
            
            <c:if test="${endPage < totalPages}">
                <a href="/book/list.do?type=${param.type}&keyword=${param.keyword}&page=${endPage + 1}" class="next_btn">&gt;</a>
            </c:if>
        </div>
        
        <div class="writer" style="text-align: right; margin-top: 20px;">
            <c:if test="${sessionScope.userrole == 'ADMIN'}">
                <button type="button" onclick="location.href='/book/write.do'" class="btn_view_more" style="background:#0081c9; color:#fff; border:none; cursor:pointer;">新規図書登録</button>
            </c:if>
        </div>
    </main>
</div>

<script>
    function checkSearch() {
        var form = document.bookSearch;
        if(form.keyword.value.trim() === "") {
            alert("検索語を入力してください。");
            form.keyword.focus();
            return false;
        }
        return true;
    }

    $(".book_wish").on("click", function() {
        var userid = "${sessionScope.userid}";
        var bookid = $(this).data("bookid");
        
        if(!userid) {
            alert("ログインが必要な機能です。");
            location.href = "${pageContext.request.contextPath}/mem/login.do";
            return;
        }
        
        $.ajax({
            type : 'post',
            data : {userid : userid, bookid : bookid},
            url : '${pageContext.request.contextPath}/wish/add.do',
            success : function(res) {
                var result = res.trim();
                
                if(result === "success") {
                    if(confirm("関心図書に追加されました。\n一覧を確認しますか？")) {
                         location.href = "${pageContext.request.contextPath}/wish/list.do";
                    }
                } else if(result === "already") {
                    alert("すでに関心図書に含まれている本です。");
                } else {
                    alert("エラーが発生しました。");
                }
            },
            error : function() {
                alert("サーバー通信中にエラーが発生しました。");
            }
        });
    });

    // 관리자 추천 상태 변경 AJAX
    function toggleRecommend(btn, bookId, currentStatus) {
        $.ajax({
            type: "post",
            url: "${pageContext.request.contextPath}/book/toggleRecommend.do",
            data: { id: bookId, status: currentStatus },
            success: function(res) {
                var result = res.trim();
                if(result === "Y") {
                    alert("おすすめ図書に選定されました。");
                    location.reload();
                } else if(result === "N") {
                    alert("おすすめが解除されました。");
                    location.reload();
                } else if(result === "auth_fail") {
                    alert("管理者権限が必要です。");
                } else {
                    alert("エラーが発生しました。");
                }
            },
            error: function() {
                alert("サーバー通信エラー");
            }
        });
    }
</script>

<%@ include file="../footer.jsp" %>