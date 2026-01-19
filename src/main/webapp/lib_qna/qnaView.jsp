<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<div class="subvisual" style="height: 100px; background: #fafafa;"></div>

<div class="container" style="max-width: 900px; margin: 50px auto; padding: 0 20px;">

    <%-- 1. 질문 영역 --%>
    <div style="border: 1px solid #ddd; border-radius: 10px; padding: 30px; margin-bottom: 30px;">
        <div style="border-bottom: 1px solid #eee; padding-bottom: 15px; margin-bottom: 20px;">
            <span style="color: #0081c9; font-weight: bold;">Q. 質問</span>
            <h2 style="margin: 10px 0;">${qna.subject}</h2>
            <div style="color: #888; font-size: 14px;">
                作成者 : ${qna.writer_name} | 作成日 : ${qna.regdate} | 照会 : ${qna.readcount}
            </div>
        </div>
        <div style="min-height: 200px; line-height: 1.6; white-space: pre-wrap; color: #333;">${qna.content}</div>
        
        <div style="text-align: right; margin-top: 20px;">
            <%-- [삭제 버튼] 작성자 본인이거나 관리자인 경우 노출 --%>
            <c:if test="${sessionScope.userid == qna.writer || sessionScope.userrole == 'ADMIN'}">
                <a href="delete.do?id=${qna.qna_id}" onclick="return confirm('本当にこの質問を削除しますか？')" style="color: #e74c3c; text-decoration: underline; margin-right: 15px;">削除</a>
            </c:if>
            <a href="list.do" style="padding: 8px 16px; background: #eee; border-radius: 4px; color: #333; text-decoration: none;">一覧へ</a>
        </div>
    </div>

    <%-- 2. 답변 영역 --%>
    <div style="background: #f9fbfd; border: 1px solid #e1e8ed; border-radius: 10px; padding: 30px;">
        
        <c:choose>
            <%-- (1) 답변이 등록된 상태 (누구나 볼 수 있음) --%>
            <c:when test="${qna.status == 'Y'}">
                <div style="border-bottom: 1px solid #e1e8ed; padding-bottom: 15px; margin-bottom: 20px;">
                    <span style="color: #2ecc71; font-weight: bold; font-size: 18px;">A. 管理者の回答</span>
                    <span style="float: right; color: #888; font-size: 13px;">回答日 : ${qna.answer_date}</span>
                </div>
                <div style="line-height: 1.6; white-space: pre-wrap; color: #333;">${qna.answer_content}</div>
            </c:when>
            
            <%-- (2) 답변이 없고, 관리자인 경우 -> 답변 작성 폼 노출 --%>
            <c:when test="${qna.status == 'N' && sessionScope.userrole == 'ADMIN'}">
                <h3 style="margin-bottom: 15px; color: #333;">管理者回答作成</h3>
                <form action="answerPro.do" method="post">
                    <input type="hidden" name="qna_id" value="${qna.qna_id}">
                    <textarea name="answer_content" required style="width: 100%; height: 150px; padding: 15px; border: 1px solid #ddd; border-radius: 5px; resize: none;"></textarea>
                    <div style="margin-top: 10px; text-align: right;">
                        <button type="submit" style="padding: 10px 20px; background: #2c3e50; color: #fff; border: none; border-radius: 5px; cursor: pointer;">回答登録</button>
                    </div>
                </form>
            </c:when>
            
            <%-- (3) 답변이 없고, 일반 사용자(비회원 포함)인 경우 --%>
            <c:otherwise>
                <div style="text-align: center; color: #888; padding: 20px;">
                    まだ回答が登録されていません。管理者の回答をお待ちください。
                </div>
            </c:otherwise>
        </c:choose>
    </div>

</div>

<%@ include file="../footer.jsp" %>