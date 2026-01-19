package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBManager {
    // 메서드명을 getConnection으로 수정
    public static Connection getConnection() {
        Connection conn = null;
        String driver = "oracle.jdbc.driver.OracleDriver";
        String url = "jdbc:oracle:thin:@localhost:1521:xe";
        String user = "jsl26";
        String pw ="1234";
        
        try {
            Class.forName(driver);
            conn = DriverManager.getConnection(url, user, pw);
        } catch(Exception e) {
            e.printStackTrace();
        }
        return conn;
    }
}