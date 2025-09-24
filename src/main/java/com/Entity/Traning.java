package com.Entity;
import javax.persistence.*;

@Entity
@Table
public class Traning {

	@Id 
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int tId;
	private String tDate;
	private String tTime;
	private String tFocus;
	@ManyToOne
	private Coach Tcoach;
	public Traning(String tDate, String tTime, String tFocus) {
		super();
		this.tDate = tDate;
		this.tTime = tTime;
		this.tFocus = tFocus;
	}
	public Traning() {
		super();
	}
	public int gettId() {
		return tId;
	}
	public void settId(int tId) {
		this.tId = tId;
	}
	public String gettDate() {
		return tDate;
	}
	public void settDate(String tDate) {
		this.tDate = tDate;
	}
	public String gettTime() {
		return tTime;
	}
	public void settTime(String tTime) {
		this.tTime = tTime;
	}
	public String gettFocus() {
		return tFocus;
	}
	public void settFocus(String tFocus) {
		this.tFocus = tFocus;
	}
	
	public Coach getCoach() {
		return Tcoach;
	}
	public void setCoach(Coach Tcoach) {
		this.Tcoach =Tcoach;
	}
	@Override
	public String toString() {
		return "Traning [tId=" + tId + ", tDate=" + tDate + ", tTime=" + tTime + ", tFocus=" + tFocus + "]";
	}
	
	
	
}
