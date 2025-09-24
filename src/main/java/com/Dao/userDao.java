package com.Dao;

import org.hibernate.query.Query;

import com.Entity.user;

import org.hibernate.Session;
import org.hibernate.SessionFactory;

public class userDao {
	private   SessionFactory fatory;
	public userDao(SessionFactory factory){
		this.fatory=factory;
	}
	
	public user getUserByEmailAndPassword(String email,String password) {
		
		user user=null;
		try {
			String query="from user where uEmail=:e and uPassword=:p";
			Session session=this.fatory.openSession();
			Query q=session.createQuery(query);
			q.setParameter("e", email);
			q.setParameter("p", password);
			
			user=(user)q.uniqueResult();
			
			session.close();
			
		}catch(Exception e ) {
			e.printStackTrace();
		}	
		return user;
		
		}
	
}
