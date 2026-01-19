package service;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.Command;
import model.MemberDao;
import model.MemberDto;
import util.PasswordBcrypt; 

public class MemberService implements Command {

    @Override
    public void doCommand(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String uri = request.getRequestURI();
        String contextPath = request.getContextPath();
        String command = uri.substring(contextPath.length());
        
        response.setCharacterEncoding("UTF-8");
        MemberDao dao = MemberDao.getInstance();

        // [1] 회원가입 페이지 이동
        if (command.equals("/mem/join.do")) {
            request.getRequestDispatcher("/member/join.jsp").forward(request, response);
        } 
        // [1-2] 아이디 중복 체크
        else if (command.equals("/mem/checkId.do")) {
            response.setContentType("text/plain; charset=UTF-8");
            String userid = request.getParameter("userid");
            int result = dao.confirmId(userid);
            response.getWriter().write(result > 0 ? "fail" : "ok");
        } 
        // [1-3] 회원가입 처리 (암호화 적용)
        else if (command.equals("/mem/joinAction.do")) {
            response.setContentType("text/plain; charset=UTF-8");
            
            MemberDto dto = new MemberDto();
            dto.setUserid(request.getParameter("userid"));
            
            // 비밀번호 암호화
            String rawPw = request.getParameter("userpw");
            String hashedPw = PasswordBcrypt.hashPassword(rawPw); 
            dto.setUserpw(hashedPw); 
            
            dto.setUsername(request.getParameter("username"));
            dto.setUserphone(request.getParameter("userphone"));
            
            int result = dao.insertMember(dto);
            response.getWriter().write(result > 0 ? "success" : "fail");
        }

        // [2] 로그인 페이지 이동
        else if (command.equals("/mem/login.do")) {
            request.getRequestDispatcher("/member/login.jsp").forward(request, response);
        }
        // [2-2] 로그인 처리 (암호화 비교)
        else if (command.equals("/mem/loginAction.do")) {
            response.setContentType("text/plain; charset=UTF-8");
            
            String userid = request.getParameter("userid");
            String userpw = request.getParameter("userpw"); // 입력한 비번
            
            // 아이디로 회원 정보 조회
            MemberDto loginUser = dao.getMemberById(userid);
            
            boolean isLoginSuccess = false;

            if (loginUser != null) {
                // 비밀번호 검증: checkPassword(입력값, DB암호값)
                if (PasswordBcrypt.checkPassword(userpw, loginUser.getUserpw())) {
                    isLoginSuccess = true;
                }
            }
            
            if (isLoginSuccess) {
                HttpSession session = request.getSession();
                session.setAttribute("userid", loginUser.getUserid());
                session.setAttribute("username", loginUser.getUsername());
                session.setAttribute("userrole", loginUser.getUserrole());
                response.getWriter().write("success");
            } else {
                response.getWriter().write("fail");
            }
        }
        
        // [3] 로그아웃
        else if (command.equals("/mem/logout.do")) {
            HttpSession session = request.getSession();
            session.invalidate(); 
            response.sendRedirect(contextPath + "/index.jsp");
        }
    }
}