package com.library.bean;

import java.io.Serializable;
import java.sql.Date;

/**
 * JavaBean representing an Issue/Return record.
 */
public class Issue implements Serializable {
    private static final long serialVersionUID = 1L;

    private int issueId;
    private String rollNo;
    private String bookId;
    private Date issueDate;
    private Date returnDate;

    public Issue() {
    }

    public Issue(int issueId, String rollNo, String bookId, Date issueDate, Date returnDate) {
        this.issueId = issueId;
        this.rollNo = rollNo;
        this.bookId = bookId;
        this.issueDate = issueDate;
        this.returnDate = returnDate;
    }

    public int getIssueId() {
        return issueId;
    }

    public void setIssueId(int issueId) {
        this.issueId = issueId;
    }

    public String getRollNo() {
        return rollNo;
    }

    public void setRollNo(String rollNo) {
        this.rollNo = rollNo;
    }

    public String getBookId() {
        return bookId;
    }

    public void setBookId(String bookId) {
        this.bookId = bookId;
    }

    public Date getIssueDate() {
        return issueDate;
    }

    public void setIssueDate(Date issueDate) {
        this.issueDate = issueDate;
    }

    public Date getReturnDate() {
        return returnDate;
    }

    public void setReturnDate(Date returnDate) {
        this.returnDate = returnDate;
    }
}
