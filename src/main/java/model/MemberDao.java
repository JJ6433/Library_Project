package model;

import java.sql.*;
import util.DBManager;
// MemberDto는 같은 패키지면 import 안 해도 되지만 명시적으로 둠
import model.MemberDto;

public class MemberDao {
    private static MemberDao instance = new MemberDao();
    public static MemberDao getInstance() { return instance; }
    private MemberDao() {}

    // 아이디 중복 확인
    public int confirmId(String userid) {
        int result = 0;
        String sql = "SELECT COUNT(*) FROM library_member WHERE userid = ?";
        try (Connection conn = DBManager.getConnection(); 
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, userid);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) result = rs.getInt(1);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }

    // 회원가입 실행 (암호화된 비밀번호가 들어옴)
    public int insertMember(MemberDto dto) {
        int result = 0;
        String sql = "INSERT INTO library_member (userid, userpw, username, userphone) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, dto.getUserid());
            pstmt.setString(2, dto.getUserpw());
            pstmt.setString(3, dto.getUsername());
            pstmt.setString(4, dto.getUserphone());
            result = pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }

    // [수정] 아이디로 회원 정보 조회 (비밀번호 비교는 Service에서 함)
    public MemberDto getMemberById(String userid) {
        MemberDto dto = null;
        String sql = "SELECT * FROM library_member WHERE userid = ?";
        
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, userid);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    dto = new MemberDto();
                    dto.setUserid(rs.getString("userid"));
                    dto.setUserpw(rs.getString("userpw")); // 암호화된 비밀번호
                    dto.setUsername(rs.getString("username"));
                    dto.setUserphone(rs.getString("userphone"));
                    dto.setUserrole(rs.getString("userrole"));
                    dto.setRegdate(rs.getString("regdate"));
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return dto;
    }
}