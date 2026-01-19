package service;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Command;
import model.EventDao;

public class EventDelete implements Command {
    @Override
    public void doCommand(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html; charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        String idParam = request.getParameter("id");
        int id = 0;
        
        if(idParam != null) id = Integer.parseInt(idParam);
        
        EventDao dao = new EventDao();
        int result = dao.deleteEvent(id);
        
        if(result > 0) {
            out.println("<script>alert('삭제되었습니다.'); location.href='list.do';</script>");
        } else {
            out.println("<script>alert('삭제 실패'); history.back();</script>");
        }
    }
}