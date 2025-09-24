package com.Dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.Entity.Traning;

public class traningDao {
	private SessionFactory factory;
	
	public traningDao(SessionFactory factory) {
		this.factory=factory;
	}
	public boolean saveTraning(Traning t) {
		boolean save=false;
		Session session=this.factory.openSession();
		Transaction tx=session.beginTransaction();
		try {
			session.save(t);
			tx.commit();
			save=true;
			
		}catch (Exception e) {
			// TODO: handle exception
			tx.rollback();
			save=false;
		}finally {
			session.close();
		}
		return save;
	}
	public List<Traning> getTraning(int cId) {
		List<Traning> t=null;
		Session session =this.factory.openSession();
		try {
			Query q=session.createQuery("from Traning as t where t.Tcoach.cId=:c");
			q.setParameter("c", cId);
			t=q.list();
		}catch (Exception e) {
			e.printStackTrace();
		}finally {
			session.close();
		}
		return t;
	}
}
