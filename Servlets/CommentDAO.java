package Servlets;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;


/**
 * CommentDAO provides all the necessary methods related to comments.
 *
 */
public class CommentDAO {

	/**
	 * This method returns a List with all the Comments of an Event,
	 * the newest first. The author name is taken from the student table.
	 *
	 * @param eventId, int
	 * @return List<Comment>
	 * @throws Exception
	 */
	public List<Comment> getCommentsByEvent(int eventId) throws Exception {

		List<Comment> comments = new ArrayList<Comment>();

		DB db = new DB();
		Connection con = null;
		PreparedStatement stmt = null;
		ResultSet rs = null;

		String sql = "SELECT c.comment_id, c.comment_text, c.comment_date, c.student_id, "
				+ "c.event_id, s.name, s.surname "
				+ "FROM comment c JOIN student s ON c.student_id = s.id "
				+ "WHERE c.event_id = ? ORDER BY c.comment_date DESC, c.comment_id DESC";

		try {
			con = db.getConnection();
			stmt = con.prepareStatement(sql);
			stmt.setInt(1, eventId);
			rs = stmt.executeQuery();

			while (rs.next()) {
				Comment comment = new Comment(
						rs.getInt("comment_id"),
						rs.getString("comment_text"),
						rs.getTimestamp("comment_date"),
						rs.getInt("student_id"),
						rs.getInt("event_id"),
						rs.getString("name") + " " + rs.getString("surname"));
				comments.add(comment);
			}

			rs.close();
			stmt.close();

			return comments;

		} catch (Exception e) {
			throw new Exception(e.getMessage());
		} finally {
			try {
				db.close();
			} catch (Exception e) {
				// ignore
			}
		}

	} //End of getCommentsByEvent

	/**
	 * Add a new Comment. The comment date is set by the database.
	 *
	 * @param comment, Comment
	 * @throws Exception, if encounter any error.
	 */
	public void addComment(Comment comment) throws Exception {

		DB db = new DB();
		Connection con = null;
		PreparedStatement stmt = null;

		String sql = "INSERT INTO comment (comment_text, student_id, event_id) VALUES (?, ?, ?)";

		try {
			con = db.getConnection();
			stmt = con.prepareStatement(sql);
			stmt.setString(1, comment.getCommentText());
			stmt.setInt(2, comment.getStudentId());
			stmt.setInt(3, comment.getEventId());
			stmt.executeUpdate();

			stmt.close();

		} catch (Exception e) {
			throw new Exception(e.getMessage());
		} finally {
			try {
				db.close();
			} catch (Exception e) {
				// ignore
			}
		}

	} //End of addComment

} //End of class
