<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%-- 管理者権限チェック --%>
<c:if test="${sessionScope.userrole ne 'ADMIN'}">
    <script>
        alert("管理者のみアクセス可能です。");
        location.href = "${pageContext.request.contextPath}/main.do";
    </script>
</c:if>

<%@ include file="../header.jsp" %>

<div class="book_write_page">
    <div class="subvisual" style="height:120px; background:#f4f7fa;">
        <div class="sub_inner" style="padding-top:40px;">
            <h2 style="font-size:28px; font-weight:800; text-align:center;">📅 行事登録</h2>
        </div>
    </div>

    <div class="form_narrow_container">
        <div class="form_narrow_card">
            <%-- ファイルアップロードのためにenctype必須 --%>
            <form action="${pageContext.request.contextPath}/event/writePro.do" method="post" enctype="multipart/form-data">
                
                <div class="input_row">
                    <label>行事タイトル <span>*</span></label>
                    <input type="text" name="title" required class="large_input" placeholder="行事名を入力してください">
                </div>

                <div class="input_grid" style="display:flex; gap:20px; margin-bottom:20px;">
                    <div style="flex:1">
                        <label>開始日 <span>*</span></label>
                        <input type="date" name="start_date" required style="width:100%; padding:12px; border:1px solid #ddd; border-radius:5px;">
                    </div>
                    <div style="flex:1">
                        <label>終了日 <span>*</span></label>
                        <input type="date" name="end_date" required style="width:100%; padding:12px; border:1px solid #ddd; border-radius:5px;">
                    </div>
                </div>

                <div class="input_row">
                    <label>バナー画像</label>
                    <input type="file" name="imgfile" class="file_input" style="width:100%; padding:10px; border:1px solid #ddd; border-radius:5px;">
                    <p style="font-size:12px; color:#999; margin-top:5px;">* 横長の画像を推奨します。</p>
                </div>

                <%-- [追加] 行事詳細内容入力欄 --%>
                <div class="input_row" style="margin-top:25px;">
                    <label>行事詳細内容</label>
                    <textarea name="content" placeholder="行事内容を詳細に入力してください。" 
                              style="width:100%; height:300px; padding:15px; border:1px solid #ddd; border-radius:8px; resize:none; line-height:1.6; font-size:15px;"></textarea>
                </div>

                <div class="btn_group" style="margin-top:40px;">
                    <button type="submit" class="btn_submit">登録する</button>
                    <button type="button" onclick="history.back();" class="btn_cancel">キャンセル</button>
                </div>
            </form>
        </div>
    </div>
</div>

<%@ include file="../footer.jsp" %>