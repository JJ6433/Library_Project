package service;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Command;
import model.EventDao;
import model.EventDto;

public class EventList implements Command {
    @Override
    public void doCommand(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        EventDao dao = new EventDao();
        List<EventDto> list = dao.getEventList();
        
        request.setAttribute("list", list);
    }
}