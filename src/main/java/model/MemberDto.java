package model;

public class MemberDto {
    private String userid;
    private String userpw;
    private String username;
    private String userphone;
    private String userrole;
    private String regdate;

    // Getter, Setter 생성 (우클릭 -> Source -> Generate Getters and Setters)
    public String getUserid() { return userid; }
    public void setUserid(String userid) { this.userid = userid; }
    public String getUserpw() { return userpw; }
    public void setUserpw(String userpw) { this.userpw = userpw; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getUserphone() { return userphone; }
    public void setUserphone(String userphone) { this.userphone = userphone; }
    public String getUserrole() { return userrole; }
    public void setUserrole(String userrole) { this.userrole = userrole; }
    public String getRegdate() { return regdate; }
    public void setRegdate(String regdate) { this.regdate = regdate; }
}