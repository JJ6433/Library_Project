package model;

import java.sql.Date;

public class LoanDto {
    private int loan_id;
    private int book_id;
    private String member_id;
    private Date loan_date;
    private Date return_date;
    private String return_status;

    // 도서 정보 조인을 위해 추가 (나중에 목록 보여줄 때 필요)
    private String title;
    private String author;
    private String imgfile;

    // Getter & Setter (이클립스 자동 생성 사용)
    public int getLoan_id() { return loan_id; }
    public void setLoan_id(int loan_id) { this.loan_id = loan_id; }
    public int getBook_id() { return book_id; }
    public void setBook_id(int book_id) { this.book_id = book_id; }
    public String getMember_id() { return member_id; }
    public void setMember_id(String member_id) { this.member_id = member_id; }
    public Date getLoan_date() { return loan_date; }
    public void setLoan_date(Date loan_date) { this.loan_date = loan_date; }
    public Date getReturn_date() { return return_date; }
    public void setReturn_date(Date return_date) { this.return_date = return_date; }
    public String getReturn_status() { return return_status; }
    public void setReturn_status(String return_status) { this.return_status = return_status; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }
    public String getImgfile() { return imgfile; }
    public void setImgfile(String imgfile) { this.imgfile = imgfile; }
}