package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.Command;
import model.EventApplyDto; 
import model.EventDao;      
import model.EventDto;      
import service.EventDelete;
import service.EventList;
import service.EventUpdatePro;
import service.EventView;
import service.EventWrite;

@WebServlet("/event/*")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, 
    maxFileSize = 1024 * 1024 * 10,      
    maxRequestSize = 1024 * 1024 * 50    
)
public class EventController extends HttpServlet {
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
        String page = null;
        Command command = null;
        
        // DAO 객체 생성
        EventDao dao = new EventDao();

        if (uri == null || uri.equals("/")) {
            response.sendRedirect("list.do");
            return;
        }

        switch (uri) {
            // [1] 기본 CRUD (Command 패턴)
            case "/list.do":
                command = new EventList();
                command.doCommand(request, response);
                page = "/lib_event/eventList.jsp";
                break;

            case "/write.do":
                page = "/lib_event/eventWrite.jsp";
                break;

            case "/writePro.do":
                command = new EventWrite();
                command.doCommand(request, response);
                return; 

            case "/view.do":
                command = new EventView();
                command.doCommand(request, response);
                page = "/lib_event/eventView.jsp";
                break;

            case "/update.do":
                command = new EventView(); 
                command.doCommand(request, response);
                page = "/lib_event/eventUpdate.jsp";
                break;

            case "/updatePro.do":
                command = new EventUpdatePro();
                command.doCommand(request, response);
                return;

            case "/delete.do":
                command = new EventDelete();
                command.doCommand(request, response);
                return;
                
            // [2] 행사 참여 신청 (AJAX)
            case "/apply.do":
                HttpSession session = request.getSession();
                String userid = (String) session.getAttribute("userid");
                
                response.setContentType("text/plain; charset=UTF-8");
                
                if(userid == null) {
                    response.getWriter().write("login_needed");
                    return;
                }
                
                int event_id = Integer.parseInt(request.getParameter("event_id"));
                
                // 중복 체크
                if(dao.checkApply(event_id, userid)) {
                    response.getWriter().write("already");
                    return;
                }
                
                // 신청 실행
                int result = dao.applyEvent(event_id, userid);
                response.getWriter().write(result > 0 ? "success" : "fail");
                return; 

            // [3] 신청자 목록 조회 (관리자용)
            case "/applicantList.do":
                HttpSession adminSession = request.getSession();
                String userrole = (String) adminSession.getAttribute("userrole");
                
                // 관리자 권한 체크
                if(userrole == null || !userrole.equals("ADMIN")) {
                    response.setContentType("text/html; charset=UTF-8");
                    response.getWriter().println("<script>alert('관리자만 접근 가능합니다.'); history.back();</script>");
                    return;
                }

                int eid = Integer.parseInt(request.getParameter("event_id"));
                
                List<EventApplyDto> list = dao.getApplicantList(eid);
                EventDto eventInfo = dao.getEvent(eid); 
                
                request.setAttribute("list", list);
                request.setAttribute("event", eventInfo);
                
                page = "/admin/adm_eventList.jsp"; 
                break;

            // [4] 내 신청 현황 조회 (사용자용) - 추가된 부분
            case "/myList.do":
                HttpSession mySession = request.getSession();
                String myId = (String) mySession.getAttribute("userid");
                
                // 로그인 체크
                if(myId == null) {
                    response.setContentType("text/html; charset=UTF-8");
                    response.getWriter().println("<script>alert('로그인이 필요합니다.'); location.href='" + request.getContextPath() + "/mem/login.do';</script>");
                    return;
                }

                // 내 신청 목록 가져오기 (DAO에 메서드가 있어야 함)
                List<EventApplyDto> myList = dao.getMyApplyList(myId);
                
                request.setAttribute("list", myList);
                request.setAttribute("totalCount", myList.size());
                
                page = "/lib_event/myEventList.jsp";
                break;
                
            default:
                response.sendRedirect("list.do");
                return;
        }

        // 페이지 포워딩
        if (page != null) {
            request.getRequestDispatcher(page).forward(request, response);
        }
    }
}