<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../header.jsp" %>

<div class="subvisual">
    <div class="sub_title">
        <h2>ログイン</h2>
        <p>サービス利用のためにIDとパスワードを入力してください。</p>
    </div>
</div>

<div class="content_wrapper" style="justify-content: center; padding: 40px 0;">
    <div class="join_container" style="width: 400px; padding: 40px; background:#fff; border-radius:15px; border:1px solid #eee; box-shadow: 0 10px 30px rgba(0,0,0,0.05);">
        <form id="loginForm" onsubmit="return false;">
            <div class="form_group" style="margin-bottom: 20px;">
                <input type="text" id="userid" name="userid" placeholder="ID" style="width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px;">
            </div>
            <div class="form_group" style="margin-bottom: 30px;">
                <input type="password" id="userpw" name="userpw" placeholder="パスワード" style="width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px;">
            </div>
            <button type="button" onclick="login();" style="width: 100%; padding: 15px; background: #0081c9; color: #fff; border: none; border-radius: 5px; font-weight: 700; cursor: pointer;">ログイン</button>
        </form>
    </div>
</div>

<script>
function login() {
    const userid = $("#userid").val().trim();
    const userpw = $("#userpw").val().trim();
    
    if(!userid || !userpw) {
        alert("IDとパスワードを両方入力してください。");
        return;
    }

    $.ajax({
        url: "${pageContext.request.contextPath}/mem/loginAction.do",
        type: "post",
        data: { userid: userid, userpw: userpw },
        success: function(res) {
            if(res.trim() === "success") {
                location.href = "${pageContext.request.contextPath}/index.jsp";
            } else {
                alert("IDまたはパスワードが一致しません。");
            }
        },
        error: function(xhr, status, error) {
            // [수정] alert("에러발생")을 지우고 콘솔 출력으로 변경
            // 이렇게 하면 Tab키를 눌러 통신이 끊겨도 사용자에게 팝업이 뜨지 않습니다.
            console.log("通信エラー発生: " + error);
        }
    });
}

// [추가] 엔터키를 눌렀을 때도 로그인이 실행되도록 설정
$(document).ready(function() {
    $("#userid, #userpw").keydown(function(key) {
        if (key.keyCode == 13) { // 엔터키
            login();
        }
    });
});
</script>

<%@ include file="../footer.jsp" %>