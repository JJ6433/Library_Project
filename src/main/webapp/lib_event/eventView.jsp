<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<div class="subvisual" style="height: 100px; background: #fafafa;"></div>

<div class="container" style="max-width: 1100px; margin: 50px auto; padding: 0 20px;">
    
    <%-- 上部ヘッダー --%>
    <div class="view-header" style="border-bottom: 2px solid #333; padding-bottom: 20px; margin-bottom: 40px;">
        <span style="color: #0081c9; font-weight: bold; font-size: 14px;">図書館行事</span>
        <h2 style="font-size: 28px; font-weight: 800; margin-top: 10px;">${event.title}</h2>
        <div style="margin-top: 15px; color: #666; font-size: 14px;">
            <span>📅 期間 : ${event.start_date} ~ ${event.end_date}</span>
        </div>
    </div>

    <%-- 本文領域: Flexboxを使用して左右配置 --%>
    <div class="view-body" style="display: flex; gap: 40px; align-items: flex-start;">
        
        <%-- 1. 左側: 画像領域 --%>
        <c:if test="${not empty event.imgfile}">
            <div class="left-img-box" style="flex: 0 0 350px;">
                <img src="${pageContext.request.contextPath}/uploads/${event.imgfile}" 
                     style="width: 100%; border-radius: 12px; box-shadow: 0 5px 15px rgba(0,0,0,0.08); display: block;">
            </div>
        </c:if>

        <%-- 2. 右側: テキストおよび申込ボタン --%>
        <div class="right-text-box" style="flex: 1; min-height: 400px; display: flex; flex-direction: column;">
            
            <div style="font-size: 16px; line-height: 1.8; color: #333; flex: 1;">
                <div style="white-space: pre-wrap; word-break: break-all;">${event.content}</div>
            </div>

            <%-- [追加] 参加申込ボックス --%>
            <div class="apply-box" style="margin-top: 30px; padding: 20px; background: #f8f9fa; border-radius: 10px; border: 1px solid #eee;">
                <h4 style="margin: 0 0 10px 0; font-size: 16px;">📢 プログラム参加申込</h4>
                <p style="font-size: 13px; color: #666; margin-bottom: 15px;">ログイン後に申し込むことができ、申込履歴はマイページで確認できます。</p>
                
                <button type="button" onclick="applyEvent(${event.id})" 
                        style="width: 100%; padding: 15px; background: #0081c9; color: #fff; border: none; border-radius: 6px; font-weight: bold; font-size: 16px; cursor: pointer; transition: 0.2s;">
                    参加申込
                </button>
            </div>

        </div>

    </div>

    <%-- 下段ボタングループ --%>
    <div class="btn-group" style="border-top: 1px solid #ddd; margin-top: 50px; padding-top: 30px; display: flex; justify-content: space-between;">
        <a href="list.do" style="padding: 12px 25px; background: #666; color: #fff; border-radius: 5px; font-size: 15px;">一覧へ</a>
        
        <%-- 管理者機能 --%>
        <c:if test="${sessionScope.userrole == 'ADMIN'}">
            <div style="display: flex; gap: 8px;">
                <%-- [追加] 申込者名簿確認ボタン --%>
                <a href="applicantList.do?event_id=${event.id}" 
                   style="padding: 12px 20px; background: #2c3e50; color: #fff; border-radius: 5px; font-weight: bold;">
                   👥 申込者名簿確認
                </a>

                <a href="update.do?id=${event.id}" style="padding: 12px 25px; background: #0081c9; color: #fff; border-radius: 5px;">修正</a>
                <button onclick="deleteEvent(${event.id})" style="padding: 12px 25px; background: #fff; border: 1px solid #e74c3c; color: #e74c3c; border-radius: 5px; cursor: pointer;">削除</button>
            </div>
        </c:if>
    </div>
</div>

<script>
    // [1] 行事削除
    function deleteEvent(id) {
        if(confirm("本当にこの行事を削除しますか？")) {
            location.href = "delete.do?id=" + id;
        }
    }

    // [2] 参加申込 AJAX
    function applyEvent(eventId) {
        // ログイン状態チェック (JSP変数活用)
        var userid = "${sessionScope.userid}";
        if(userid == "") {
            if(confirm("ログインが必要なサービスです。\nログインページに移動しますか？")) {
                location.href = "${pageContext.request.contextPath}/mem/login.do";
            }
            return;
        }

        if(confirm("このプログラムに参加を申し込みますか？")) {
            $.ajax({
                type: "post",
                url: "${pageContext.request.contextPath}/event/apply.do",
                data: { event_id: eventId },
                success: function(res) {
                    var result = res.trim();
                    if(result === "success") {
                        alert("申込が完了しました！");
                    } else if(result === "already") {
                        alert("すでに申し込んだプログラムです。");
                    } else if(result === "login_needed") {
                        alert("ログインが必要です。");
                        location.href = "${pageContext.request.contextPath}/mem/login.do";
                    } else {
                        alert("申込処理に失敗しました。");
                    }
                },
                error: function() {
                    alert("サーバー通信エラー");
                }
            });
        }
    }
</script>

<%@ include file="../footer.jsp" %>