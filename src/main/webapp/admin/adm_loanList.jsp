<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<div class="subvisual" style="background: #2c3e50; height: 120px;">
    <div class="sub_inner">
        <div class="sub_title">
            <h2 style="color: #fff;">[管理者] 貸出管理</h2>
            <p style="color: #ccc;">会員の貸出状況を照会し、返却処理を行うことができます。</p>
        </div>
    </div>
</div>

<div class="content_wrapper" style="max-width: 1200px; margin: 50px auto; padding: 0 20px;">
    
    <div class="list_top_info" style="border-bottom: 2px solid #333; padding-bottom: 15px; margin-bottom: 30px; display: flex; justify-content: space-between; align-items: flex-end;">
        <h3 style="margin: 0; font-size: 20px;">📋 全貸出リスト</h3>
        <span style="font-size: 15px;">計 <b>${totalCount}</b>件</span>
    </div>

    <table style="width: 100%; border-collapse: collapse; text-align: center; border-top: 2px solid #333;">
        <thead>
            <tr style="background: #f8f9fa; border-bottom: 1px solid #ddd; color: #333;">
                <th style="padding: 15px; width: 60px;">No.</th>
                <th style="padding: 15px; width: 120px;">会員ID</th>
                <th style="padding: 15px; text-align: left;">図書名</th>
                <th style="padding: 15px; width: 120px;">貸出日</th>
                <th style="padding: 15px; width: 120px;">返却予定日</th>
                <th style="padding: 15px; width: 100px;">状態</th>
                <th style="padding: 15px; width: 100px;">管理</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${not empty list}">
                    <c:forEach var="dto" items="${list}">
                        <tr style="border-bottom: 1px solid #eee;">
                            <td style="padding: 15px; color: #666;">${dto.loan_id}</td>
                            <td style="padding: 15px; font-weight: bold; color: #2c3e50;">${dto.member_id}</td>
                            <td style="padding: 15px; text-align: left;">
                                <a href="${pageContext.request.contextPath}/book/view.do?id=${dto.book_id}" style="color: #333; text-decoration: none; font-weight: 500;">
                                    ${dto.title}
                                </a>
                                <div style="font-size: 12px; color: #888; margin-top: 4px;">著者: ${dto.author}</div>
                            </td>
                            <td style="padding: 15px; color: #555;">${dto.loan_date}</td>
                            <td style="padding: 15px; color: #d32f2f;">${dto.return_date}</td>
                            <td style="padding: 15px;">
                                <c:choose>
                                    <c:when test="${dto.return_status == 'N'}">
                                        <span style="color: #fff; background: #0081c9; padding: 4px 8px; border-radius: 4px; font-size: 12px;">貸出中</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color: #fff; background: #999; padding: 4px 8px; border-radius: 4px; font-size: 12px;">返却完了</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td style="padding: 15px;">
                                <c:if test="${dto.return_status == 'N'}">
                                    <button type="button" onclick="returnBook(${dto.loan_id}, ${dto.book_id})" 
                                            style="padding: 6px 12px; background: #333; color: #fff; border: none; border-radius: 4px; cursor: pointer; font-size: 12px;">
                                        返却処理
                                    </button>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="7" style="padding: 50px; color: #999;">貸出履歴がありません。</td>
                    </tr>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>
</div>

<script>
    function returnBook(loanId, bookId) {
        if(confirm("該当図書を返却処理しますか？")) {
            $.ajax({
                type: "post",
                url: "${pageContext.request.contextPath}/loan/return.do",
                data: { 
                    loan_id: loanId,
                    book_id: bookId 
                },
                success: function(res) {
                    if(res.trim() === "success") {
                        alert("正常に返却処理されました。");
                        location.reload();
                    } else {
                        alert("返却処理に失敗しました。");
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