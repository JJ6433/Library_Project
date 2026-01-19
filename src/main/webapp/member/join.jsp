<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<div class="subvisual">
    <div class="sub_inner">
        <div class="sub_title">
            <h2>会員登録</h2>
            <p>JSL統合図書館の会員になって、様々なサービスをご利用ください。</p>
        </div>
    </div>
</div>

<div class="content_wrapper" style="justify-content: center; padding: 60px 0;">
    <div class="join_container" style="width: 500px; background: #fff; padding: 40px; border: 1px solid #eee; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.05);">
        <form id="joinForm" onsubmit="return false;">
            <div class="form_group" style="margin-bottom: 20px;">
                <label style="display: block; font-weight: 700; margin-bottom: 8px;">名前</label>
                <input type="text" name="username" id="username" placeholder="名前を入力してください" style="width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px;">
            </div>

            <div class="form_group" style="margin-bottom: 20px;">
                <label style="display: block; font-weight: 700; margin-bottom: 8px;">ID</label>
                <div style="display: flex; gap: 10px;">
                    <input type="text" name="userid" id="userid" placeholder="IDを入力してください" style="flex: 1; padding: 12px; border: 1px solid #ddd; border-radius: 5px;">
                    <button type="button" onclick="checkId();" style="padding: 0 15px; background: #333; color: #fff; border: none; border-radius: 5px; cursor: pointer; font-size: 13px;">重複確認</button>
                </div>
                <input type="hidden" id="idChecked" value="N">
            </div>

            <div class="form_group" style="margin-bottom: 20px;">
                <label style="display: block; font-weight: 700; margin-bottom: 8px;">パスワード</label>
                <input type="password" name="userpw" id="userpw" placeholder="パスワードを入力してください" style="width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px;">
            </div>

            <div class="form_group" style="margin-bottom: 20px;">
                <label style="display: block; font-weight: 700; margin-bottom: 8px;">パスワード確認</label>
                <input type="password" id="userpw_chk" placeholder="パスワードをもう一度入力してください" style="width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px;">
            </div>

            <div class="form_group" style="margin-bottom: 30px;">
                <label style="display: block; font-weight: 700; margin-bottom: 8px;">連絡先</label>
                <input type="text" name="userphone" id="userphone" placeholder="連絡先を入力してください" style="width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px;">
            </div>

            <button type="button" onclick="joinSubmit();" style="width: 100%; padding: 15px; background: #0081c9; color: #fff; border: none; border-radius: 5px; font-size: 16px; font-weight: 700; cursor: pointer;">会員登録申請</button>
        </form>
    </div>
</div>

<script>
// 아이디 중복 확인
function checkId() {
    var userid = $("#userid").val().trim();
    if(userid === "") {
        alert("IDを入力してください。");
        return;
    }
    
    $.ajax({
        url: "${pageContext.request.contextPath}/mem/checkId.do",
        type: "post",
        data: {userid: userid},
        success: function(res) {
            if(res.trim() === "ok") {
                alert("使用可能なIDです。");
                $("#idChecked").val("Y");
                $("#userid").attr("readonly", true).css("background", "#f4f4f4");
            } else {
                alert("既に使用されているIDです。");
                $("#idChecked").val("N");
                $("#userid").val("").focus();
            }
        },
        error: function(xhr, status, error) {
            // [중요] 기존에 alert("에러발생")이 있었다면 반드시 삭제하거나 아래처럼 console.log로 대체하세요.
            console.log("ID重複確認中に通信エラー発生");
        }
    });
}

// 회원가입 전송
function joinSubmit() {
    var name = $("#username").val().trim();
    var id = $("#userid").val().trim();
    var pw = $("#userpw").val().trim();
    var pw2 = $("#userpw_chk").val().trim();
    var phone = $("#userphone").val().trim();
    var idChecked = $("#idChecked").val();

    if(!name) { alert("名前を入力してください。"); $("#username").focus(); return; }
    if(!id) { alert("IDを入力してください。"); $("#userid").focus(); return; }
    if(idChecked !== "Y") { alert("IDの重複確認を行ってください。"); return; }
    if(!pw) { alert("パスワードを入力してください。"); $("#userpw").focus(); return; }
    if(pw !== pw2) { alert("パスワードが一致しません。"); $("#userpw_chk").focus(); return; }
    if(!phone) { alert("連絡先を入力してください。"); $("#userphone").focus(); return; }

    $.ajax({
        url: "${pageContext.request.contextPath}/mem/joinAction.do",
        type: "post",
        data: $("#joinForm").serialize(),
        success: function(res) {
            if(res.trim() === "success") {
                alert("おめでとうございます！会員登録が完了しました。");
                location.href = "${pageContext.request.contextPath}/index.jsp";
            } else {
                alert("登録処理中にエラーが発生しました。");
            }
        },
        error: function(xhr, status, error) {
            // [중요] 모든 alert("에러발생") 문구를 제거했습니다.
            console.log("会員登録リクエスト中に通信エラー発生");
        }
    });
}
</script>

<%@ include file="../footer.jsp" %>