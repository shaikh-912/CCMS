package com.Dao;

import java.util.ArrayList;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.Entity.PerformanceTrack;
import com.Entity.Player;

public class playerDao {
	public static SessionFactory factory;
	
	public playerDao(SessionFactory factory){
		this.factory= factory;
	}
	public List<Player> getAllPlayer() {
		Session session=this.factory.openSession();
		Query q=session.createQuery("from Player");
		List<Player> list=q.list();
		return list;
	}
	
	public boolean playerDelete(int id) {
		boolean deleted=false;
		
		Session session=this.factory.openSession();
		Transaction tx=session.beginTransaction();
		
		Player p=session.get(Player.class, id);
		try {
		      Query q1 = session.createQuery("from PerformanceTrack where player.pId = :id");
		      q1.setParameter("id", id);
		      PerformanceTrack perf = (PerformanceTrack) q1.uniqueResult();
		      if (perf != null) {
		            session.delete(perf);   
		        }
		      if (p != null) {
		            session.delete(p);      // now delete player
		        }
		
			tx.commit();
			deleted=true;
			
		}catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			tx.rollback();
			deleted=false;
		}
		return deleted;
	}
	public Player getPlayerByEmailorPassword(String email,String password) {
		Player p = null;
		try {
			Session session=this.factory.openSession();
			Query q=session.createQuery("from Player where pEmail=:e and pPassword=:p");
			q.setParameter("e", email);
			q.setParameter("p", password);
		p = (Player)q.uniqueResult();
		
		}catch (Exception e) {
			e.printStackTrace();
			// TODO: handle exception
		}
		return p;
	}
	
	public List<Player> getPlayerNameandRole(int coachId) {
	    List<Player> list = new ArrayList<>();
	    Session session = this.factory.openSession();
	    try {
	        Query<Player> q = session.createQuery("from Player as p where p.coach.cId=:c", Player.class);
	        q.setParameter("c", coachId);
	        list = q.list();
	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        session.close();
	    }
	    return list;  // never null
	}

	public Player getPlayerById(int id) {
        Player player = null;
        Session session =this.factory.openSession();
        try {
            player = session.get(Player.class, id);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            session.close();
        }
        return player;
    }
	
	public boolean deletePlayer(int pid) {
		boolean delete=false;
		Session session = this.factory.openSession();
		Transaction tx=session.beginTransaction();
		try {
			Player p=session.get(Player.class, pid);
			if(p!=null) {
				session.delete(p);
				tx.commit();
				delete=true;
			}
		}catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			tx.rollback();
		}finally {
			session.close();
		}
		return delete;
	}
	public List<Player> getPlayerByCoachId(int cid){
		List<Player> p=null;
		Session session=this.factory.openSession();
		try {
			Query q = session.createQuery("from Player as p where p.coach.cId=:c");
			q.setParameter("c", cid);
			p=q.list();
		}catch (Exception e) {
			e.printStackTrace();
		}finally {
			session.close();
		}
		return p;
	}

	public boolean addPlayer(Player player) {
        boolean success = false;
        Transaction tx = null;
        try (Session session = factory.openSession()) {
            tx = session.beginTransaction();

            // Save player
            session.save(player);

            tx.commit();
            success = true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }
        return success;
    }
	
	
}
