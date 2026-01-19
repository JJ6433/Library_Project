<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<div class="subvisual" style="height: 120px; background: #fafafa;">
    <div class="sub_inner">
        <div class="sub_title">
            <h2>Q&A質問</h2>
            <p>図書館の利用について気になる点をご質問ください。</p>
        </div>
    </div>
</div>

<div class="container" style="max-width: 1000px; margin: 50px auto; padding: 0 20px;">
    
    <div style="text-align: right; margin-bottom: 15px;">
        <%-- [수정] 로그인 여부 상관없이 버튼 노출, 클릭 시 스크립트로 제어 --%>
        <a href="write.do" onclick="return checkLogin()" 
           style="padding: 10px 20px; background: #0081c9; color: #fff; border-radius: 5px; font-weight: bold; text-decoration: none;">
           🖊️ 質問する
        </a>
    </div>

    <table style="width: 100%; border-collapse: collapse; text-align: center; border-top: 2px solid #333;">
        <thead style="background: #f8f9fa;">
            <tr>
                <%-- [수정] 조회수 컬럼 삭제로 인한 너비 조정 --%>
                <th style="padding: 15px; width: 80px;">番号</th>
                <th style="padding: 15px; width: 100px;">状態</th>
                <th style="padding: 15px;">タイトル</th>
                <th style="padding: 15px; width: 150px;">作成者</th>
                <th style="padding: 15px; width: 150px;">作成日</th>
                <%-- 조회수 헤더 삭제됨 --%>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${not empty list}">
                    <c:forEach var="dto" items="${list}">
                        <tr style="border-bottom: 1px solid #eee;">
                            <td style="padding: 15px; color: #666;">${dto.qna_id}</td>
                            <td style="padding: 15px;">
                                <c:choose>
                                    <c:when test="${dto.status == 'Y'}">
                                        <span style="color: #fff; background: #2ecc71; padding: 4px 8px; border-radius: 4px; font-size: 12px;">回答完了</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color: #fff; background: #95a5a6; padding: 4px 8px; border-radius: 4px; font-size: 12px;">回答待機</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td style="padding: 15px; text-align: left;">
                                <a href="view.do?id=${dto.qna_id}" style="color: #333; text-decoration: none;">${dto.subject}</a>
                            </td>
                            <td style="padding: 15px;">${dto.writer_name}</td>
                            <td style="padding: 15px; color: #888;">${dto.regdate}</td>
                            <%-- 조회수 데이터 삭제됨 --%>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <%-- 컬럼 수 변경(6->5)에 따른 colspan 수정 --%>
                    <tr><td colspan="5" style="padding: 50px; color: #999;">登録された質問がありません。</td></tr>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>
</div>

<script>
    function checkLogin() {
        // JSP 세션 값을 JS 변수로 가져옴
        var userid = "${sessionScope.userid}";
        
        // 비로그인 상태일 때
        if (userid === "") {
            if(confirm("ログインが必要なサービスです。\nログインページに移動しますか？")) {
                location.href = "${pageContext.request.contextPath}/mem/login.do";
            }
            return false; // 링크 이동 막기
        }
        
        // 로그인 상태면 write.do로 이동
        return true;
    }
</script>

<%@ include file="../footer.jsp" %>