package com.Entity;
import java.util.ArrayList;
import java.util.List;

import javax.persistence.*;

@Entity
@Table
public class Coach {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int cId;
	private String cName;
	private String cEmail;
	private String cPassword;
	private String cPhone;
	private String cGender;
	private String cAddress;
	private String cSpecialization;
	private int cExperiences;
	private int cAge;
	private String cImage;
	@OneToMany(mappedBy = "coach")
	private List<Player> plaer=new ArrayList<Player>();
	@OneToMany(mappedBy= "Tcoach")
	private List<Traning> traning;
	@OneToMany(mappedBy = "NCoach")
	private List<Notification> notification;
	public Coach() {
		super();
	}
	public Coach(String cName, String cEmail,String cPassword, String cPhone, String cGender, String cAddress, String cSpecialization,
			int cExperiences, int cAge, String cImage) {
		super();
		this.cName = cName;
		this.cEmail = cEmail;
		this.cPassword=cPassword;
		this.cPhone = cPhone;
		this.cGender = cGender;
		this.cAddress = cAddress;
		this.cSpecialization = cSpecialization;
		this.cExperiences = cExperiences;
		this.cAge = cAge;
		this.cImage = cImage;
	}
	
	public String getcPassword() {
		return cPassword;
	}
	public void setcPassword(String cPassword) {
		this.cPassword = cPassword;
	}
	public int getcId() {
		return cId;
	}
	public void setcId(int cId) {
		this.cId = cId;
	}
	public String getcName() {
		return cName;
	}
	public void setcName(String cName) {
		this.cName = cName;
	}
	public String getcEmail() {
		return cEmail;
	}
	public void setcEmail(String cEmail) {
		this.cEmail = cEmail;
	}
	public String getcPhone() {
		return cPhone;
	}
	public void setcPhone(String cPhone) {
		this.cPhone = cPhone;
	}
	public String getcGender() {
		return cGender;
	}
	public void setcGender(String cGender) {
		this.cGender = cGender;
	}
	public String getcAddress() {
		return cAddress;
	}
	public void setcAddress(String cAddress) {
		this.cAddress = cAddress;
	}
	public String getcSpecialization() {
		return cSpecialization;
	}
	public void setcSpecialization(String cSpecialization) {
		this.cSpecialization = cSpecialization;
	}
	public int getcExperiences() {
		return cExperiences;
	}
	public void setcExperiences(int i) {
		this.cExperiences = i;
	}
	public int getcAge() {
		return cAge;
	}
	public void setcAge(int cAge) {
		this.cAge = cAge;
	}
	public String getcImage() {
		return cImage;
	}
	public void setcImage(String cImage) {
		this.cImage = cImage;
	}
	
	public List<Player> getPlaer() {
		return plaer;
	}
	public void setPlaer(List<Player> plaer) {
		this.plaer = plaer;
	}
	
	public List<Traning> getTraning() {
		return traning;
	}
	public void setTraning(List<Traning> traning) {
		this.traning = traning;
	}
	
	public List<Notification> getNotification() {
		return notification;
	}
	public void setNotification(List<Notification> notification) {
		this.notification = notification;
	}
	@Override
	public String toString() {
		return "Coach [cId=" + cId + ", cName=" + cName + ", cEmail=" + cEmail + ", cPhone=" + cPhone + ", cGender="
				+ cGender + ", cAddress=" + cAddress + ", cSpecialization=" + cSpecialization + ", cExperiences="
				+ cExperiences + ", cAge=" + cAge + ", cImage=" + cImage + "]";
	}
	
	
}
