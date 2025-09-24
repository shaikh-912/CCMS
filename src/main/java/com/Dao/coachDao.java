package com.Dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.Entity.Coach;

public class coachDao {
	private SessionFactory factory;
	
	public coachDao(SessionFactory factory){
		this.factory=factory;
	}
	
	public boolean saveCoach(Coach c) {
		boolean save=false;
		
		Session session=this.factory.openSession();
		Transaction tx=session.beginTransaction();
		
		try {
			session.save(c);
			tx.commit();
			save=true;
		}catch (Exception e) {
			e.printStackTrace();
			tx.rollback();
			save=false;
		}
		session.close();
		return save;
	}
	
	public List<Coach> getAllCoach(){
		Session session=this.factory.openSession();
		Query<Coach> q=session.createQuery("from Coach",Coach.class);
		List<Coach> list=q.list();
		session.close();
		return list;
	}
	public Coach getCoachById(int id) {
		Coach coach=null;
		try {
			Session session=this.factory.openSession();
			coach=session.get(Coach.class, id);
			session.close();
		}catch (Exception e) {
			e.printStackTrace();
			// TODO: handle exception
		}
		return coach;
	}
	public Coach getCoachByEmailandPassword(String email,String password) {
		Coach coach=null;
		try {
			Session session=this.factory.openSession();
			Query q=session.createQuery("from Coach where cEmail=:e and cPassword=:p");
			q.setParameter("e", email);
			q.setParameter("p", password);
			coach=(Coach)q.uniqueResult();
			session.close();
		}catch (Exception e) {
			e.printStackTrace();
			// TODO: handle exception
		}
		return coach;
	}
	
	
	public boolean updateCoach(int cid) {
		boolean update=false;
		Session s=this.factory.openSession();
		Transaction tx=s.beginTransaction();
		Coach c=s.get(Coach.class, cid);
		try {
			s.update(c);
			tx.commit();
			update=true;
			
		}catch (Exception e) {
			tx.rollback();
			update=false;
			e.printStackTrace();
		}finally {
			s.close();
		}
		return update;
	}
	
	public boolean deleteCoach(int cID) {
		boolean del=false;
		Session s=this.factory.openSession();
		Transaction tx=s.beginTransaction();
		try {
			Coach c=s.get(Coach.class, cID);
			s.delete(c);
			tx.commit();
			del=true;
		}catch (Exception e) {
			e.printStackTrace();
			tx.rollback();
			del=false;
		}
		return del;
	}
	
	
	
	
	
	
	
	
}
