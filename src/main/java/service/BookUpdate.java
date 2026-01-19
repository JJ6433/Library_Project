package service;

import java.io.File;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import model.BookDao;
import model.BookDto;
import model.Command;

public class BookUpdate implements Command {

    @Override
    public void doCommand(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            BookDto dto = new BookDto();
            dto.setId(Integer.parseInt(request.getParameter("id")));
            dto.setTitle(request.getParameter("title"));
            dto.setAuthor(request.getParameter("author"));
            dto.setPublisher(request.getParameter("publisher"));
            dto.setPub_year(Integer.parseInt(request.getParameter("pub_year")));
            dto.setIsbn(request.getParameter("isbn"));
            dto.setCategory(request.getParameter("category"));
            dto.setDescription(request.getParameter("description"));
            dto.setStatus(request.getParameter("status"));
            dto.setRecommend("N"); 

            // 파일 업로드 처리
            Part part = request.getPart("imgfile");
            String fileName = part.getSubmittedFileName();
            
            if (fileName != null && !fileName.isEmpty()) {
                String path = request.getServletContext().getRealPath("/uploads");
                // 폴더가 없으면 생성
                File uploadDir = new File(path);
                if (!uploadDir.exists()) uploadDir.mkdir();
                
                part.write(path + File.separator + fileName);
                dto.setImgfile(fileName);
            } else {
                // 새로운 이미지가 없으면 기존 이미지(hidden값) 사용
                dto.setImgfile(request.getParameter("old_imgfile"));
            }

            BookDao dao = new BookDao();
            dao.updateBook(dto);
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}