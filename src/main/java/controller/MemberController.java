package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.Command;
import service.MemberService;

@WebServlet("/mem/*")
public class MemberController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doHandle(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doHandle(request, response);
    }

    private void doHandle(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. 공통 설정 (한글 깨짐 방지)
        request.setCharacterEncoding("UTF-8");
        
        // 2. 서비스 객체 생성 (Command 인터페이스 타입으로 선언)
        Command memberService = new MemberService();
        
        // 3. doCommand 호출 (MemberService 내부에서 URI 분석 후 로직 처리)
        memberService.doCommand(request, response);
    }
}