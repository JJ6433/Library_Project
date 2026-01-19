package service;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Date;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import model.Command;
import model.EventDao;
import model.EventDto;

public class EventUpdatePro implements Command {
    @Override
    public void doCommand(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            // 파라미터 받기
            int id = Integer.parseInt(request.getParameter("id"));
            String title = request.getParameter("title");
            String startStr = request.getParameter("start_date");
            String endStr = request.getParameter("end_date");
            String content = request.getParameter("content");
            String oldImg = request.getParameter("old_imgfile"); // 기존 이미지 파일명

            // 파일 처리
            Part part = request.getPart("imgfile");
            String fileName = "";
            
            if (part != null && part.getSize() > 0) {
                // 새 파일이 업로드된 경우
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
                    part.write(savePath + File.separator + fileName);
                }
            } else {
                // 새 파일이 없으면 기존 이미지 유지
                fileName = oldImg;
            }

            EventDto dto = new EventDto();
            dto.setId(id);
            dto.setTitle(title);
            dto.setStart_date(Date.valueOf(startStr));
            dto.setEnd_date(Date.valueOf(endStr));
            dto.setContent(content);
            dto.setImgfile(fileName);

            EventDao dao = new EventDao();
            int result = dao.updateEvent(dto);

            if (result > 0) {
                out.println("<script>alert('수정되었습니다.'); location.href='view.do?id=" + id + "';</script>");
            } else {
                out.println("<script>alert('수정 실패'); history.back();</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<script>alert('오류 발생'); history.back();</script>");
        }
    }
}