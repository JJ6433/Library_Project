package model;

import java.sql.Date;

public class WishDto {
    private int wish_id;
    private String member_id;
    private int book_id;
    private Date regdate;
    
    // 도서 정보 (JOIN용)
    private String title;
    private String author;
    private String imgfile;
    private String status;

    // Getter & Setter (이클립스 자동생성 사용)
    public int getWish_id() { return wish_id; }
    public void setWish_id(int wish_id) { this.wish_id = wish_id; }
    public String getMember_id() { return member_id; }
    public void setMember_id(String member_id) { this.member_id = member_id; }
    public int getBook_id() { return book_id; }
    public void setBook_id(int book_id) { this.book_id = book_id; }
    public Date getRegdate() { return regdate; }
    public void setRegdate(Date regdate) { this.regdate = regdate; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }
    public String getImgfile() { return imgfile; }
    public void setImgfile(String imgfile) { this.imgfile = imgfile; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}