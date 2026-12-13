package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;

import com.dao.AdminDao;
import com.model.itemsModel;
import com.model.subitemsModel;

@WebServlet("/AdminController")
@MultipartConfig(fileSizeThreshold = 1024*1024*512,
maxFileSize = 1024*1024*512,
maxRequestSize = 1024*1024*512)
public class AdminController extends HttpServlet {
	private static final long serialVersionUID = 1L;
 public AdminController() {
        super();
        // TODO Auto-generated constructor stub
    }

private String extractfilename(Part file) {
	String cd=file.getHeader("content-disposition");
	System.out.println(cd);
	String[]items=cd.split(";");
	for(String string:items) {
		if(string.trim().startsWith("filename")) {
			return string.substring(string.indexOf("=")+2,string.length()-1);
		}
	}
	return "";
}
 
protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}
protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		PrintWriter out=response.getWriter();
		String action=request.getParameter("action");
		if(action.equalsIgnoreCase("login"))
		{
			String username=request.getParameter("username");
			String password=request.getParameter("password");
			
			if(username.equals("admin")&& password.equals("admin"))
			{
				response.sendRedirect("admin/dashboard.jsp");
			}
			else
			{
				out.println("<script type=\"text/javascript\">");
				out.println("alert('Invalid Username or Password.')");
				out.println("window.location.href='admin/index.jsp';");
				out.println("</script>");
			}
		}
		/* login complete */
		
		/* item add */
			else if(action.equalsIgnoreCase("additems"))
			{
				String savePath=
						  "C:\\Users\\bhelo\\eclipse-workspace\\WEBSITE\\src\\main\\webapp\\itemimg";
						  File fileSaveDir=new File(savePath); if(!fileSaveDir.exists()) {
						  fileSaveDir.mkdir(); }
						  
						  Part file=request.getPart("image"); 
						  String fileName=extractfilename(file);
						  file.write(savePath+File.separator+fileName);
						  
						  itemsModel im=new itemsModel();
						  im.setItemname(request.getParameter("itemname")); 
						  im.setImage(fileName);
						 
	
				int x=new AdminDao().addNewItems(im);
				if(x>0)
				{
					out.println("<script type=\"text/javascript\">");
					out.println("alert('Ur New Item Has Been Added Successfully.')");
					out.println("window.location.href='admin/dashboard.jsp';");
					out.println("</script>");

				}
				else
				{
					out.println("<script type=\"text/javascript\">");
					out.println("alert('Ur Item Not Added Successfully.')");
					out.println("window.location.href='admin/additems.jsp';");
					out.println("</script>");

				}
			}
		
		/* sub item add */
			else if(action.equalsIgnoreCase("addsubitems"))
			{
				String savePath=
						  "C:\\Users\\bhelo\\eclipse-workspace\\WEBSITE\\src\\main\\webapp\\subitemimg";
						  File fileSaveDir=new File(savePath); if(!fileSaveDir.exists()) {
						  fileSaveDir.mkdir(); }
						  
						  Part file=request.getPart("image"); 
						  String fileName=extractfilename(file);
						  file.write(savePath+File.separator+fileName);
						  
						  subitemsModel sim=new subitemsModel();
						  sim.setItemid(Integer.parseInt(request.getParameter("itemid")));
						  sim.setSubitemname(request.getParameter("subitemname"));
						  sim.setProvideitem(request.getParameter("provideitem"));
						  sim.setPrice(request.getParameter("price"));
						  sim.setImg(fileName);
						 
	
				int x=new AdminDao().addNewSubItems(sim);
				if(x>0)
				{
					out.println("<script type=\"text/javascript\">");
					out.println("alert('Ur New Sub Item Has Been Added Successfully.')");
					out.println("window.location.href='admin/dashboard.jsp';");
					out.println("</script>");

				}
				else
				{
					out.println("<script type=\"text/javascript\">");
					out.println("alert('Ur Sub Item Not Added Successfully.')");
					out.println("window.location.href='admin/addsubitems.jsp';");
					out.println("</script>");

				}
			}
		
		
		
		
		}


	}


