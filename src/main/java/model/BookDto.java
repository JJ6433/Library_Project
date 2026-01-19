package model;

public class BookDto {
    private int id;             // 등록번호 (Sequence: 1, 2, 3...)
    private String title;       // 도서명
    private String author;      // 저자
    private String publisher;   // 출판사
    private int pub_year;       // [추가] 발행연도 (예: 2024)
    private String isbn;        // ISBN
    private String description; // 도서 설명
    private String imgfile;     // 이미지 파일명
    private String category;    // 카테고리
    private String status;      // 대출 상태 (대출가능/대출중)
    private String recommend;   // 추천여부 (Y/N)

    // Getter & Setter
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }
    public String getPublisher() { return publisher; }
    public void setPublisher(String publisher) { this.publisher = publisher; }
    public int getPub_year() { return pub_year; }
    public void setPub_year(int pub_year) { this.pub_year = pub_year; }
    public String getIsbn() { return isbn; }
    public void setIsbn(String isbn) { this.isbn = isbn; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public String getImgfile() { return imgfile; }
    public void setImgfile(String imgfile) { this.imgfile = imgfile; }
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getRecommend() { return recommend; }
    public void setRecommend(String recommend) { this.recommend = recommend; }
}