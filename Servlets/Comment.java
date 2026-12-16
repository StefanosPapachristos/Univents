package Servlets;

import java.util.Date;

public class Comment {

	private int commentId;
	private String commentText;
	private Date commentDate;
	private int studentId;
	private int eventId;
	private String authorName;

	/**
	 * Full constuctor
	 *
	 * @param commentId
	 * @param commentText
	 * @param commentDate
	 * @param studentId
	 * @param eventId
	 * @param authorName, the name and surname of the student who wrote the comment
	 */
	public Comment(int commentId, String commentText, Date commentDate, int studentId,
			int eventId, String authorName) {
		this.commentId = commentId;
		this.commentText = commentText;
		this.commentDate = commentDate;
		this.studentId = studentId;
		this.eventId = eventId;
		this.authorName = authorName;
	}

	public int getCommentId() {
		return commentId;
	}

	public void setCommentId(int commentId) {
		this.commentId = commentId;
	}

	public String getCommentText() {
		return commentText;
	}

	public void setCommentText(String commentText) {
		this.commentText = commentText;
	}

	public Date getCommentDate() {
		return commentDate;
	}

	public void setCommentDate(Date commentDate) {
		this.commentDate = commentDate;
	}

	public int getStudentId() {
		return studentId;
	}

	public void setStudentId(int studentId) {
		this.studentId = studentId;
	}

	public int getEventId() {
		return eventId;
	}

	public void setEventId(int eventId) {
		this.eventId = eventId;
	}

	public String getAuthorName() {
		return authorName;
	}

	public void setAuthorName(String authorName) {
		this.authorName = authorName;
	}

}
