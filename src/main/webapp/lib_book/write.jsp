<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../header.jsp" %>

<div class="book_write_page">
    <div class="subvisual">
        <div class="sub_inner">
            <div class="sub_title">
                <h2>図書管理</h2>
                <p>JSL統合図書館の新しい知識をシステムに登録します。</p>
            </div>
        </div>
    </div>

    <div class="content_wrapper">
        <aside class="side_menu">
            <h3>管理者メニュー</h3>
            <ul>
                <li><a href="${pageContext.request.contextPath}/book/list.do">図書目録管理</a></li>
                <li><a href="${pageContext.request.contextPath}/book/write.do" class="active">新規図書登録</a></li>
                <li><a href="#">貸出状況管理</a></li>
                <li><a href="#">会員管理</a></li>
            </ul>
        </aside>

        <main class="main_content">
            <div class="list_top_info">
                <h3 class="write_title">📘 新規図書登録</h3>
            </div>

            <div class="write_card">
                <form action="${pageContext.request.contextPath}/book/writePro.do" method="post" enctype="multipart/form-data">
                    
                    <div class="input_row">
                        <label>図書タイトル <span>*</span></label>
                        <input type="text" name="title" required placeholder="登録する図書の全体タイトルを入力してください" class="large_input">
                    </div>

                    <div class="input_grid col-3">
                        <div class="grid_item">
                            <label>著者 <span>*</span></label>
                            <input type="text" name="author" required placeholder="著者名を入力">
                        </div>
                        <div class="grid_item">
                            <label>出版社</label>
                            <input type="text" name="publisher" placeholder="出版社名を入力">
                        </div>
                        <div class="grid_item">
                            <label>発行年度</label>
                            <input type="number" name="pub_year" placeholder="例: 2024" min="1000" max="2099">
                        </div>
                    </div>

                    <div class="input_grid col-3">
                        <div class="grid_item">
                            <label>ISBN</label>
                            <input type="text" name="isbn" placeholder="ISBN 13桁を入力">
                        </div>
                        <div class="grid_item">
                            <label>ジャンル/カテゴリー</label>
                            <select name="category">
                                <option value="小説">小説</option>
                                <option value="人文学">人文学</option>
                                <option value="科学">科学</option>
                                <option value="自己啓発">自己啓発</option>
                                <option value="経済/経営">経済/経営</option>
                            </select>
                        </div>
                        <div class="grid_item">
                            <label>図書表紙画像</label>
                            <input type="file" name="imgfile" class="file_input">
                        </div>
                    </div>

                    <div class="input_row">
                        <label>図書詳細説明</label>
                        <textarea name="description" placeholder="図書のあらすじや核心内容を入力してください。"></textarea>
                    </div>

                    <input type="hidden" name="status" value="貸出可能">
                    <input type="hidden" name="recommend" value="N">

                    <div class="btn_group">
                        <button type="submit" class="btn_submit">図書を登録する</button>
                        <button type="button" onclick="location.href='list.do'" class="btn_cancel">キャンセル</button>
                    </div>
                </form>
            </div>
        </main>
    </div>
</div>