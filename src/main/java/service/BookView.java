package service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.BookDao;
import model.BookDto;
import model.Command;

public class BookView implements Command {

	@Override
	public void doCommand(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// 1. 클릭한 도서의 ID 파라미터 받기 (bookList.jsp에서 전달됨)
        String idStr = request.getParameter("id");
        
        // 파라미터가 비어있지 않은지 검증
        if (idStr != null && !idStr.isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);

                // 2. DAO 객체 생성 및 도서 정보 조회
                BookDao dao = new BookDao();
                BookDto dto = dao.getBookDetail(id); // 아직 Dao에 없다면 아래 2단계 참고

                // 3. 조회 결과가 있다면 request에 저장
                if (dto != null) {
                    request.setAttribute("book", dto);
                } else {
                    // 도서가 없는 경우 처리 (예: 리스트로 리다이렉트)
                    request.setAttribute("errorMsg", "해당 도서를 찾을 수 없습니다.");
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
		
	}

}
