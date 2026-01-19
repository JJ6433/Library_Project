package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.BookDao; // [추가] DAO 직접 호출 필요
import model.BookDto; // [추가] DTO 필요
import service.BookDelete;
import service.BookList;
import service.BookUpdate;
import service.BookView;
import service.BookWrite;

@WebServlet("/book/*") 
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 50
)
public class BookController extends HttpServlet {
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
        
        // DAO 객체 생성 (추천 관리용)
        BookDao dao = new BookDao();

        if (uri == null || uri.equals("/")) {
            response.sendRedirect(request.getContextPath() + "/book/list.do");
            return;
        }
        
        String page = null;

        switch(uri) {
            case "/list.do":
                new BookList().doCommand(request, response);
                page = "/lib_book/bookList.jsp"; 
                break;
                
            case "/write.do":
                page = "/lib_book/write.jsp";
                break;
               
            case "/writePro.do":
                new BookWrite().doCommand(request, response);
                response.sendRedirect(request.getContextPath() + "/book/list.do");
                return;
                
            case "/view.do":
                new BookView().doCommand(request, response); 
                page = "/lib_book/bookView.jsp"; 
                break;
                
            case "/update.do":
                new BookView().doCommand(request, response); 
                page = "/lib_book/bookUpdate.jsp"; 
                break;

            case "/updatePro.do":
                new BookUpdate().doCommand(request, response);
                
                response.setContentType("text/html; charset=UTF-8");
                PrintWriter out = response.getWriter();
                
                String updateId = request.getParameter("id"); 
                
                out.println("<script>");
                out.println("alert('수정되었습니다.');");
                out.println("location.href='" + request.getContextPath() + "/book/view.do?id=" + updateId + "';");
                out.println("</script>");
                out.flush();
                return;

            case "/delete.do":
                new BookDelete().doCommand(request, response);
                response.sendRedirect(request.getContextPath() + "/book/list.do");
                return;

            // [추가] 1. 관리자용 추천 도서 관리 페이지 이동
            case "/adminRecommendList.do":
                HttpSession session = request.getSession();
                String userrole = (String) session.getAttribute("userrole");
                if(userrole == null || !userrole.equals("ADMIN")) {
                    response.setContentType("text/html; charset=UTF-8");
                    response.getWriter().println("<script>alert('관리자만 접근 가능합니다.'); location.href='/';</script>");
                    return;
                }

                List<BookDto> list = dao.getAdminRecommendedBooks(); // DAO 메서드 필요
                request.setAttribute("list", list);
                request.setAttribute("totalCount", list.size());
                
                page = "/admin/adm_recommendList.jsp";
                break;

            // [추가] 2. 추천 상태 토글 처리 (AJAX)
            case "/toggleRecommend.do":
                HttpSession adminSession = request.getSession();
                String adminRole = (String) adminSession.getAttribute("userrole");
                
                response.setContentType("text/plain; charset=UTF-8");
                
                if(adminRole == null || !adminRole.equals("ADMIN")) {
                    response.getWriter().write("auth_fail");
                    return;
                }

                int id = Integer.parseInt(request.getParameter("id"));
                String currentStatus = request.getParameter("status"); // 현재 상태 (Y/N)
                
                int result = dao.toggleRecommend(id, currentStatus); // DAO 메서드 필요
                
                if(result > 0) {
                    // 변경된 상태를 반환 (Y였으면 N, N이었으면 Y)
                    response.getWriter().write("Y".equals(currentStatus) ? "N" : "Y");
                } else {
                    response.getWriter().write("fail");
                }
                return; // AJAX 응답 종료
                
            default:
                response.sendError(404, "요청하신 경로를 찾을 수 없습니다: " + uri);
                return;
        }

        if (page != null) {
            RequestDispatcher rd = request.getRequestDispatcher(page);
            rd.forward(request, response);
        }
    }
}