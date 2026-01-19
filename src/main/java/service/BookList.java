package service;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.BookDao;
import model.BookDto;
import model.Command;

public class BookList implements Command {

    @Override
    public void doCommand(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        BookDao dao = new BookDao();
        
        String type = request.getParameter("type");
        String keyword = request.getParameter("keyword");
        
        int page = 1; 
        if(request.getParameter("page") != null && !request.getParameter("page").isEmpty()) {
            try {
                page = Integer.parseInt(request.getParameter("page"));
            } catch (NumberFormatException e) {
                page = 1;
            }
        }

        int pageSize = 10;
        int start = (page - 1) * pageSize + 1;
        int end = page * pageSize;

        // DB에서 데이터 가져오기
        List<BookDto> list = dao.getBookList(start, end, type, keyword);
        int totalCount = dao.getTotalCount(type, keyword);
        
        // 데이터가 없는 경우 빈 리스트 생성 (NullPointerException 방지)
        if(list == null) list = new ArrayList<>();

        int totalPages = (int) Math.ceil((double)totalCount / pageSize);
        if(totalPages == 0) totalPages = 1;

        int pageBlock = 10;
        int startPage = ((page - 1) / pageBlock) * pageBlock + 1;
        int endPage = startPage + pageBlock - 1;
        if(endPage > totalPages) endPage = totalPages;

        request.setAttribute("list", list);
        request.setAttribute("totalCount", totalCount);
        request.setAttribute("startPage", startPage);
        request.setAttribute("endPage", endPage);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("currentPage", page);
    }
}