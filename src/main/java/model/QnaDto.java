package model;

import java.sql.Date;

public class QnaDto {
    private int qna_id;
    private String subject;
    private String content;
    private String writer;
    private Date regdate;
    private int readcount;
    private String status;       // 'N':대기, 'Y':완료
    private String answer_content;
    private Date answer_date;
    
    // [추가] JOIN용 필드 (작성자 이름)
    private String writer_name;

    // Getter & Setter
    public int getQna_id() { return qna_id; }
    public void setQna_id(int qna_id) { this.qna_id = qna_id; }
    public String getSubject() { return subject; }
    public void setSubject(String subject) { this.subject = subject; }
    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }
    public String getWriter() { return writer; }
    public void setWriter(String writer) { this.writer = writer; }
    public Date getRegdate() { return regdate; }
    public void setRegdate(Date regdate) { this.regdate = regdate; }
    public int getReadcount() { return readcount; }
    public void setReadcount(int readcount) { this.readcount = readcount; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getAnswer_content() { return answer_content; }
    public void setAnswer_content(String answer_content) { this.answer_content = answer_content; }
    public Date getAnswer_date() { return answer_date; }
    public void setAnswer_date(Date answer_date) { this.answer_date = answer_date; }
    public String getWriter_name() { return writer_name; }
    public void setWriter_name(String writer_name) { this.writer_name = writer_name; }
}