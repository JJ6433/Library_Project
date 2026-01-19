<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../header.jsp" %>

<div class="subvisual" style="height: 100px; background: #fafafa;"></div>

<div class="container" style="max-width: 800px; margin: 50px auto; padding: 0 20px;">
    <h2 style="font-size: 24px; margin-bottom: 20px;">質問作成</h2>
    
    <form action="writePro.do" method="post">
        <div style="margin-bottom: 20px;">
            <label style="display: block; font-weight: bold; margin-bottom: 5px;">タイトル</label>
            <input type="text" name="subject" required style="width: 100%; padding: 15px; border: 1px solid #ddd; border-radius: 5px;">
        </div>
        <div style="margin-bottom: 20px;">
            <label style="display: block; font-weight: bold; margin-bottom: 5px;">内容</label>
            <textarea name="content" required style="width: 100%; height: 300px; padding: 15px; border: 1px solid #ddd; border-radius: 5px; resize: none;"></textarea>
        </div>
        
        <div style="text-align: center; gap: 10px; display: flex; justify-content: center;">
            <button type="submit" style="padding: 12px 30px; background: #0081c9; color: #fff; border: none; border-radius: 5px; cursor: pointer; font-size: 16px;">登録する</button>
            <button type="button" onclick="history.back()" style="padding: 12px 30px; background: #f1f1f1; border: 1px solid #ddd; border-radius: 5px; cursor: pointer; font-size: 16px;">キャンセル</button>
        </div>
    </form>
</div>

<%@ include file="../footer.jsp" %>