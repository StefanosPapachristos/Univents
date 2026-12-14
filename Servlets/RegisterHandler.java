package Servlets;

import java.io.IOException;
import java.util.regex.Pattern;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


public class RegisterHandler extends HttpServlet {

    public void doPost(HttpServletRequest request , HttpServletResponse response)
        throws IOException, ServletException { 

            response.setContentType("text/html; charset=UTF-8");
            String name = request.getParameter("name");
            String surname = request.getParameter("surname");
            String email= request.getParameter("email");
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String confirm = request.getParameter("confirm");

            int countErrors = 0;
             try {
                
                if ( name == null && surname == null && email == null && username == null && password == null && confirm == null ) {        
                       throw new Exception("No parameters specified!");       
                }
                
                if (name == null || name.trim().length() == 0 ){
                        countErrors ++;
                }
                if (surname == null || surname.trim().length() == 0 ){
                        countErrors ++;
                }

                String ePattern = "^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@((\\[[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}\\])|(([a-zA-Z\\-0-9]+\\.)+[a-zA-Z]{2,}))$";
                java.util.regex.Pattern p = java.util.regex.Pattern.compile(ePattern);
                if (email == null || !p.matcher(email).matches() ){
                        countErrors ++;
                }
                if (username == null || username.trim().length() < 5 ){
                        countErrors ++;
                }
                if (password == null || password.trim().length() == 0 ){
                        countErrors ++;
                }
                if ( !password.equals(confirm) ) {
                    request.setAttribute("error_message" , "Password and confirmation do not match.");
                    request.getRequestDispatcher("/vscode_ismgroup19/JSPizz/register.jsp").forward(request, response);
                    return;
                }

                if (countErrors > 0) {
                    request.setAttribute("error_message", "Form has " + (countErrors == 1 ? "1 error" : countErrors + " errors"));
                    request.getRequestDispatcher("/vscode_ismgroup19/register.jsp").forward(request, response);
                    return;

                } else { 
                   Student student = new Student(name, surname, email, username, password);
                   UserDAO userDAO = new UserDAO();

                   try {
                      userDAO.register(student);
                      request.setAttribute("student_obj", student);
                      request.getRequestDispatcher("/vscode_ismgroup19/home.jsp").forward(request, response);
                      return;
                   } catch (Exception e) {
                       request.setAttribute("error_message", e.getMessage());
                       request.getRequestDispatcher("/vscode_ismgroup19/register.jsp").forward(request, response);
                       return;
                   }
                }
                

            } catch (Exception e) {
                   
                request.setAttribute("errorMessage", e.getMessage());
                request.getRequestDispatcher("/vscode_ismgroup19/JSPizz/home .jsp").forward(request, response);
                return;                   
            }
     
        }
        
    }

     

