<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<footer class="footer">
    <div class="footer-container">
        
        <%-- [왼쪽] 로고 및 주소 정보 --%>
        <div class="footer-left">
            <div class="footer-logo">
                <h2>LIBRARY <span>SYSTEM</span></h2>
            </div>
            <div class="footer-address">
                <p>
                    <%-- (우) 12345 대전광역시... -> (〒) 12345 大田広域市 中区 中央路 123 図書館ビル --%>
                    <span>(〒) 12345 大田広域市 中区 中央路 123 図書館ビル</span>
                </p>
                <p>
                    <%-- 대표전화 -> 代表電話, FAX, 이메일 -> メール --%>
                    <span>代表電話: 042-123-4567</span>
                    <span>FAX: 042-123-4568</span>
                    <span>メール: help@library.com</span>
                </p>
            </div>
        </div>

        <%-- [오른쪽] 운영시간(위) -> 메뉴 링크(아래) 순서 변경 --%>
        <div class="footer-right">
            
            <%-- 1. 운영시간 박스 --%>
            <div class="time-box">
                <%-- 평일 -> 平日 --%>
                <p><strong>平日</strong> 09:00 ~ 22:00</p>
                <%-- 주말 -> 週末, 매주 월요일 휴관 -> 毎週月曜日休館 --%>
                <p><strong>週末</strong> 09:00 ~ 18:00 (毎週月曜日休館)</p>
            </div>

            <br> <%-- 줄바꿈 --%>

            <%-- 2. 메뉴 링크 --%>
            <ul class="footer-menu">
                <%-- 개인정보처리방침 -> 個人情報処理方針 --%>
                <li><a href="${pageContext.request.contextPath}/guide/privacy">個人情報処理方針</a></li>
                <%-- 이용약관 -> 利用規約 --%>
                <li><a href="${pageContext.request.contextPath}/guide/terms">利用規約</a></li>
                <%-- 찾아오시는길 -> アクセス --%>
                <li><a href="${pageContext.request.contextPath}/location/map">アクセス</a></li>
                <%-- 이용문의 -> お問い合わせ --%>
                <li><a href="${pageContext.request.contextPath}/community/qna">お問い合わせ</a></li>
            </ul>
        </div>

    </div>

    <%-- 하단 카피라이트 --%>
    <div class="footer-bottom-line">
        Copyright &copy; 2026 JSL Library Management System. All Rights Reserved.
    </div>
</footer>

<script src="${pageContext.request.contextPath}/js/my.js"></script>

</body>
</html>