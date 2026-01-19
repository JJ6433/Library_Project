package model;

import java.sql.*;
import java.util.ArrayList; // [추가]
import java.util.List;      // [추가]
import util.DBManager;

public class LoanDao {

    // 대출 실행 (성공: 1, 실패: 0)
    public int loanBook(int book_id, String member_id) {
        int result = 0;
        Connection conn = null;
        PreparedStatement pstmt1 = null; // 대출 기록 Insert
        PreparedStatement pstmt2 = null; // 도서 상태 Update

        try {
            conn = DBManager.getConnection();
            conn.setAutoCommit(false); // 트랜잭션 시작

            // 1. tbl_loan에 대출 기록 추가
            String sql1 = "INSERT INTO tbl_loan (loan_id, book_id, member_id, return_date) "
                        + "VALUES (seq_loan.NEXTVAL, ?, ?, SYSDATE+14)";
            pstmt1 = conn.prepareStatement(sql1);
            pstmt1.setInt(1, book_id);
            pstmt1.setString(2, member_id);
            int r1 = pstmt1.executeUpdate();

            // 2. tbl_book의 상태를 '대출중'으로 변경
            String sql2 = "UPDATE tbl_book SET status = '대출중' WHERE id = ?";
            pstmt2 = conn.prepareStatement(sql2);
            pstmt2.setInt(1, book_id);
            int r2 = pstmt2.executeUpdate();

            // 두 쿼리 모두 성공해야 커밋
            if (r1 > 0 && r2 > 0) {
                conn.commit();
                result = 1;
            } else {
                conn.rollback();
            }

        } catch (Exception e) {
            e.printStackTrace();
            try { if(conn != null) conn.rollback(); } catch(Exception ex) {}
        } finally {
            try { if(pstmt2 != null) pstmt2.close(); } catch(Exception e) {}
            try { if(pstmt1 != null) pstmt1.close(); } catch(Exception e) {}
            try { if(conn != null) { conn.setAutoCommit(true); conn.close(); } } catch(Exception e) {}
        }
        return result;
    }
    
    // 이미 대출중인지 확인
    public boolean isLoaned(int book_id) {
        boolean result = false;
        String sql = "SELECT status FROM tbl_book WHERE id = ?";
        try(Connection conn = DBManager.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, book_id);
            ResultSet rs = pstmt.executeQuery();
            if(rs.next()) {
                if("대출중".equals(rs.getString("status"))) {
                    result = true;
                }
            }
        } catch(Exception e) { e.printStackTrace(); }
        return result;
    }
    
    // 현재 대출 중인 도서 개수 카운트
    public int countCurrentLoans(String member_id) {
        int count = 0;
        String sql = "SELECT count(*) FROM tbl_loan WHERE member_id = ? AND return_status = 'N'";
        
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, member_id);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    count = rs.getInt(1);
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }

    // [추가] 내 대출 현황 목록 조회 (반납 안 된 것만, 도서정보 조인)
    public List<LoanDto> getCurrentLoanList(String member_id) {
        List<LoanDto> list = new ArrayList<>();
        String sql = "SELECT l.loan_id, l.loan_date, l.return_date, l.return_status, " +
                     "b.id AS book_id, b.title, b.author, b.imgfile " +
                     "FROM tbl_loan l " +
                     "JOIN tbl_book b ON l.book_id = b.id " +
                     "WHERE l.member_id = ? AND l.return_status = 'N' " +
                     "ORDER BY l.loan_id DESC";
        
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, member_id);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while(rs.next()) {
                    LoanDto dto = new LoanDto();
                    dto.setLoan_id(rs.getInt("loan_id"));
                    dto.setLoan_date(rs.getDate("loan_date"));
                    dto.setReturn_date(rs.getDate("return_date"));
                    dto.setReturn_status(rs.getString("return_status"));
                    
                    // 도서 정보 (JOIN)
                    dto.setBook_id(rs.getInt("book_id"));
                    dto.setTitle(rs.getString("title"));
                    dto.setAuthor(rs.getString("author"));
                    dto.setImgfile(rs.getString("imgfile"));
                    
                    list.add(dto);
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
    
 // [관리자용] 모든 대출 현황 조회 (모든 회원, 최신순)
    public List<LoanDto> getAllLoanList() {
        List<LoanDto> list = new ArrayList<>();
        String sql = "SELECT l.loan_id, l.member_id, l.loan_date, l.return_date, l.return_status, " +
                     "b.id AS book_id, b.title, b.author " +
                     "FROM tbl_loan l " +
                     "JOIN tbl_book b ON l.book_id = b.id " +
                     "ORDER BY l.loan_id DESC";
        
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while(rs.next()) {
                LoanDto dto = new LoanDto();
                dto.setLoan_id(rs.getInt("loan_id"));
                dto.setMember_id(rs.getString("member_id")); // 회원ID
                dto.setLoan_date(rs.getDate("loan_date"));
                dto.setReturn_date(rs.getDate("return_date"));
                dto.setReturn_status(rs.getString("return_status"));
                
                dto.setBook_id(rs.getInt("book_id"));
                dto.setTitle(rs.getString("title"));
                dto.setAuthor(rs.getString("author"));
                
                list.add(dto);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // [공통] 도서 반납 처리 (트랜잭션)
    public int returnBook(int loan_id, int book_id) {
        int result = 0;
        Connection conn = null;
        PreparedStatement pstmt1 = null; // 대출테이블 반납처리
        PreparedStatement pstmt2 = null; // 도서테이블 상태변경

        try {
            conn = DBManager.getConnection();
            conn.setAutoCommit(false); // 트랜잭션 시작

            // 1. tbl_loan: 반납 상태 'Y'로 변경
            String sql1 = "UPDATE tbl_loan SET return_status = 'Y' WHERE loan_id = ?";
            pstmt1 = conn.prepareStatement(sql1);
            pstmt1.setInt(1, loan_id);
            int r1 = pstmt1.executeUpdate();

            // 2. tbl_book: 상태 '대출가능'으로 변경
            String sql2 = "UPDATE tbl_book SET status = '대출가능' WHERE id = ?";
            pstmt2 = conn.prepareStatement(sql2);
            pstmt2.setInt(1, book_id);
            int r2 = pstmt2.executeUpdate();

            if (r1 > 0 && r2 > 0) {
                conn.commit();
                result = 1;
            } else {
                conn.rollback();
            }

        } catch (Exception e) {
            e.printStackTrace();
            try { if(conn != null) conn.rollback(); } catch(Exception ex) {}
        } finally {
            try { if(pstmt2 != null) pstmt2.close(); } catch(Exception e) {}
            try { if(pstmt1 != null) pstmt1.close(); } catch(Exception e) {}
            try { if(conn != null) { conn.setAutoCommit(true); conn.close(); } } catch(Exception e) {}
        }
        return result;
    }
    
}