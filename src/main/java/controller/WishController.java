package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.WishDao;
import model.WishDto;

@WebServlet("/wish/*")
public class WishController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doAction(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doAction(request, response);
    }

    protected void doAction(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String uri = request.getPathInfo();
        
        HttpSession session = request.getSession();
        String userid = (String) session.getAttribute("userid");

        // 로그인 체크: 로그인이 안 되어 있으면 로그인 페이지로 보냄
        // (단, AJAX 요청인 add.do는 클라이언트(JSP)에서 먼저 체크하므로 여기선 리다이렉트 주의)
        if(userid == null) {
            response.sendRedirect(request.getContextPath() + "/mem/login.do");
            return;
        }

        WishDao dao = new WishDao();

        if (uri.equals("/list.do")) {
            // [목록 조회]
            List<WishDto> list = dao.getWishList(userid);
            request.setAttribute("list", list);
            request.setAttribute("totalCount", list.size());
            request.getRequestDispatcher("/lib_book/wishList.jsp").forward(request, response);

        } else if (uri.equals("/add.do")) {
            // [추가] 관심도서 담기 (AJAX 요청 처리)
            String bookIdStr = request.getParameter("bookid");
            int book_id = Integer.parseInt(bookIdStr);
            
            int result = dao.addWish(userid, book_id);
            
            // AJAX 응답 (문자열로 결과만 전송)
            response.setContentType("text/plain; charset=UTF-8");
            if(result == -1) {
                response.getWriter().write("already"); // 이미 담김
            } else {
                response.getWriter().write("success"); // 성공
            }

        } else if (uri.equals("/delete.do")) {
            // [삭제]
            int wish_id = Integer.parseInt(request.getParameter("id"));
            dao.deleteWish(wish_id);
            
            response.setContentType("text/html; charset=UTF-8");
            response.getWriter().println("<script>alert('삭제되었습니다.'); location.href='list.do';</script>");
        }
    }
}