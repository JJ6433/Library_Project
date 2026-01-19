package model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import util.DBManager;

public class EventDao {

    // 1. [등록] 행사 등록
    public int insertEvent(EventDto dto) {
        int result = 0;
        String sql = "INSERT INTO tbl_event (id, title, start_date, end_date, content, imgfile) "
                   + "VALUES (seq_event.NEXTVAL, ?, ?, ?, ?, ?)";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, dto.getTitle());
            pstmt.setDate(2, dto.getStart_date());
            pstmt.setDate(3, dto.getEnd_date());
            pstmt.setString(4, dto.getContent());
            pstmt.setString(5, dto.getImgfile());
            result = pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }

    // 2. [조회] 메인 화면용 최신 행사 3개
    public List<EventDto> getRecentEvents() {
        List<EventDto> list = new ArrayList<>();
        String sql = "SELECT * FROM (SELECT * FROM tbl_event ORDER BY id DESC) WHERE ROWNUM <= 5";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                list.add(mapResultSetToDto(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 3. [조회] 행사 전체 목록 (페이지네이션 없이 전체)
    public List<EventDto> getEventList() {
        List<EventDto> list = new ArrayList<>();
        String sql = "SELECT * FROM tbl_event ORDER BY id DESC";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                list.add(mapResultSetToDto(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 4. [조회] 행사 상세 보기 (ID로 조회)
    public EventDto getEvent(int id) {
        EventDto dto = null;
        String sql = "SELECT * FROM tbl_event WHERE id = ?";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                dto = mapResultSetToDto(rs);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return dto;
    }

    // 5. [수정] 행사 정보 수정
    public int updateEvent(EventDto dto) {
        int result = 0;
        String sql = "UPDATE tbl_event SET title=?, start_date=?, end_date=?, content=?, imgfile=? WHERE id=?";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, dto.getTitle());
            pstmt.setDate(2, dto.getStart_date());
            pstmt.setDate(3, dto.getEnd_date());
            pstmt.setString(4, dto.getContent());
            pstmt.setString(5, dto.getImgfile());
            pstmt.setInt(6, dto.getId());
            result = pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }

    // 6. [삭제] 행사 삭제
    public int deleteEvent(int id) {
        int result = 0;
        String sql = "DELETE FROM tbl_event WHERE id = ?";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            result = pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }

    // [내부용] ResultSet -> DTO 매핑
    private EventDto mapResultSetToDto(ResultSet rs) throws SQLException {
        EventDto dto = new EventDto();
        dto.setId(rs.getInt("id"));
        dto.setTitle(rs.getString("title"));
        dto.setStart_date(rs.getDate("start_date"));
        dto.setEnd_date(rs.getDate("end_date"));
        dto.setContent(rs.getString("content"));
        dto.setImgfile(rs.getString("imgfile"));
        dto.setRegdate(rs.getDate("regdate"));
        return dto;
    }
    
 // 1. 행사 신청하기
    public int applyEvent(int event_id, String member_id) {
        int result = 0;
        String sql = "INSERT INTO tbl_event_apply (apply_id, event_id, member_id) VALUES (seq_event_apply.NEXTVAL, ?, ?)";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, event_id);
            pstmt.setString(2, member_id);
            result = pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }

    // 2. 이미 신청했는지 확인 (중복 방지)
    public boolean checkApply(int event_id, String member_id) {
        boolean result = false;
        String sql = "SELECT count(*) FROM tbl_event_apply WHERE event_id=? AND member_id=?";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, event_id);
            pstmt.setString(2, member_id);
            try(ResultSet rs = pstmt.executeQuery()) {
                if(rs.next() && rs.getInt(1) > 0) result = true;
            }
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }

    // 3. [관리자용] 신청자 목록 조회 (회원정보 조인)
    public List<EventApplyDto> getApplicantList(int event_id) {
        List<EventApplyDto> list = new ArrayList<>();
        String sql = "SELECT a.*, m.username, m.userphone " +
                     "FROM tbl_event_apply a " +
                     "JOIN library_member m ON a.member_id = m.userid " +
                     "WHERE a.event_id = ? ORDER BY a.apply_id DESC";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, event_id);
            try(ResultSet rs = pstmt.executeQuery()) {
                while(rs.next()) {
                    EventApplyDto dto = new EventApplyDto();
                    dto.setApply_id(rs.getInt("apply_id"));
                    dto.setEvent_id(rs.getInt("event_id"));
                    dto.setMember_id(rs.getString("member_id"));
                    dto.setApply_date(rs.getDate("apply_date"));
                    dto.setMember_name(rs.getString("username"));
                    dto.setMember_phone(rs.getString("userphone"));
                    list.add(dto);
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
    
 // [추가] 내 신청 현황 목록 조회 (회원별)
    public List<EventApplyDto> getMyApplyList(String member_id) {
        List<EventApplyDto> list = new ArrayList<>();
        // 신청 정보와 행사 정보를 조인해서 가져옴
        String sql = "SELECT a.apply_id, a.apply_date, e.id AS event_id, e.title, e.start_date, e.end_date, e.imgfile " +
                     "FROM tbl_event_apply a " +
                     "JOIN tbl_event e ON a.event_id = e.id " +
                     "WHERE a.member_id = ? " +
                     "ORDER BY a.apply_id DESC";
        
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, member_id);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while(rs.next()) {
                    EventApplyDto dto = new EventApplyDto();
                    dto.setApply_id(rs.getInt("apply_id"));
                    dto.setApply_date(rs.getDate("apply_date"));
                    dto.setEvent_id(rs.getInt("event_id"));
                    
                    // 행사 정보 (EventDto 대신 EventApplyDto에 필드를 추가하거나, 여기서 처리)
                    // 편의상 EventApplyDto에 행사 제목 등을 담을 필드가 없으므로 
                    // EventApplyDto에 아래 필드들을 추가해야 합니다. (다음 단계 참조)
                    dto.setEvent_title(rs.getString("title")); 
                    dto.setStart_date(rs.getDate("start_date"));
                    dto.setEnd_date(rs.getDate("end_date"));
                    
                    list.add(dto);
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}