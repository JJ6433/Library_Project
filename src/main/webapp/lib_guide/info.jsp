<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../header.jsp" %>

<div class="subvisual" style="height: 150px; background: #f8fafd;">
    <div class="sub_inner">
        <div class="sub_title">
            <h2>利用案内</h2>
            <p>図書館の利用時間および貸出規定をご案内いたします。</p>
        </div>
    </div>
</div>

<div class="content_wrapper" style="max-width: 1000px; margin: 60px auto; padding: 0 20px; display: block;">
    
    <%-- 1. 이용 시간 안내 --%>
    <div class="info_section" style="margin-bottom: 60px;">
        <h3 style="font-size: 22px; font-weight: 700; color: #0081c9; margin-bottom: 20px; border-bottom: 2px solid #333; padding-bottom: 10px;">
            🕒 図書館利用時間
        </h3>
        <table style="width: 100%; border-collapse: collapse; text-align: center; border-top: 1px solid #ddd;">
            <thead style="background: #f9f9f9;">
                <tr>
                    <th style="padding: 15px; border-bottom: 1px solid #ddd; width: 30%;">区分</th>
                    <th style="padding: 15px; border-bottom: 1px solid #ddd;">運営時間</th>
                    <th style="padding: 15px; border-bottom: 1px solid #ddd;">備考</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td style="padding: 15px; border-bottom: 1px solid #eee; font-weight: bold;">平日 (火~金)</td>
                    <td style="padding: 15px; border-bottom: 1px solid #eee;">09:00 ~ 22:00</td>
                    <td style="padding: 15px; border-bottom: 1px solid #eee;">総合資料室、閲覧室</td>
                </tr>
                <tr>
                    <td style="padding: 15px; border-bottom: 1px solid #eee; font-weight: bold;">週末 (土~日)</td>
                    <td style="padding: 15px; border-bottom: 1px solid #eee;">09:00 ~ 18:00</td>
                    <td style="padding: 15px; border-bottom: 1px solid #eee;">全施設利用可能</td>
                </tr>
                <tr style="background: #fff5f5;">
                    <td style="padding: 15px; border-bottom: 1px solid #eee; color: #d32f2f; font-weight: bold;">休館日</td>
                    <td colspan="2" style="padding: 15px; border-bottom: 1px solid #eee; color: #d32f2f;">
                        毎週月曜日、法定祝日、図書館の事情による臨時休館日
                    </td>
                </tr>
            </tbody>
        </table>
    </div>

    <%-- 2. 대출 및 반납 규정 --%>
    <div class="info_section" style="margin-bottom: 60px;">
        <h3 style="font-size: 22px; font-weight: 700; color: #0081c9; margin-bottom: 20px; border-bottom: 2px solid #333; padding-bottom: 10px;">
            📚 貸出および返却規定
        </h3>
        <div style="display: flex; gap: 30px; flex-wrap: wrap;">
            
            <div class="card" style="flex: 1; min-width: 280px; background: #fff; border: 1px solid #eee; border-radius: 10px; padding: 25px; box-shadow: 0 5px 15px rgba(0,0,0,0.05);">
                <div style="font-size: 40px; margin-bottom: 10px;">📖</div>
                <h4 style="font-size: 18px; margin-bottom: 10px;">貸出冊数</h4>
                <p style="color: #666; line-height: 1.6;">
                    1人あたり最大<b>2冊</b>まで貸出可能<br>
                </p>
            </div>

            <div class="card" style="flex: 1; min-width: 280px; background: #fff; border: 1px solid #eee; border-radius: 10px; padding: 25px; box-shadow: 0 5px 15px rgba(0,0,0,0.05);">
                <div style="font-size: 40px; margin-bottom: 10px;">📅</div>
                <h4 style="font-size: 18px; margin-bottom: 10px;">貸出期間</h4>
                <p style="color: #666; line-height: 1.6;">
                    貸出日から<b>14日 (2週間)</b><br>
                    返却予定日が休館日の場合は翌日返却
                </p>
            </div>

            <div class="card" style="flex: 1; min-width: 280px; background: #fff; border: 1px solid #eee; border-radius: 10px; padding: 25px; box-shadow: 0 5px 15px rgba(0,0,0,0.05);">
                <div style="font-size: 40px; margin-bottom: 10px;">🚫</div>
                <h4 style="font-size: 18px; margin-bottom: 10px;">延滞規定</h4>
                <p style="color: #666; line-height: 1.6;">
                    延滞日数分だけ貸出停止<br>
                    長期延滞時は会員資格一時停止
                </p>
            </div>

        </div>
    </div>

    <%-- 3. 찾아오시는 길 (약식) --%>
    <div class="info_section">
        <h3 style="font-size: 22px; font-weight: 700; color: #0081c9; margin-bottom: 20px; border-bottom: 2px solid #333; padding-bottom: 10px;">
            📍 アクセス
        </h3>
        <div style="background: #f8f9fa; padding: 30px; border-radius: 10px;">
            <p style="font-size: 16px; font-weight: bold; margin-bottom: 10px;">JSL 統合図書館</p>
            <p style="color: #555; margin-bottom: 5px;">(〒) 12345 大田広域市 中区 中央路 123 図書館ビル</p>
            <p style="color: #555;">📞 042-123-4567</p>
        </div>
    </div>

</div>

<%@ include file="../footer.jsp" %>