package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.QnaDao;
import model.QnaDto;

@WebServlet("/qna/*")
public class QnaController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doAction(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doAction(request, response);
    }

    protected void doAction(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        String uri = request.getPathInfo();
        
        QnaDao dao = new QnaDao();
        HttpSession session = request.getSession();
        String userid = (String) session.getAttribute("userid");
        String userrole = (String) session.getAttribute("userrole");

        // [1] 목록 조회 (누구나 가능)
        if (uri == null || uri.equals("/list.do")) {
            List<QnaDto> list = dao.getQnaList();
            request.setAttribute("list", list);
            request.getRequestDispatcher("/lib_qna/qnaList.jsp").forward(request, response);
        }

        // [2] 질문 작성 화면 (로그인 필수)
        else if (uri.equals("/write.do")) {
            if(userid == null) {
                out.println("<script>alert('로그인이 필요한 서비스입니다.'); location.href='" + request.getContextPath() + "/mem/login.do';</script>");
                return;
            }
            request.getRequestDispatcher("/lib_qna/qnaWrite.jsp").forward(request, response);
        }

        // [3] 질문 등록 처리 (로그인 필수)
        else if (uri.equals("/writePro.do")) {
            if(userid == null) {
                out.println("<script>alert('로그인이 필요합니다.'); location.href='" + request.getContextPath() + "/mem/login.do';</script>");
                return;
            }
            String subject = request.getParameter("subject");
            String content = request.getParameter("content");
            
            QnaDto dto = new QnaDto();
            dto.setSubject(subject);
            dto.setContent(content);
            dto.setWriter(userid); // 세션에서 아이디 가져옴
            
            dao.insertQuestion(dto);
            response.sendRedirect("list.do");
        }

        // [4] 상세 보기 (누구나 가능)
        else if (uri.equals("/view.do")) {
            int id = Integer.parseInt(request.getParameter("id"));
            QnaDto dto = dao.getQna(id, true); // 조회수 증가 O
            request.setAttribute("qna", dto);
            request.getRequestDispatcher("/lib_qna/qnaView.jsp").forward(request, response);
        }

        // [5] 답변 등록 처리 (관리자만)
        else if (uri.equals("/answerPro.do")) {
            if(userrole == null || !userrole.equals("ADMIN")) {
                out.println("<script>alert('관리자만 답변을 작성할 수 있습니다.'); history.back();</script>");
                return;
            }
            int id = Integer.parseInt(request.getParameter("qna_id"));
            String answer = request.getParameter("answer_content");
            
            dao.updateAnswer(id, answer);
            // 답변 후 상세페이지로 복귀
            response.sendRedirect("view.do?id=" + id);
        }
        
        // [6] 삭제 처리 (작성자 본인 OR 관리자)
        else if (uri.equals("/delete.do")) {
            int id = Integer.parseInt(request.getParameter("id"));
            
            // 삭제 전 작성자 확인을 위해 DTO 조회 (조회수 증가 X)
            QnaDto dto = dao.getQna(id, false);
            
            if(dto == null) {
                out.println("<script>alert('존재하지 않는 게시글입니다.'); history.back();</script>");
                return;
            }
            
            // 권한 체크
            boolean isAdmin = "ADMIN".equals(userrole);
            boolean isWriter = userid != null && userid.equals(dto.getWriter());
            
            if (isWriter || isAdmin) {
                dao.deleteQna(id);
                out.println("<script>alert('삭제되었습니다.'); location.href='list.do';</script>");
            } else {
                out.println("<script>alert('삭제 권한이 없습니다.'); history.back();</script>");
            }
        }
    }
}