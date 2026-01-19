<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<div class="book_write_page">
    <div class="subvisual">
        <div class="sub_inner">
            <div class="sub_title">
                <h2>図書情報修正</h2>
                <p>No.${book.id} 図書の情報を修正します。</p>
            </div>
        </div>
    </div>

    <div class="form_narrow_container">
        <div class="form_narrow_card">
            <form action="updatePro.do" method="post" enctype="multipart/form-data">
                <input type="hidden" name="id" value="${book.id}">
                <input type="hidden" name="old_imgfile" value="${book.imgfile}">

                <div class="input_row">
                    <label>図書タイトル <span>*</span></label>
                    <input type="text" name="title" value="${book.title}" required class="large_input">
                </div>

                <div class="input_grid col-3">
                    <div class="grid_item">
                        <label>著者 <span>*</span></label>
                        <input type="text" name="author" value="${book.author}" required>
                    </div>
                    <div class="grid_item">
                        <label>出版社</label>
                        <input type="text" name="publisher" value="${book.publisher}">
                    </div>
                    <div class="grid_item">
                        <label>発行年度</label>
                        <input type="number" name="pub_year" value="${book.pub_year}" min="1000" max="2099">
                    </div>
                </div>

                <div class="input_grid col-3">
                    <div class="grid_item">
                        <label>ISBN</label>
                        <input type="text" name="isbn" value="${book.isbn}">
                    </div>
                    <div class="grid_item">
                        <label>ジャンル/カテゴリー</label>
                        <select name="category">
                            <option value="소설" ${book.category == '소설' ? 'selected' : ''}>小説</option>
                            <option value="인문" ${book.category == '인문' ? 'selected' : ''}>人文学</option>
                            <option value="과학" ${book.category == '과학' ? 'selected' : ''}>科学</option>
                            <option value="자기계발" ${book.category == '자기계발' ? 'selected' : ''}>自己啓発</option>
                        </select>
                    </div>
                    <div class="grid_item">
                        <label>貸出状態</label>
                        <select name="status">
                            <option value="대출가능" ${book.status == '대출가능' ? 'selected' : ''}>貸出可能</option>
                            <option value="대출중" ${book.status == '대출중' ? 'selected' : ''}>貸出中</option>
                            <option value="예약중" ${book.status == '예약중' ? 'selected' : ''}>予約中</option>
                        </select>
                    </div>
                </div>

                <div class="input_row">
                    <label>図書表紙画像</label>
                    <div style="margin-bottom: 10px; background: #f9f9f9; padding: 10px; border-radius: 6px; font-size: 13px; color: #666;">
                        現在のファイル: <strong>${book.imgfile}</strong>
                    </div>
                    <input type="file" name="imgfile" class="file_input">
                </div>

                <div class="input_row">
                    <label>図書詳細説明</label>
                    <textarea name="description">${book.description}</textarea>
                </div>

                <div class="btn_group">
                    <button type="submit" class="btn_submit">修正する</button>
                    <button type="button" onclick="history.back();" class="btn_cancel">キャンセル</button>
                </div>
            </form>
        </div>
    </div>
</div>
<%@ include file="../footer.jsp" %>