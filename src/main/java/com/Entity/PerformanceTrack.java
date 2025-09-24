package com.Entity;


import javax.persistence.*;
import java.util.Date;

@Entity
@Table
public class PerformanceTrack {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int performanceId;
	private String performanceStatus;
	private int totalRul;
	private int totalWicket;
	
	@OneToOne
	private Player player;
	
	
	
	public PerformanceTrack() {
		super();
	}
	public int getPerformanceId() {
		return performanceId;
	}
	public void setPerformanceId(int performanceId) {
		this.performanceId = performanceId;
	}
	public String getPerformanceStatus() {
		return performanceStatus;
	}
	public void setPerformanceStatus(String performanceStatus) {
		this.performanceStatus = performanceStatus;
	}
	public int getTotalRul() {
		return totalRul;
	}
	public void setTotalRul(int totalRul) {
		this.totalRul = totalRul;
	}
	public int getTotalWicket() {
		return totalWicket;
	}
	public void setTotalWicket(int totalWicket) {
		this.totalWicket = totalWicket;
	}
	
	public Player getPlayer() {
		return player;
	}
	public void setPlayer(Player player) {
		this.player = player;
	}
	@Override
	public String toString() {
		return "PerformanceTrack [performanceId=" + performanceId + ", performanceStatus=" + performanceStatus
				+ ", totalRul=" + totalRul + ", totalWicket=" + totalWicket + "]";
	}
	
	
}
