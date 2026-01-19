package model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import util.DBManager;

public class QnaDao {

    // 1. 목록 조회 (최신순)
    public List<QnaDto> getQnaList() {
        List<QnaDto> list = new ArrayList<>();
        // library_member 테이블과 조인하여 작성자 이름(username)을 가져옴
        String sql = "SELECT q.*, m.username FROM tbl_qna q " +
                     "JOIN library_member m ON q.writer = m.userid " +
                     "ORDER BY q.qna_id DESC";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                QnaDto dto = new QnaDto();
                dto.setQna_id(rs.getInt("qna_id"));
                dto.setSubject(rs.getString("subject"));
                dto.setWriter(rs.getString("writer"));
                dto.setWriter_name(rs.getString("username")); // 이름 세팅
                dto.setRegdate(rs.getDate("regdate"));
                dto.setReadcount(rs.getInt("readcount"));
                dto.setStatus(rs.getString("status"));
                list.add(dto);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 2. 질문 등록
    public int insertQuestion(QnaDto dto) {
        int result = 0;
        String sql = "INSERT INTO tbl_qna (qna_id, subject, content, writer) VALUES (seq_qna.NEXTVAL, ?, ?, ?)";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, dto.getSubject());
            pstmt.setString(2, dto.getContent());
            pstmt.setString(3, dto.getWriter());
            result = pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }

    // 3. 상세 조회 (hit: 조회수 증가 여부)
    public QnaDto getQna(int id, boolean hit) {
        QnaDto dto = null;
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBManager.getConnection();
            
            if(hit) {
                String sqlHit = "UPDATE tbl_qna SET readcount = readcount + 1 WHERE qna_id = ?";
                pstmt = conn.prepareStatement(sqlHit);
                pstmt.setInt(1, id);
                pstmt.executeUpdate();
                pstmt.close();
            }

            String sql = "SELECT q.*, m.username FROM tbl_qna q " +
                         "JOIN library_member m ON q.writer = m.userid " +
                         "WHERE q.qna_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, id);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                dto = new QnaDto();
                dto.setQna_id(rs.getInt("qna_id"));
                dto.setSubject(rs.getString("subject"));
                dto.setContent(rs.getString("content"));
                dto.setWriter(rs.getString("writer"));
                dto.setWriter_name(rs.getString("username"));
                dto.setRegdate(rs.getDate("regdate"));
                dto.setReadcount(rs.getInt("readcount"));
                dto.setStatus(rs.getString("status"));
                dto.setAnswer_content(rs.getString("answer_content"));
                dto.setAnswer_date(rs.getDate("answer_date"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        finally {
            try { if(rs!=null) rs.close(); if(pstmt!=null) pstmt.close(); if(conn!=null) conn.close(); } catch(Exception e) {}
        }
        return dto;
    }

    // 4. [관리자] 답변 등록 (업데이트)
    public int updateAnswer(int qna_id, String answer) {
        int result = 0;
        String sql = "UPDATE tbl_qna SET answer_content = ?, answer_date = SYSDATE, status = 'Y' WHERE qna_id = ?";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, answer);
            pstmt.setInt(2, qna_id);
            result = pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }

    // 5. 글 삭제
    public int deleteQna(int qna_id) {
        int result = 0;
        String sql = "DELETE FROM tbl_qna WHERE qna_id = ?";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, qna_id);
            result = pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }
}