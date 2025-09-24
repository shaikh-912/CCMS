package com.Entity;
import javax.persistence.*;

@Entity
@Table
public class Player {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int pid;
	private String pName;
	private String pEmail;
	private String pPassword;
	private String pPhone;
	private String pAddress;
	private String pGender;
	private String pRole;
	private int pAge;
	@ManyToOne
	private Coach coach;
	@OneToOne(mappedBy = "player", cascade = CascadeType.ALL, orphanRemoval = true)
	private PerformanceTrack pt;
	public Player() {
		super();
	}
	public Player(String pName, String pEmail, String pPhone, String pAddress, String pGender, String pRole, int pAge) {
		super();
		this.pName = pName;
		this.pEmail = pEmail;
		this.pPhone = pPhone;
		this.pAddress = pAddress;
		this.pGender = pGender;
		this.pRole = pRole;
		this.pAge = pAge;
	}
	
	public Player(String pName, String pEmail, String pPassword, String pPhone, String pAddress, String pGender,
			String pRole, int pAge) {
		super();
		this.pName = pName;
		this.pEmail = pEmail;
		this.pPassword = pPassword;
		this.pPhone = pPhone;
		this.pAddress = pAddress;
		this.pGender = pGender;
		this.pRole = pRole;
		this.pAge = pAge;
	}
	public int getPid() {
		return pid;
	}
	public void setPid(int pid) {
		this.pid = pid;
	}
	public String getpName() {
		return pName;
	}
	public void setpName(String pName) {
		this.pName = pName;
	}
	public String getpEmail() {
		return pEmail;
	}
	public void setpEmail(String pEmail) {
		this.pEmail = pEmail;
	}
	public String getpPhone() {
		return pPhone;
	}
	public void setpPhone(String pPhone) {
		this.pPhone = pPhone;
	}
	public String getpAddress() {
		return pAddress;
	}
	public void setpAddress(String pAddress) {
		this.pAddress = pAddress;
	}
	public String getpGender() {
		return pGender;
	}
	public void setpGender(String pGender) {
		this.pGender = pGender;
	}
	public String getpRole() {
		return pRole;
	}
	public void setpRole(String pRole) {
		this.pRole = pRole;
	}
	public int getpAge() {
		return pAge;
	}
	public void setpAge(int pAge) {
		this.pAge = pAge;
	}
	
	public String getpPassword() {
		return pPassword;
	}
	public void setpPassword(String pPassword) {
		this.pPassword = pPassword;
	}
	
	public Coach getCoach() {
		return coach;
	}
	public void setCoach(Coach coach) {
		this.coach = coach;
	}
	
	public PerformanceTrack getPt() {
		return pt;
	}
	public void setPt(PerformanceTrack pt) {
		this.pt = pt;
	}
	@Override
	public String toString() {
		return "Player [pid=" + pid + ", pName=" + pName + ", pEmail=" + pEmail + ", pPhone=" + pPhone + ", pAddress="
				+ pAddress + ", pGender=" + pGender + ", pRole=" + pRole + ", pAge=" + pAge + "]";
	}
	
}
