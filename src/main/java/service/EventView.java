package service;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Command;
import model.EventDao;
import model.EventDto;

public class EventView implements Command {
    @Override
    public void doCommand(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idParam = request.getParameter("id");
        int id = 0;
        
        if(idParam != null && !idParam.isEmpty()) {
            id = Integer.parseInt(idParam);
        }
        
        EventDao dao = new EventDao();
        EventDto event = dao.getEvent(id);
        
        request.setAttribute("event", event);
    }
}