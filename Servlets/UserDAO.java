package Servlets;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;



public class UserDAO {

	/**
	 * This method returns a List with all Users
	 *
	 * @return List<Student>
	 */
	public List<Student> getUsers() throws Exception {


		DB db = new DB();
		Connection con = null;
		String sql = "SELECT * FROM users_univents;";
		List<Student> users = new ArrayList<Student>();

		try {
			con = db.getConnection();
			PreparedStatement stmt = con.prepareStatement(sql);
			ResultSet rs = stmt.executeQuery();

			while (rs.next()) {
				users.add(new Student(rs.getString("firstname"),
						rs.getString("lastname"),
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

	} //End of getUsers

	/**
	 * Search user by username
	 *
	 * @param username, String
	 * @return Student, the Student object or null
	 * @throws Exception
	 */
	public Student findUser(String username) throws Exception {


		DB db = new DB();
		Connection con = null;
		String sql = "SELECT * FROM users_univents WHERE username=?;";

		try {
			con = db.getConnection();
			PreparedStatement stmt = con.prepareStatement(sql);
			stmt.setString(1, username);
			ResultSet rs = stmt.executeQuery();

			if (!rs.next()) {
				rs.close();
				stmt.close();
				throw new Exception("This Username already exists");
			}

			Student user = new Student(rs.getString("firstname"),
					rs.getString("lastname"),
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

	} //End of findUser

	/**
	 * This method is used to authenticate a user.
	 *
	 * @param username, String
	 * @param password, String
	 * @return Student, the Student object
	 * @throws Exception, if the credentials are not valid
	 */
	public Student authenticate(String username, String password) throws Exception {

		DB db = new DB();
		Connection con = null;
		String sql = "SELECT * FROM users_univents WHERE username=? AND password=?;";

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

			Student user = new Student(rs.getString("firstname"),
					rs.getString("lastname"),
					rs.getString("email"),
					username,
					password);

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

	} //End of authenticate

	/**
	 * Register/create new Student.
	 *
	 * @param user, Student
	 * @throws Exception, if encounter any error.
	 */
	public void register(Student user) throws Exception {


		DB db = new DB();
		Connection con = null;
		String checkSql = "SELECT * FROM users_univents WHERE username=? OR email=?;";
		String insertSql = "INSERT INTO users_univents (username, firstname, lastname, email, password) VALUES (?, ?, ?, ?, ?);";

		try {
			con = db.getConnection();

			// 1. Έλεγχος αν υπάρχει ήδη username ή email
			PreparedStatement checkStmt = con.prepareStatement(checkSql);
			checkStmt.setString(1, user.getUsername());
			checkStmt.setString(2, user.getEmail());
			ResultSet rs = checkStmt.executeQuery();

			if (rs.next()) {
				rs.close();
				checkStmt.close();
				throw new Exception("Sorry, username or email already registered");
			}
			rs.close();
			checkStmt.close();

			// 2. Εισαγωγή του νέου χρήστη
			PreparedStatement insertStmt = con.prepareStatement(insertSql);
			insertStmt.setString(1, user.getUsername());
			insertStmt.setString(2, user.getName());
			insertStmt.setString(3, user.getSurname());
			insertStmt.setString(4, user.getEmail());
			insertStmt.setString(5, user.getPassword());
			insertStmt.executeUpdate();
			insertStmt.close();

		} catch (Exception e) {
			throw new Exception(e.getMessage());
		} finally {
			try {
				db.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}

	}//end of register

} //End of class
