package com.Entity;
import javax.persistence.*;

@Entity
@Table
public class Notification {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int nId;
	private String nNotification;
	@ManyToOne
	private Coach NCoach;
	
	public int getnId() {
		return nId;
	}
	public void setnId(int nId) {
		this.nId = nId;
	}
	public String getnNotification() {
		return nNotification;
	}
	public void setnNotification(String nNotification) {
		this.nNotification = nNotification;
	}
	
	
	
	public Coach getNCoach() {
		return NCoach;
	}
	public void setNCoach(Coach nCoach) {
		NCoach = nCoach;
	}
	public Notification() {
		super();
	}
	public Notification(String nNotification) {
		super();
		this.nNotification = nNotification;
	}
	
	
	

}
