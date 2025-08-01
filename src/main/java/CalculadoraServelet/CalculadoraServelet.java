/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package CalculadoraServelet;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import logica.Logica;


@WebServlet(name = "CalculadoraServelet", urlPatterns = {"/CalculadoraServelet"})
public class CalculadoraServelet extends HttpServlet {

    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
      
        }
   
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

   
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
     
  String expresion = request.getParameter("expresion");
    double resultado = 0;

    try {
        resultado = Logica.evaluar(expresion); 
        response.getWriter().write(String.valueOf(resultado));
    } catch (Exception e) {
          response.setContentType("text/plain");
        response.getWriter().write("Error: " + e.getMessage());
    }


  }


    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
