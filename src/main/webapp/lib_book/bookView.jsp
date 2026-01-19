<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<div class="subvisual book-visual">
    <div class="sub_inner">
        <div class="sub_title">
            <h2>図書詳細情報</h2>
            <p>選択した図書の詳細情報を確認してください。</p>
        </div>
    </div>
</div>

<div class="view_detail_container">
    <div class="view_detail_card">
        
        <div class="view_image" style="flex: 0 0 280px;">
            <img src="${pageContext.request.contextPath}/uploads/${book.imgfile}" 
                 onerror="this.src='${pageContext.request.contextPath}/img/no-image.png'" 
                 style="width: 100%; border-radius: 12px; box-shadow: 10px 10px 30px rgba(0,0,0,0.1);">
        </div>

        <div class="view_info" style="flex: 1;">
            <div class="book_meta" style="margin-bottom: 25px; display: flex; align-items: center; justify-content: space-between;">
                <div>
                    <span class="category" style="background: #f0f7ff; color: #0081c9; padding: 6px 14px; border-radius: 6px; font-weight: bold; font-size: 13px;">${book.category}</span>
                    <span class="status ${book.status == '대출가능' ? 'available' : 'unavailable'}" style="margin-left: 8px;">${book.status}</span>
                </div>
                <span style="color: #bbb; font-size: 13px;">No.${book.id}</span>
            </div>
            
            <h3 style="font-size: 30px; font-weight: 800; margin-bottom: 30px; color: #111; line-height: 1.3;">${book.title}</h3>
            
            <table style="width: 100%; border-collapse: collapse; margin-bottom: 35px; border-top: 1.5px solid #111;">
                <tr style="border-bottom: 1px solid #f2f2f2;">
                    <th style="text-align: left; padding: 15px; color: #777; width: 100px; background: #fafafa; font-size: 14px;">著者</th>
                    <td style="padding: 15px; font-size: 15px; color: #333;">${book.author}</td>
                </tr>
                <tr style="border-bottom: 1px solid #f2f2f2;">
                    <th style="text-align: left; padding: 15px; color: #777; background: #fafafa; font-size: 14px;">出版社</th>
                    <td style="padding: 15px; font-size: 15px; color: #333;">${book.publisher}</td>
                </tr>
                <tr style="border-bottom: 1px solid #f2f2f2;">
                    <th style="text-align: left; padding: 15px; color: #777; background: #fafafa; font-size: 14px;">発行年度</th>
                    <td style="padding: 15px; font-size: 15px; color: #333;">${book.pub_year}年</td>
                </tr>
                <tr style="border-bottom: 1px solid #f2f2f2;">
                    <th style="text-align: left; padding: 15px; color: #777; background: #fafafa; font-size: 14px;">ISBN</th>
                    <td style="padding: 15px; font-size: 15px; color: #333;">
                        <c:choose>
                            <c:when test="${not empty book.isbn}">${book.isbn}</c:when>
                            <c:otherwise><span style="color:#ccc;">情報なし</span></c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </table>

            <div class="description_box" style="margin-bottom: 40px;">
                <h4 style="color: #333; margin-bottom: 12px; font-size: 16px; font-weight: 700;">📖 図書紹介</h4>
                <div style="line-height: 1.7; color: #666; font-size: 15px; background: #f8f9fa; padding: 25px; border-radius: 12px; min-height: 120px; border: 1px solid #f0f0f0;">
                    ${book.description}
                </div>
            </div>

            <div class="view_actions" style="display: flex; gap: 12px;">
                <%-- [1] 대출 버튼 로직 --%>
                <c:choose>
                    <c:when test="${book.status == '대출가능'}">
                        <button type="button" id="btn_checkout" style="flex: 2; padding: 15px; border: none; background: #0081c9; color: #fff; cursor: pointer; border-radius: 8px; font-weight: bold; font-size: 16px;">
                            📚 貸出する
                        </button>
                    </c:when>
                    <c:otherwise>
                        <button type="button" disabled style="flex: 2; padding: 15px; border: none; background: #ccc; color: #666; cursor: not-allowed; border-radius: 8px; font-weight: bold; font-size: 16px;">
                            🚫 貸出不可 (${book.status})
                        </button>
                    </c:otherwise>
                </c:choose>

                <%-- [2] 관심도서 버튼 --%>
                <button type="button" class="btn_wish" style="flex: 1; padding: 15px; border: 1px solid #0081c9; background: #fff; color: #0081c9; cursor: pointer; border-radius: 8px; font-weight: bold; font-size: 15px;">
                    ❤️ 関心図書
                </button>
                
                <%-- [3] 목록 버튼 --%>
                <button type="button" onclick="location.href='list.do'" style="flex: 1; padding: 15px; border: 1px solid #ddd; background: #f8f9fa; color: #333; cursor: pointer; border-radius: 8px; font-weight: bold; font-size: 15px;">
                    一覧へ
                </button>
            </div>

            <c:if test="${sessionScope.userrole == 'ADMIN'}">
                <div class="admin_actions" style="display: flex; gap: 8px; justify-content: flex-end; border-top: 1px solid #eee; margin-top: 30px; padding-top: 20px;">
                    <button type="button" onclick="location.href='update.do?id=${book.id}'" 
                            style="padding: 8px 16px; background: #f8f9fa; color: #666; border: 1px solid #ddd; border-radius: 4px; font-size: 13px; cursor: pointer; font-weight: 500;">情報修正</button>
                    <button type="button" onclick="deleteBook(${book.id})" 
                            style="padding: 8px 16px; background: #fff; color: #e74c3c; border: 1px solid #e74c3c; border-radius: 4px; font-size: 13px; cursor: pointer; font-weight: 500;">図書削除</button>
                </div>
            </c:if>
        </div>
    </div>
