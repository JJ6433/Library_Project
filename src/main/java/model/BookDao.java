package model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import util.DBManager;

public class BookDao {
    
    public Connection getConnection() throws Exception {
        return DBManager.getConnection();
    }
    
    // [등록] 신규 도서 등록 (ISBN 및 발행연도 포함)
    public int insertBook(BookDto dto) {
        int result = 0;
        String sql = "INSERT INTO tbl_book (id, title, author, publisher, pub_year, isbn, description, imgfile, category, status, recommend) "
                   + "VALUES (seq_book.NEXTVAL, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = getConnection(); PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, dto.getTitle());
            pstmt.setString(2, dto.getAuthor());
            pstmt.setString(3, dto.getPublisher());
            pstmt.setInt(4, dto.getPub_year());
            pstmt.setString(5, dto.getIsbn());
            pstmt.setString(6, dto.getDescription());
            pstmt.setString(7, dto.getImgfile());
            pstmt.setString(8, dto.getCategory());
            pstmt.setString(9, dto.getStatus());
            pstmt.setString(10, dto.getRecommend());
            result = pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }

    // [조회] 신간 도서 목록 (최근 등록순)
    public List<BookDto> getNewBooks(int limit) {
        List<BookDto> list = new ArrayList<>();
        String sql = "SELECT * FROM (SELECT * FROM tbl_book ORDER BY id DESC) WHERE ROWNUM <= ?";
        try (Connection conn = getConnection(); 
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, limit);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                list.add(mapResultSetToDto(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

 // [조회] 장르별 최신 추천 도서 1권씩 조회 (슬라이드용)
    public List<BookDto> getRecommendByGenre() {
        List<BookDto> list = new ArrayList<>();
        // 장르(category)별로 그룹화하여 ID 역순(최신순)으로 순번을 매기고, 순번이 1인 것만 가져옴
        String sql = "SELECT * FROM ( "
                   + "    SELECT ROW_NUMBER() OVER(PARTITION BY category ORDER BY id DESC) as rn, tbl_book.* "
                   + "    FROM tbl_book "
                   + "    WHERE recommend = 'Y' "
                   + ") WHERE rn = 1";
        
        try (Connection conn = getConnection(); 
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                list.add(mapResultSetToDto(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // [조회] 추천 도서 리스트
    public List<BookDto> getRecommendedBooks(int limit) {
        List<BookDto> list = new ArrayList<>();
        String sql = "SELECT * FROM (SELECT * FROM tbl_book WHERE recommend = 'Y' ORDER BY id DESC) WHERE ROWNUM <= ?";
        try (Connection conn = getConnection(); 
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, limit);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                list.add(mapResultSetToDto(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // [조회] 전체 도서 목록 (검색 및 페이징 처리)
    public List<BookDto> getBookList(int start, int end, String type, String keyword) {
        List<BookDto> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder();
        sql.append("SELECT * FROM (SELECT rownum rnum, a.* FROM (SELECT * FROM tbl_book WHERE 1=1 ");
        
        // 검색 조건 동적 생성
        if (keyword != null && !keyword.isEmpty()) {
            if ("title".equals(type)) sql.append(" AND title LIKE ? ");
            else if ("author".equals(type)) sql.append(" AND author LIKE ? ");
            else if ("publisher".equals(type)) sql.append(" AND publisher LIKE ? ");
            else if ("category".equals(type)) sql.append(" AND category = ? ");
            else sql.append(" AND (title LIKE ? OR author LIKE ? OR publisher LIKE ?) ");
            
            // 검색어 일치도에 따른 정렬 가중치 부여
            sql.append(" ORDER BY (CASE WHEN title = ? THEN 1 WHEN title LIKE ? THEN 2 ELSE 3 END), id DESC");
        } else {
            sql.append(" ORDER BY id DESC");
        }
        sql.append(" ) a) WHERE rnum BETWEEN ? AND ?");

        try (Connection conn = getConnection(); 
             PreparedStatement pstmt = conn.prepareStatement(sql.toString())) {
            int i = 1;
            if (keyword != null && !keyword.isEmpty()) {
                if ("category".equals(type)) {
                    pstmt.setString(i++, keyword);
                } else if ("all".equals(type)) {
                    pstmt.setString(i++, "%" + keyword + "%");
                    pstmt.setString(i++, "%" + keyword + "%");
                    pstmt.setString(i++, "%" + keyword + "%");
                } else {
                    pstmt.setString(i++, "%" + keyword + "%");
                }
                // 정렬용 파라미터 바인딩
                pstmt.setString(i++, keyword);     
                pstmt.setString(i++, keyword + "%"); 
            }
            pstmt.setInt(i++, start);
            pstmt.setInt(i++, end);
            
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                list.add(mapResultSetToDto(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
    
    // [조회] 조건에 맞는 전체 도서 수
    public int getTotalCount(String type, String keyword) {
        int count = 0;
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM tbl_book WHERE 1=1 ");
        
        if (keyword != null && !keyword.isEmpty()) {
            if ("title".equals(type)) sql.append(" AND title LIKE ? ");
            else if ("author".equals(type)) sql.append(" AND author LIKE ? ");
            else if ("publisher".equals(type)) sql.append(" AND publisher LIKE ? ");
            else if ("category".equals(type)) sql.append(" AND category = ? ");
            else sql.append(" AND (title LIKE ? OR author LIKE ? OR publisher LIKE ?) ");
        }

        try (Connection conn = getConnection(); 
             PreparedStatement pstmt = conn.prepareStatement(sql.toString())) {
            int i = 1;
            if (keyword != null && !keyword.isEmpty()) {
                if ("category".equals(type)) {
                    pstmt.setString(i++, keyword);
                } else if ("all".equals(type)) {
                    pstmt.setString(i++, "%" + keyword + "%");
                    pstmt.setString(i++, "%" + keyword + "%");
                    pstmt.setString(i++, "%" + keyword + "%");
                } else {
                    pstmt.setString(i++, "%" + keyword + "%");
                }
            }
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) count = rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }

    // [조회] 도서 상세 정보
    public BookDto getBookDetail(int id) {
        BookDto dto = null;
        String sql = "SELECT * FROM tbl_book WHERE id = ?";
        try (Connection conn = getConnection(); 
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                dto = mapResultSetToDto(rs);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return dto;
    }

 // [수정] 도서 정보 업데이트
    public int updateBook(BookDto dto) {
        int result = 0;
        String sql = "UPDATE tbl_book SET title=?, author=?, publisher=?, pub_year=?, isbn=?, "
                   + "description=?, imgfile=?, category=?, status=?, recommend=? WHERE id=?";
        
        try (Connection conn = getConnection(); PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, dto.getTitle());
            pstmt.setString(2, dto.getAuthor());
            pstmt.setString(3, dto.getPublisher());
            pstmt.setInt(4, dto.getPub_year());
            pstmt.setString(5, dto.getIsbn());
            pstmt.setString(6, dto.getDescription());
            pstmt.setString(7, dto.getImgfile());
            pstmt.setString(8, dto.getCategory());
            pstmt.setString(9, dto.getStatus());
            pstmt.setString(10, dto.getRecommend());
            pstmt.setInt(11, dto.getId());
            result = pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }

    // [삭제] 도서 삭제
    public int deleteBook(int id) {
        int result = 0;
        String sql = "DELETE FROM tbl_book WHERE id = ?";
        try (Connection conn = getConnection(); PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            result = pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        return result;
    }
    
 // [관리자] 도서 추천 상태 변경 (Y <-> N 토글)
    public int toggleRecommend(int id, String currentStatus) {
        int result = 0;
        // 현재 Y면 N으로, N이면 Y로 변경
        String newStatus = "Y".equals(currentStatus) ? "N" : "Y";
        String sql = "UPDATE tbl_book SET recommend = ? WHERE id = ?";
        
        try (Connection conn = getConnection(); 
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, newStatus);
            pstmt.setInt(2, id);
            result = pstmt.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        
        // 성공 시 변경된 상태 코드 반환 (1:성공, 0:실패) -> 로직 단순화를 위해 result 반환
        return result;
    }
    
    // [관리자] 현재 추천 중인 도서 목록만 조회 (관리 페이지용)
    public List<BookDto> getAdminRecommendedBooks() {
        List<BookDto> list = new ArrayList<>();
        String sql = "SELECT * FROM tbl_book WHERE recommend = 'Y' ORDER BY id DESC";
        try (Connection conn = getConnection(); 
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                list.add(mapResultSetToDto(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
    
    // [내부 매핑] ResultSet 데이터를 BookDto에 담기
    private BookDto mapResultSetToDto(ResultSet rs) throws SQLException {
        BookDto dto = new BookDto();
        dto.setId(rs.getInt("id"));
        dto.setTitle(rs.getString("title"));
        dto.setAuthor(rs.getString("author"));
        dto.setPublisher(rs.getString("publisher"));
        dto.setPub_year(rs.getInt("pub_year"));
        dto.setIsbn(rs.getString("isbn"));
        dto.setDescription(rs.getString("description"));
        dto.setImgfile(rs.getString("imgfile"));
        dto.setCategory(rs.getString("category"));
        dto.setStatus(rs.getString("status"));
        dto.setRecommend(rs.getString("recommend"));
        return dto;
    }
}