package com.Servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;

import com.Dao.coachDao;
import com.Entity.Coach;
import com.Factory.FactoryProvider;

@WebServlet("/coach")
@MultipartConfig
public class coach extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out=response.getWriter();
		
		String name=request.getParameter("name");
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		String phone=request.getParameter("phone");
		String address=request.getParameter("address");
		String gender=request.getParameter("gender");
		int age=Integer.parseInt(request.getParameter("age"));
		String specialization=request.getParameter("specialization");
		int experience=Integer.parseInt(request.getParameter("experience"));
		Part part=request.getPart("image");

		Coach c=new Coach();
		c.setcName(name);
		c.setcEmail(email);
		c.setcPassword(password);
		c.setcPhone(phone);
		c.setcAddress(address);
		c.setcGender(gender);
		c.setcAge(age);
		c.setcSpecialization(specialization);
		c.setcExperiences(experience);
		c.setcImage(part.getSubmittedFileName());
		
		
		coachDao cd=new coachDao(FactoryProvider.getFactory());
		cd.saveCoach(c);
		
		//image upload
		String FileName=part.getSubmittedFileName();
		String UploadImage="D:\\ForProject\\CCMS\\src\\main\\webapp\\images\\"+FileName;
		
		try {
			FileOutputStream fos=new FileOutputStream(UploadImage);
			InputStream is=part.getInputStream();
			byte[] data=new byte[is.available()];
			is.read(data);
			fos.write(data);
			fos.close();
			
		}catch (Exception e) {
			// TODO: handle exception
		}
		
		
		HttpSession session=request.getSession();
		session.setAttribute("coach_add", "COACH ADDEDD SUCCESSFULLY ");
		response.sendRedirect("admin.jsp");
		return;
		
		
			}
		}


