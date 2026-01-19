package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.LoanDao;
import model.LoanDto;

@WebServlet("/loan/*")
public class LoanController extends HttpServlet {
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

        // 로그인 체크
        if(userid == null) {
            response.sendRedirect(request.getContextPath() + "/mem/login.do");
            return;
        }

        LoanDao dao = new LoanDao();

        // 1. 대출 실행 (사용자)
        if (uri.equals("/checkout.do")) {
            int book_id = Integer.parseInt(request.getParameter("bookid"));
            
            if(dao.isLoaned(book_id)) {
                response.setContentType("text/plain; charset=UTF-8");
                response.getWriter().write("fail_status");
                return;
            }

            int currentLoans = dao.countCurrentLoans(userid);
            if(currentLoans >= 2) {
                response.setContentType("text/plain; charset=UTF-8");
                response.getWriter().write("fail_limit");
                return;
            }

            int result = dao.loanBook(book_id, userid);
            
            response.setContentType("text/plain; charset=UTF-8");
            response.getWriter().write(result > 0 ? "success" : "fail");
        }
        
        // 2. 내 대출 현황 조회 (사용자)
        else if (uri.equals("/list.do")) {
            List<LoanDto> list = dao.getCurrentLoanList(userid);
            request.setAttribute("list", list);
            request.setAttribute("totalCount", list.size());
            
            request.getRequestDispatcher("/lib_loan/loanList.jsp").forward(request, response);
        }

        // [추가] 3. 전체 대출 목록 조회 (관리자 전용)
        else if (uri.equals("/adminList.do")) {
            // 관리자 권한 체크
            String userrole = (String) session.getAttribute("userrole");
            if(userrole == null || !userrole.equals("ADMIN")) {
                response.setContentType("text/html; charset=UTF-8");
                response.getWriter().println("<script>alert('관리자만 접근 가능합니다.'); location.href='/';</script>");
                return;
            }

            // DAO에 getAllLoanList() 메서드가 있어야 함
            List<LoanDto> list = dao.getAllLoanList();
            request.setAttribute("list", list);
            request.setAttribute("totalCount", list.size());
            
            // 요청하신 경로: webapp/admin/adm_loanList.jsp
            request.getRequestDispatcher("/admin/adm_loanList.jsp").forward(request, response);
        }

        // [추가] 4. 도서 반납 처리 (공통/관리자)
        else if (uri.equals("/return.do")) {
            int loan_id = Integer.parseInt(request.getParameter("loan_id"));
            int book_id = Integer.parseInt(request.getParameter("book_id"));
            
            // DAO에 returnBook() 메서드가 있어야 함
            int result = dao.returnBook(loan_id, book_id);
            
            response.setContentType("text/plain; charset=UTF-8");
            response.getWriter().write(result > 0 ? "success" : "fail");
        }
    }
}