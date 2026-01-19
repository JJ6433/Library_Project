package util;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordBcrypt {
	
	public static String hashPassword(String password) {
		return BCrypt.hashpw(password, BCrypt.gensalt());
		// gensalt() 메소드는 salt를 자동으로 생성
		// salt : 해시 함수에 추가되는 임의의 데이터로,
		// 동일한 비밀번호라도 솔트가 다르면 해시값이 달라짐
		// 해시 비밀번호 반환
	}
	
	public static boolean checkPassword(String password, String hashed) {
		return BCrypt.checkpw(password, hashed);
		// 일치하면 true, 아니면 false 반환
	}
}
