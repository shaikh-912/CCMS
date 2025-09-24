package com.Dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.Entity.Notification;



public class notificationDao {

	private SessionFactory factory;
	public notificationDao(SessionFactory factory) {
		this.factory=factory;
	}
	
	public boolean saveNotification(Notification n) {
		boolean save=false;
		Session session=this.factory.openSession();
		Transaction tx=session.beginTransaction();
		try {
			session.save(n);
			tx.commit();
			save=true;
			
		}catch (Exception e) {
			e.printStackTrace();
			tx.rollback();
			save=false;
		}finally {
			session.close();
		}
		return save;
	}
	
	public List<Notification> getAllNotification(int cId) {
		List<Notification> n=null;
		Session s=this.factory.openSession();
		try	{
			Query q=s.createQuery("from Notification as n where n.NCoach.cId=:id");
			q.setParameter("id", cId);
			n=q.list();
			
		}catch (Exception e) {
			e.printStackTrace();
		}finally {
			s.close();
		}
		return n;
	}
	
}
