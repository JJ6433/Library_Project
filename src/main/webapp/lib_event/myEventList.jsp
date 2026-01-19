<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<div class="subvisual" style="height: 120px; background: #fafafa;">
    <div class="sub_inner">
        <div class="sub_title">
            <h2>私の申込状況</h2>
            <p>申し込んだ図書館プログラムのリストです。</p>
        </div>
    </div>
</div>

<div class="container" style="max-width: 1000px; margin: 50px auto; padding: 0 20px;">

    <div class="list-header" style="margin-bottom: 20px; border-bottom: 2px solid #333; padding-bottom: 15px;">
        <h3 style="font-size: 20px; color: #333;">📋 申込履歴 (計 <b style="color:#0081c9;">${totalCount}</b>件)</h3>
    </div>

    <table style="width: 100%; border-collapse: collapse; text-align: center;">
        <thead>
            <tr style="background: #f8f9fa; border-bottom: 1px solid #ddd; color: #333;">
                <th style="padding: 15px; width: 60px;">No.</th>
                <th style="padding: 15px; text-align: left;">プログラム名</th>
                <th style="padding: 15px; width: 250px;">進行期間</th>
                <th style="padding: 15px; width: 120px;">申込日</th>
                <th style="padding: 15px; width: 100px;">状態</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${not empty list}">
                    <c:forEach var="dto" items="${list}" varStatus="status">
                        <tr style="border-bottom: 1px solid #eee;">
                            <td style="padding: 15px; color: #666;">${status.count}</td>
                            <td style="padding: 15px; text-align: left; font-weight: 500;">
                                <a href="view.do?id=${dto.event_id}" style="color: #333; text-decoration: none;">
                                    ${dto.event_title}
                                </a>
                            </td>
                            <td style="padding: 15px; color: #555; font-size: 14px;">
                                ${dto.start_date} ~ ${dto.end_date}
                            </td>
                            <td style="padding: 15px; color: #888; font-size: 14px;">${dto.apply_date}</td>
                            <td style="padding: 15px;">
                                <span style="color: #fff; background: #2ecc71; padding: 4px 8px; border-radius: 4px; font-size: 12px;">申込完了</span>
                            </td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="5" style="padding: 60px 0; text-align: center; color: #999;">
                            申し込んだプログラムがありません。
                        </td>
                    </tr>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>

    <div class="btn-group" style="margin-top: 40px; text-align: center;">
        <a href="list.do" style="padding: 12px 30px; background: #0081c9; color: #fff; border-radius: 5px; text-decoration: none;">
            他のプログラムを見る
        </a>
    </div>

</div>

<%@ include file="../footer.jsp" %>