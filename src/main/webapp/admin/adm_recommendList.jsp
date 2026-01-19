<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<div class="subvisual" style="background: #2c3e50; height: 120px;">
    <div class="sub_inner">
        <div class="sub_title">
            <h2 style="color: #fff;">おすすめ図書管理</h2>
            <p style="color: #ccc;">メインページに表示されるおすすめ図書を管理します。</p>
        </div>
    </div>
</div>

<%-- [중요] CSS Scope 클래스: admin-recommend-page --%>
<div class="content_wrapper admin-recommend-page" style="max-width: 1200px; margin: 50px auto; padding: 0 20px;">
    
    <%-- [NEW] 페이지 헤더 래퍼 (제목 + 컨트롤바) --%>
    <div class="page_header_wrapper">
        
        <%-- 1. 제목 및 설명 영역 --%>
        <div class="page_title_area">
            <h3>⭐ 選定されたおすすめ図書リスト</h3>
            <p>現在メインページのスライドに表示されている図書リストです。</p>
        </div>

        <%-- 2. 컨트롤 바 (좌: 총권수 / 우: 버튼) --%>
        <div class="control_bar">
            <span class="total_count">
                現在、計 <b class="count-num">${totalCount}</b>冊が選定されました。
            </span>
            
            <a href="${pageContext.request.contextPath}/book/list.do" class="btn-add-fancy">
                <span>📚 図書を追加する</span>
            </a>
        </div>
    </div>

    <%-- 3. 테이블 영역 --%>
    <table style="width: 100%; border-collapse: collapse; text-align: center;">
        <thead>
            <tr style="height: 50px;">
                <th style="padding: 15px; width: 60px;">No.</th>
                <th style="padding: 15px; width: 100px;">画像</th>
                <th style="padding: 15px;">図書名</th>
                <th style="padding: 15px; width: 150px;">著者</th>
                <th style="padding: 15px; width: 120px;">カテゴリー</th>
                <th style="padding: 15px; width: 120px;">管理</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${not empty list}">
                    <c:forEach var="dto" items="${list}" varStatus="status">
                        <tr style="border-bottom: 1px solid #eee; height: 90px; background: #fff;">
                            <td style="color: #666;">${status.count}</td>
                            <td style="padding: 10px;">
                                <img src="${pageContext.request.contextPath}/uploads/${dto.imgfile}" 
                                     onerror="this.src='${pageContext.request.contextPath}/img/no-image.png'"
                                     style="width: 50px; height: 75px; object-fit: cover; border-radius: 4px; margin: 0 auto; box-shadow: 2px 2px 5px rgba(0,0,0,0.1);">
                            </td>
                            <td style="text-align: left; font-weight: bold; font-size: 16px;">
                                <a href="${pageContext.request.contextPath}/book/view.do?id=${dto.id}" style="color:#333; text-decoration: none;">
                                    ${dto.title}
                                </a>
                            </td>
                            <td style="color: #555;">${dto.author}</td>
                            <td>
                                <span style="background: #f0f7ff; color: #0081c9; padding: 6px 12px; border-radius: 20px; font-size: 13px; font-weight: 700;">
                                    ${dto.category}
                                </span>
                            </td>
                            <td>
                                <button type="button" onclick="toggleRecommend(this, ${dto.id}, 'Y')" 
                                        style="padding: 8px 16px; background: #fff; border: 1px solid #e74c3c; color: #e74c3c; border-radius: 6px; cursor: pointer; font-size: 13px; font-weight: bold; transition: all 0.2s;">
                                    おすすめ解除
                                </button>
                            </td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="6" style="padding: 80px 0; color: #999; text-align: center;">
                            <div style="font-size: 50px; margin-bottom: 20px;">📭</div>
                            選定されたおすすめ図書がありません。<br>
                            「図書を追加する」ボタンを押して、おすすめ図書を選定してください。
                        </td>
                    </tr>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>
</div>

<script>
    function toggleRecommend(btn, bookId, currentStatus) {
        if(!confirm("おすすめ状態を変更しますか？")) return;

        $.ajax({
            type: "post",
            url: "${pageContext.request.contextPath}/book/toggleRecommend.do",
            data: { id: bookId, status: currentStatus },
            success: function(res) {
                var result = res.trim();
                if(result === "Y" || result === "N") {
                    // 성공 시 새로고침하여 목록 갱신
                    location.reload(); 
                } else if(result === "auth_fail") {
                    alert("管理者権限が必要です。");
                } else {
                    alert("処理中にエラーが発生しました。");
                }
            },
            error: function() {
                alert("サーバー通信エラー");
            }
        });
    }
</script>

<%@ include file="../footer.jsp" %>