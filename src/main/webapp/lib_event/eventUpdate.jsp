<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%-- 管理者チェック --%>
<c:if test="${sessionScope.userrole ne 'ADMIN'}">
    <script>
        alert("管理者のみアクセス可能です。");
        location.href = "list.do";
    </script>
</c:if>

<%@ include file="../header.jsp" %>

<div class="subvisual" style="height: 100px; background: #f4f7fa;">
    <div class="sub_inner" style="padding-top: 35px; text-align: center;">
        <h2 style="font-size: 24px; font-weight: 800;">行事情報の修正</h2>
    </div>
</div>

<div class="form_narrow_container" style="max-width: 800px; margin: 50px auto; padding: 0 20px;">
    <div class="form_narrow_card" style="background: #fff; padding: 40px; border: 1px solid #eee; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.05);">
        
        <form action="updatePro.do" method="post" enctype="multipart/form-data">
            <input type="hidden" name="id" value="${event.id}">
            <input type="hidden" name="old_imgfile" value="${event.imgfile}">

            <div class="input_row" style="margin-bottom: 20px;">
                <label style="display: block; font-weight: 700; margin-bottom: 10px;">行事タイトル</label>
                <input type="text" name="title" value="${event.title}" required style="width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px; font-size: 16px;">
            </div>

            <div class="input_grid" style="display: flex; gap: 20px; margin-bottom: 20px;">
                <div style="flex: 1;">
                    <label style="display: block; font-weight: 700; margin-bottom: 10px;">開始日</label>
                    <input type="date" name="start_date" value="${event.start_date}" required style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px;">
                </div>
                <div style="flex: 1;">
                    <label style="display: block; font-weight: 700; margin-bottom: 10px;">終了日</label>
                    <input type="date" name="end_date" value="${event.end_date}" required style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px;">
                </div>
            </div>

            <div class="input_row" style="margin-bottom: 20px;">
                <label style="display: block; font-weight: 700; margin-bottom: 10px;">バナー画像</label>
                
                <%-- 既存画像プレビュー --%>
                <c:if test="${not empty event.imgfile}">
                    <div style="margin-bottom: 10px; padding: 10px; background: #f9f9f9; font-size: 13px; color: #555; border-radius: 5px;">
                        現在のファイル : <strong>${event.imgfile}</strong>
                    </div>
                </c:if>
                
                <input type="file" name="imgfile" style="width: 100%; padding: 10px; background: #fcfcfc; border: 1px solid #ddd; border-radius: 5px;">
            </div>

            <div class="input_row" style="margin-bottom: 30px;">
                <label style="display: block; font-weight: 700; margin-bottom: 10px;">行事内容</label>
                <textarea name="content" style="width: 100%; height: 250px; padding: 15px; border: 1px solid #ddd; border-radius: 5px; resize: none; line-height: 1.5;">${event.content}</textarea>
            </div>

            <div class="btn_group" style="text-align: center; display: flex; gap: 10px; justify-content: center;">
                <button type="submit" style="padding: 15px 40px; background: #0081c9; color: #fff; border: none; border-radius: 5px; font-weight: 700; font-size: 16px; cursor: pointer;">修正完了</button>
                <button type="button" onclick="history.back();" style="padding: 15px 30px; background: #f1f3f5; color: #555; border: none; border-radius: 5px; font-weight: 600; cursor: pointer;">キャンセル</button>
            </div>
        </form>
    </div>
</div>

<%@ include file="../footer.jsp" %>