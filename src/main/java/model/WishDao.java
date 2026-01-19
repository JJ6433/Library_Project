package model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import util.DBManager;

public class WishDao {

    // 1. 관심도서 추가 (중복 체크 포함)
    public int addWish(String member_id, int book_id) {
        // 중복 체크
        if(checkWish(member_id, book_id)) {
            return -1; // 이미 존재함
        }
        
        int result = 0;
        String sql = "INSERT INTO tbl_wish (wish_id, member_id, book_id) VALUES (seq_wish.NEXTVAL, ?, ?)";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, member_id);
            pstmt.setInt(2, book_id);
            result = pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }

    // 2. 중복 확인 (이미 담았는지)
    public boolean checkWish(String member_id, int book_id) {
        boolean result = false;
        String sql = "SELECT count(*) FROM tbl_wish WHERE member_id=? AND book_id=?";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, member_id);
            pstmt.setInt(2, book_id);
            ResultSet rs = pstmt.executeQuery();
            if(rs.next() && rs.getInt(1) > 0) {
                result = true;
            }
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }

    // 3. 내 관심도서 목록 조회 (도서 정보와 JOIN)
    public List<WishDto> getWishList(String member_id) {
        List<WishDto> list = new ArrayList<>();
        String sql = "SELECT w.wish_id, w.regdate, b.id AS book_id, b.title, b.author, b.imgfile, b.status " +
                     "FROM tbl_wish w JOIN tbl_book b ON w.book_id = b.id " +
                     "WHERE w.member_id = ? ORDER BY w.wish_id DESC";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, member_id);
            ResultSet rs = pstmt.executeQuery();
            while(rs.next()) {
                WishDto dto = new WishDto();
                dto.setWish_id(rs.getInt("wish_id"));
                dto.setBook_id(rs.getInt("book_id"));
                dto.setTitle(rs.getString("title"));
                dto.setAuthor(rs.getString("author"));
                dto.setImgfile(rs.getString("imgfile"));
                dto.setStatus(rs.getString("status"));
                dto.setRegdate(rs.getDate("regdate"));
                list.add(dto);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 4. 관심도서 삭제
    public int deleteWish(int wish_id) {
        int result = 0;
        String sql = "DELETE FROM tbl_wish WHERE wish_id=?";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, wish_id);
            result = pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }
}