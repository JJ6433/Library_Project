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

public class BookWrite implements Command {
    @Override
    public void doCommand(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 업로드 경로 설정 (webapp/uploads 폴더가 있어야 함)
        String uploadPath = request.getServletContext().getRealPath("/uploads");
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        // 파일 처리
        Part part = request.getPart("imgfile");
        String fileName = extractFileName(part);
        if(!fileName.isEmpty()) {
            part.write(uploadPath + File.separator + fileName);
        }

        // DTO 담기
        BookDto dto = new BookDto();
        dto.setTitle(request.getParameter("title"));
        dto.setAuthor(request.getParameter("author"));
        dto.setPublisher(request.getParameter("publisher"));
        dto.setIsbn(request.getParameter("isbn"));
        dto.setCategory(request.getParameter("category"));
        dto.setStatus(request.getParameter("status"));
        dto.setRecommend(request.getParameter("recommend") != null ? "Y" : "N");
        dto.setDescription(request.getParameter("description"));
        dto.setImgfile(fileName);

        BookDao dao = new BookDao();
        dao.insertBook(dto);
    }

    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String s : contentDisp.split(";")) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf("=") + 2, s.length() - 1);
            }
        }
        return "";
    }
}