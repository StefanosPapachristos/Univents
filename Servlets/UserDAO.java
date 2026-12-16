package Servlets;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    public List<Student> getUsers() throws Exception {
        DB db = new DB();
        Connection con = null;
        String sql = "SELECT * FROM student;";
        List<Student> users = new ArrayList<Student>();

        try {
            con = db.getConnection();
            PreparedStatement stmt = con.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                users.add(new Student(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("surname"),
                        rs.getString("email"),
                        rs.getString("username"),
                        rs.getString("password")));
            }

            rs.close();
            stmt.close();
            return users;

        } catch (Exception e) {
            throw new Exception(e.getMessage());
        } finally {
            try {
                db.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    public Student findUser(String username) throws Exception {
        DB db = new DB();
        Connection con = null;
        String sql = "SELECT * FROM student WHERE username=?;";

        try {
            con = db.getConnection();
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setString(1, username);
            ResultSet rs = stmt.executeQuery();

            if (!rs.next()) {
                rs.close();
                stmt.close();
                return null;
            }

            Student student = new Student(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("surname"),
                    rs.getString("email"),
                    rs.getString("username"),
                    rs.getString("password"));

            rs.close();
            stmt.close();
            return student;

        } catch (Exception e) {
            throw new Exception(e.getMessage());
        } finally {
            try {
                db.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    public User authenticate(String username, String password) throws Exception {
        DB db = new DB();
        Connection con = null;
        String sql = "SELECT * FROM user WHERE username=? AND password=?;";

        try {
            con = db.getConnection();
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setString(1, username);
            stmt.setString(2, password);
            ResultSet rs = stmt.executeQuery();

            if (!rs.next()) {
                rs.close();
                stmt.close();
                throw new Exception("Wrong username or password");
            }

            // Constructor ΜΕ id από τη βάση
            User user = new User(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("surname"),
                    rs.getString("email"),
                    rs.getString("username"),
                    rs.getString("password"));

            rs.close();
            stmt.close();
            return user;

        } catch (Exception e) {
            throw new Exception(e.getMessage());
        } finally {
            try {
                db.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    public void register(Student student) throws Exception {
        DB db = new DB();
        Connection con = null;
        String checkSql = "SELECT * FROM user WHERE username=? OR email=?;";
        String insertUserSql = "INSERT INTO user (name, surname, email, username, password) VALUES (?, ?, ?, ?, ?);";
        String insertStudentSql = "INSERT INTO student (id, name, surname, email, username, password) VALUES (?, ?, ?, ?, ?, ?);";

        try {
            con = db.getConnection();

            // 1. Έλεγχος αν υπάρχει ήδη username ή email
            PreparedStatement checkStmt = con.prepareStatement(checkSql);
            checkStmt.setString(1, student.getUsername());
            checkStmt.setString(2, student.getEmail());
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) {
                rs.close();
                checkStmt.close();
                throw new Exception("Sorry, username or email already registered");
            }
            rs.close();
            checkStmt.close();

            // 2. Εισαγωγή στον πίνακα user και ανάκτηση του AUTO_INCREMENT id
            PreparedStatement insertUserStmt = con.prepareStatement(insertUserSql, Statement.RETURN_GENERATED_KEYS);
            insertUserStmt.setString(1, student.getName());
            insertUserStmt.setString(2, student.getSurname());
            insertUserStmt.setString(3, student.getEmail());
            insertUserStmt.setString(4, student.getUsername());
            insertUserStmt.setString(5, student.getPassword());
            insertUserStmt.executeUpdate();

            ResultSet generatedKeys = insertUserStmt.getGeneratedKeys();
            if (generatedKeys.next()) {
                student.setId(generatedKeys.getInt(1));
            }
            generatedKeys.close();
            insertUserStmt.close();

            // 3. Εισαγωγή στον πίνακα student με το ίδιο id
            PreparedStatement insertStudentStmt = con.prepareStatement(insertStudentSql);
            insertStudentStmt.setInt(1, student.getId());
            insertStudentStmt.setString(2, student.getName());
            insertStudentStmt.setString(3, student.getSurname());
            insertStudentStmt.setString(4, student.getEmail());
            insertStudentStmt.setString(5, student.getUsername());
            insertStudentStmt.setString(6, student.getPassword());
            insertStudentStmt.executeUpdate();
            insertStudentStmt.close();

        } catch (Exception e) {
            throw new Exception(e.getMessage());
        } finally {
            try {
                db.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
