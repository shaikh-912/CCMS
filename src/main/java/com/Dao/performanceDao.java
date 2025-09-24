package com.Dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.Entity.PerformanceTrack;

public class performanceDao {

	private SessionFactory factory;
	public performanceDao(SessionFactory factory) {
		this.factory=factory;
	}
	
	public boolean savePerformance(PerformanceTrack pt) {
		boolean save=false;
		Session s=this.factory.openSession();
		Transaction tx=s.beginTransaction();
		try {
			s.save(pt);
			tx.commit();
			save=true;
			
		}catch (Exception e) {
			e.printStackTrace();
			tx.rollback();
			
		}finally {
			s.close();
		}
		return save;
	}
	
	
	public PerformanceTrack getPerformanceByPlayer(int playerId) {
		Session s=this.factory.openSession();
		PerformanceTrack pt=null;
		try {
			Query q=s.createQuery("from PerformanceTrack as pt where pt.player.pid=:p");
			q.setParameter("p",playerId);
			pt=(PerformanceTrack)q.uniqueResult();
		}catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}finally {
			s.close();
		}
		return pt;
	}
	
	public List<PerformanceTrack> getPerformanceByCoach(int coachId){
		List<PerformanceTrack> pt=null;
		Session s=this.factory.openSession();
		try {
			Query q = s.createQuery("from PerformanceTrack where coachId=:cid");
			q.setParameter("cid",coachId);
			pt=q.list();
		}catch (Exception e) {
			e.printStackTrace();
		}finally {
			s.close();
		}
		return pt;
	}
	
	
	
	
	
	
	
	
	
	
}
