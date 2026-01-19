// [1] ログイン有効性チェック関数（既存維持）
function check() {
    if(!my.userid.value) {
        alert("IDを入力してください");
        my.userid.focus();
        return false;
    }
    if(!my.password.value) {
        alert("パスワードを入力してください");
        my.password.focus();
        return false;
    }
    return true;
}

$(function() { 
    // [2] メニュースライド効果（既存維持）
    $(".gnb_group > .gnb > .nav_1depth > li").hover(function() {
        $(this).children(".nav_2depth").stop().slideDown();
    }, function() {
        $(".nav_2depth").stop().slideUp();
    });

    // [3] ID重複チェック（修正済み）
    // blur時に強制focus()を除去し、Tabキー移動を可能にする
    $("#userid").blur(function() {
        let userid = $("#userid").val().trim();
        if(!userid) {
            $(".userid-msg").html("<span style='color:#f00'>IDを入力してください</span>");
            return; // 強制focus()を除去し、Tab移動許可
        }
        
        $.ajax({
            type: "POST",
            url: "/mem/checkId.do", // MemberServiceパスと一致させる
            data: { userid: userid },
            success: function(result) {
                // resultが "fail"なら重複、 "ok"なら使用可能
                if(result.trim() == "fail"){ 
                    $(".userid-msg").html("<span style='color:#f00'>既に使用されているIDです。</span>");
                } else {
                    $(".userid-msg").html("<span style='color:#00f'>使用可能なIDです。</span>");
                }
            },
            error: function() {
                // [重要] alert("エラー発生")を除去し、Tabキーポップアップ防止
                console.log("ID重複チェック通信失敗");
            }
        });
    });

    // [4] その他入力フィールドメッセージ処理（強制focus除去）
    $("#password, #pw2, #email, #phone, #writer").blur(function() {
        let val = $(this).val().trim();
        let msgId = "." + $(this).attr("id") + "-msg";
        if(!val) {
            $(msgId).html("<span style='color:#f00'>必須入力項目です。</span>");
        } else {
            $(msgId).text("");
        }
    });

    // [5] パスワード一致確認（既存維持）
    $("#pw2").blur(function() {
        let pw1 = $("#password").val();
        let pw2 = $("#pw2").val();
        if(pw1 !== "" && pw1 !== pw2) {
            $(".pw2-msg").html("<span style='color:#f00'>パスワードが一致しません。</span>");
        }
    });

    // [6] ログイン処理（修正済み）
    $("#btn-login").click(function() {
        let userid = $("#loginUserid").val();
        let password = $("#password").val();
        
        if(!userid || !password) {
            $("#errmsg").html("<span style='color:#f00'>IDとパスワードを入力してください</span>");
            return;
        }

        $.ajax({
            type: "POST",
            url: "/mem/loginAction.do", // MemberServiceパスと一致させる
            data: { userid: userid, userpw: password },
            success: function(result) {
                if(result.trim() == "success") {
                    if($("#saveid").is(":checked")) {
                        $.cookie("saveid", userid, {expires: 7, path: "/"});
                    } else {
                        $.removeCookie("saveid", {path: "/"});
                    }
                    location.href = "/";
                } else {
                    $("#errmsg").html("<span style='color:#f00'>IDまたはパスワードを確認してください</span>");
                }
            },
            error: function() {
                console.log("ログイン通信失敗");
            }
        });
    });

    // [7] クッキー処理（既存維持）
    if($.cookie("saveid")) {
        $("#loginUserid").val($.cookie("saveid"));
        $("#saveid").prop("checked", true);
    }
});