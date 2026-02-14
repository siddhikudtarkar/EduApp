package com.edu.eduapp.model;

import java.util.Date;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.SequenceGenerator;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;

@Entity
@Table(name="TEST_RESULTS")
public class TestResult {
	
	@Id
	@GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "res_seq")
    @SequenceGenerator(name = "res_seq", sequenceName = "RESULT_SEQ", allocationSize = 1)
	@Column(name="RESULT_ID")
	private int resultId;
	
	@ManyToOne
	@JoinColumn(name="STUDENT_ID",nullable=false)
	private Student student;
	
	@Column(name="SCORE_PERCENT")
	private double scorePercent;
	
    @Column(name="DISCOUNT_PERCENT")
    private double discountPercent;
    
    @Column(name="TEST_DATE")
    @Temporal(TemporalType.TIMESTAMP)
    private Date testDate;
    
    @Column(name="ANS1")
    private String ans1;
    
    @Column(name="ANS2")
    private String ans2;
    
    @Column(name="ANS3")
    private String ans3;
    
    @Column(name="ANS4")
    private String ans4;
    
    @Column(name="ANS5")
    private String ans5;
   

	public TestResult() {}
    
 // Getters and Setters...
    public int getResultId() { return resultId; }
    public void setResultId(int resultId) { this.resultId = resultId; }
    public Student getStudent() { return student; }
    public void setStudent(Student student) { this.student = student; }
    public double getScorePercent() { return scorePercent; }
    public void setScorePercent(double scorePercent) { this.scorePercent = scorePercent; }
    public double getDiscountPercent() { return discountPercent; }
    public void setDiscountPercent(double discountPercent) { this.discountPercent = discountPercent; }
    public Date getTestDate() { return testDate; }
    public void setTestDate(Date testDate) { this.testDate = testDate; }
    
    
    public String getAns1() {
		return ans1;
	}

	public void setAns1(String ans1) {
		this.ans1 = ans1;
	}

	public String getAns2() {
		return ans2;
	}

	public void setAns2(String ans2) {
		this.ans2 = ans2;
	}

	public String getAns3() {
		return ans3;
	}

	public void setAns3(String ans3) {
		this.ans3 = ans3;
	}

	public String getAns4() {
		return ans4;
	}

	public void setAns4(String ans4) {
		this.ans4 = ans4;
	}

	public String getAns5() {
		return ans5;
	}

	public void setAns5(String ans5) {
		this.ans5 = ans5;
	}

}
