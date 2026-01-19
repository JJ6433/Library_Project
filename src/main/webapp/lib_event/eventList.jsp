<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../header.jsp" %>

<div class="subvisual" style="background: #f4f7fa; height: 180px;">
    <div class="sub_inner" style="padding-top: 60px;">
        <div class="sub_title" style="text-align: center;">
            <h2 style="font-size: 32px; font-weight: 800; color: #333; margin-bottom: 10px;">📅 図書館行事</h2>
            <p style="color: #666; font-size: 16px;">図書館の多彩な文化行事やプログラムをご覧ください。</p>
        </div>
    </div>
</div>

<div class="container" style="max-width: 1200px; margin: 60px auto;">
    
    <%-- 管理者専用登録ボタン --%>
    <c:if test="${sessionScope.userrole == 'ADMIN'}">
        <div style="text-align: right; margin-bottom: 20px;">
            <a href="${pageContext.request.contextPath}/event/write.do" 
               style="background: #0081c9; color: #fff; padding: 10px 20px; border-radius: 5px; font-weight: bold; font-size: 14px;">
               + 新しい行事登録
            </a>
        </div>
    </c:if>

    <div class="event-grid" style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 30px;">
        <c:choose>
            <c:when test="${not empty list}">
                <c:forEach var="event" items="${list}">
                    <div class="event-card" style="border: 1px solid #eee; border-radius: 12px; overflow: hidden; background: #fff; transition: transform 0.3s; box-shadow: 0 5px 15px rgba(0,0,0,0.05);">
                        <a href="${pageContext.request.contextPath}/event/view.do?id=${event.id}" style="display: block;">
                            <div class="img-box" style="height: 200px; overflow: hidden;">
                                <img src="${pageContext.request.contextPath}/uploads/${event.imgfile}" 
                                     onerror="this.src='${pageContext.request.contextPath}/img/no-image.png'" 
                                     style="width: 100%; height: 100%; object-fit: cover; transition: transform 0.3s;">
                            </div>
                            <div class="info-box" style="padding: 20px;">
                                <span class="badge" style="background: #eef7ff; color: #0081c9; padding: 4px 10px; border-radius: 4px; font-size: 12px; font-weight: bold;">進行中</span>
                                <h3 style="font-size: 18px; font-weight: 700; margin: 10px 0; color: #222; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;">${event.title}</h3>
                                <p style="font-size: 14px; color: #888;">${event.start_date} ~ ${event.end_date}</p>
                            </div>
                        </a>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div style="grid-column: 1 / -1; text-align: center; padding: 100px 0; color: #999;">
                    登録された行事がありません。
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<style>
    .event-card:hover { transform: translateY(-5px); }
    .event-card:hover .img-box img { transform: scale(1.05); }
</style>

<%@ include file="../footer.jsp" %>