</div>

<script>
    var userid = "${sessionScope.userid}"; // 세션 아이디 전역 변수 설정

    // [1] 도서 삭제 (관리자)
    function deleteBook(id) {
        if(confirm("本当にこの図書を削除しますか？\n削除されたデータは復元できません。")) {
            location.href = "delete.do?id=" + id;
        }
    }

    // [2] 대출하기 버튼 동작
    $("#btn_checkout").on("click", function() {
        var bookid = "${book.id}";
        
        // 로그인 체크
        if(!userid) {
            if(confirm("ログインが必要なサービスです。\nログインしますか？")) {
                location.href = "${pageContext.request.contextPath}/mem/login.do";
            }
            return;
        }
        
        if(confirm("この図書を貸出しますか？\n(貸出期間: 14日)")) {
            $.ajax({
                type: "post",
                url: "${pageContext.request.contextPath}/loan/checkout.do",
                data: { bookid: bookid },
                success: function(res) {
                    var result = res.trim();
                    if(result === "success") {
                        alert("貸出処理が完了しました。");
                        location.reload(); // 상태 업데이트를 위해 새로고침
                    } else if(result === "fail_status") {
                        alert("すでに貸出中の図書です。");
                        location.reload();
                    } else if(result === "fail_limit") {
                        // [추가] 대출 한도 초과 알림
                        alert("貸出限度を超過しました。\n(1人あたり最大2冊まで貸出可能です。)");
                    } else {
                        alert("貸出処理に失敗しました。");
                    }
                },
                error: function() {
                    alert("サーバー通信中にエラーが発生しました。");
                }
            });
        }
    });

    // [3] 관심도서 담기 버튼 동작
    $(".btn_wish").on("click", function() {
        var bookid = "${book.id}";
        
        // 로그인 체크
        if(!userid) {
            if(confirm("ログインが必要なサービスです。\nログインしますか？")) {
                location.href = "${pageContext.request.contextPath}/mem/login.do";
            }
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
</script>

<%@ include file="../footer.jsp" %>