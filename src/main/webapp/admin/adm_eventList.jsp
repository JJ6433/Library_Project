<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<div class="subvisual" style="background: #2c3e50; height: 120px;">
    <div class="sub_inner">
        <div class="sub_title">
            <h2 style="color: #fff;">申込者名簿</h2>
            <p style="color: #ccc;">プログラム参加申込者のリストです。</p>
        </div>
    </div>
</div>

<div class="content_wrapper" style="max-width: 1000px; margin: 50px auto; padding: 0 20px;">

    <div class="list-header" style="margin-bottom: 20px; border-bottom: 2px solid #333; padding-bottom: 15px;">
        <h3 style="font-size: 22px; color: #333;">
            <span style="color: #0081c9;">[${event.title}]</span> 申込状況
        </h3>
        <p style="color: #666; margin-top: 5px;">計 <b>${list.size()}</b>名が申し込みました。</p>
    </div>

    <table style="width: 100%; border-collapse: collapse; text-align: center;">
        <thead>
            <tr style="background: #f8f9fa; border-bottom: 1px solid #ddd; color: #333;">
                <th style="padding: 15px; width: 80px;">番号</th>
                <th style="padding: 15px;">会員ID</th>
                <th style="padding: 15px;">名前</th>
                <th style="padding: 15px;">連絡先</th>
                <th style="padding: 15px;">申込日</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${not empty list}">
                    <c:forEach var="dto" items="${list}" varStatus="status">
                        <tr style="border-bottom: 1px solid #eee;">
                            <td style="padding: 15px; color: #666;">${status.count}</td>
                            <td style="padding: 15px; font-weight: bold;">${dto.member_id}</td>
                            <td style="padding: 15px;">${dto.member_name}</td>
                            <td style="padding: 15px;">${dto.member_phone}</td>
                            <td style="padding: 15px; color: #555;">${dto.apply_date}</td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="5" style="padding: 50px; color: #999;">申込者がいません。</td>
                    </tr>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>

    <%-- [수정] 버튼 그룹 스타일 변경: clear:both 추가로 float 영향 제거 및 중앙 정렬 --%>
    <div class="btn-group" style="margin-top: 30px; text-align: center; clear: both;">
        <a href="${pageContext.request.contextPath}/event/view.do?id=${event.id}" 
           style="padding: 12px 30px; background: #666; color: #fff; border-radius: 5px; font-size: 15px; text-decoration: none; display: inline-block;">
           行事詳細
        </a>
    </div>

</div>

<%@ include file="../footer.jsp" %>