package service;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.BookDao;
import model.Command;

public class BookDelete implements Command {

    @Override
    public void doCommand(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        
        if (idParam != null && !idParam.isEmpty()) {
            try {
                int id = Integer.parseInt(idParam);
                BookDao dao = new BookDao();
                dao.deleteBook(id);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}