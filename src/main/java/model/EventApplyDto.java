package model;

import java.sql.Date;

public class EventApplyDto {
    private int apply_id;
    private int event_id;
    private String member_id;
    private Date apply_date;

    // 관리자 목록 조회용 (회원 정보 JOIN)
    private String member_name;
    private String member_phone;
    private String event_title;
    private Date start_date;
    private Date end_date;
    
    // Getter & Setter
    
    public int getApply_id() { return apply_id; }
    public String getEvent_title() {
		return event_title;
	}
	public void setEvent_title(String event_title) {
		this.event_title = event_title;
	}
	public Date getStart_date() {
		return start_date;
	}
	public void setStart_date(Date start_date) {
		this.start_date = start_date;
	}
	public Date getEnd_date() {
		return end_date;
	}
	public void setEnd_date(Date end_date) {
		this.end_date = end_date;
	}
	public void setApply_id(int apply_id) { this.apply_id = apply_id; }
    public int getEvent_id() { return event_id; }
    public void setEvent_id(int event_id) { this.event_id = event_id; }
    public String getMember_id() { return member_id; }
    public void setMember_id(String member_id) { this.member_id = member_id; }
    public Date getApply_date() { return apply_date; }
    public void setApply_date(Date apply_date) { this.apply_date = apply_date; }
    public String getMember_name() { return member_name; }
    public void setMember_name(String member_name) { this.member_name = member_name; }
    public String getMember_phone() { return member_phone; }
    public void setMember_phone(String member_phone) { this.member_phone = member_phone; }
}