package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.BookDao;
import model.BookDto;
import model.EventDao; // [추가]
import model.EventDto; // [추가]

@WebServlet("/main.do")
public class MainController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doAction(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doAction(request, response);
    }

    protected void doAction(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        // DAO 객체 생성
        BookDao bDao = new BookDao();
        EventDao eDao = new EventDao(); // [추가] 행사 DAO

        // 1. 신간 도서 3권 가져오기
        List<BookDto> newBooks = bDao.getNewBooks(3);
        
        // 2. 슬라이드용 장르별 추천 도서 (메서드가 없다면 getRecommendedBooks 등으로 대체 가능)
        // 만약 BookDao에 getRecommendByGenre()가 없다면 getRecommendedBooks(5) 등으로 변경하세요.
        List<BookDto> sliderList = bDao.getRecommendedBooks(5); 
        
        // 3. 우측 하단 추천 도서 리스트 (4권)
        List<BookDto> recommendedBooks = bDao.getRecommendedBooks(4);
        
        // 4. [핵심 추가] 메인 하단 행사 배너용 최신 행사 3개
        List<EventDto> eventList = eDao.getRecentEvents();

        // JSP로 데이터 전달 (request 영역에 저장)
        request.setAttribute("newBooks", newBooks);
        request.setAttribute("sliderList", sliderList);
        request.setAttribute("recommendedBooks", recommendedBooks);
        request.setAttribute("eventList", eventList); // index.jsp에서 사용할 이름
        
        // 메인 페이지로 이동
        RequestDispatcher dispatcher = request.getRequestDispatcher("/index.jsp");
        dispatcher.forward(request, response);
    }
}