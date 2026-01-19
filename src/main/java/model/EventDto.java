package model;

import java.sql.Date;

public class EventDto {
    private int id;
    private String title;
    private Date start_date;
    private Date end_date;
    private String content;
    private String imgfile;
    private Date regdate;

    // Getter & Setter
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public Date getStart_date() { return start_date; }
    public void setStart_date(Date start_date) { this.start_date = start_date; }
    public Date getEnd_date() { return end_date; }
    public void setEnd_date(Date end_date) { this.end_date = end_date; }
    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }
    public String getImgfile() { return imgfile; }
    public void setImgfile(String imgfile) { this.imgfile = imgfile; }
    public Date getRegdate() { return regdate; }
    public void setRegdate(Date regdate) { this.regdate = regdate; }
}