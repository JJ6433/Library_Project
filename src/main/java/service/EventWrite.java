package service;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Date;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import model.EventDao;
import model.EventDto;
import model.Command; // model 패키지의 Command 인터페이스 import

public class EventWrite implements Command {

    @Override
    // [수정] execute -> doCommand (인터페이스와 이름 통일)
    public void doCommand(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8"); 
        
        PrintWriter out = response.getWriter();
        
        try {
            // 1. 파라미터 수집
            String title = request.getParameter("title");
            String startDateStr = request.getParameter("start_date");
            String endDateStr = request.getParameter("end_date");
            String content = request.getParameter("content");
            
            // 2. 파일 업로드 처리
            Part part = request.getPart("imgfile");
            String fileName = "";
            
            if (part != null && part.getSize() > 0) {
                String contentDisp = part.getHeader("content-disposition");
                String[] items = contentDisp.split(";");
                for (String s : items) {
                    if (s.trim().startsWith("filename")) {
                        fileName = s.substring(s.indexOf("=") + 2, s.length() - 1);
                        fileName = fileName.replace("\"", "");
                    }
                }
                
                if (!fileName.isEmpty()) {
                    String savePath = request.getServletContext().getRealPath("/uploads");
                    part.write(savePath + java.io.File.separator + fileName);
                }
            }
            
            // 3. DTO 생성
            EventDto dto = new EventDto();
            dto.setTitle(title);
            dto.setContent(content);
            dto.setImgfile(fileName);
            
            if(startDateStr != null && !startDateStr.isEmpty()) {
                dto.setStart_date(Date.valueOf(startDateStr));
            }
            if(endDateStr != null && !endDateStr.isEmpty()) {
                dto.setEnd_date(Date.valueOf(endDateStr));
            }

            // 4. DB 저장
            EventDao dao = new EventDao();
            int result = dao.insertEvent(dto);

            // 5. 결과 알림창
            if (result > 0) {
                out.println("<script>");
                out.println("alert('행사가 성공적으로 등록되었습니다.');");
                out.println("location.href='" + request.getContextPath() + "/main.do';");
                out.println("</script>");
            } else {
                out.println("<script>");
                out.println("alert('행사 등록에 실패하였습니다.');");
                out.println("history.back();");
                out.println("</script>");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<script>");
            out.println("alert('오류가 발생했습니다: " + e.getMessage().replace("'", "") + "');");
            out.println("history.back();");
            out.println("</script>");
        }
    }
}