<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page errorPage="appError.jsp" %>
<%@ page import="Servlets.Comment, Servlets.CommentDAO, java.util.List, java.text.SimpleDateFormat" %>
<%
	String id = request.getParameter("cardEventId");
	int eventId = Integer.parseInt(id);
	String returnPage = request.getParameter("returnPage");
	boolean saved = "true".equals(request.getParameter("saved"));

	CommentDAO commentDAO = new CommentDAO();
	List<Comment> comments = commentDAO.getCommentsByEvent(eventId);
	SimpleDateFormat dateTimeFmt = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
            <div class="panel-footer">
                <button type="button" class="btn btn-default btn-sm">
                    <span class="glyphicon glyphicon-heart"></span> Like
                </button>
                <button type="button" class="btn btn-default btn-sm" data-toggle="collapse" data-target="#comments-<%= id %>">
                    <span class="glyphicon glyphicon-comment"></span> View Comments (<%= comments.size() %>)
                </button>
                <button type="button" class="btn btn-default btn-sm" data-toggle="collapse" data-target="#add-comment-<%= id %>">
                    <span class="glyphicon glyphicon-pencil"></span> Add Comment
                </button>

                <!-- Κουμπί Ημερολογίου -->
                <form method="POST" action="calendarController.jsp" style="display: inline;">
                    <input type="hidden" name="event_id" value="<%= id %>">
                    <input type="hidden" name="return_page" value="<%= returnPage %>">
                    <button type="submit" class="btn <%= saved ? "btn-success" : "btn-default" %> btn-sm"
                            title="<%= saved ? "Αφαίρεση από το Ημερολόγιο" : "Προσθήκη στο Ημερολόγιο" %>">
                        📅 <%= saved ? "Saved" : "" %>
                    </button>
                </form>
            </div>

            <div id="comments-<%= id %>" class="collapse">
                <ul class="list-group" style="margin-bottom: 0;">
<%
	if (comments.isEmpty()) {
%>
                    <li class="list-group-item text-muted">Δεν υπάρχουν σχόλια ακόμα.</li>
<%
	}
	for (Comment c : comments) {
%>
                    <li class="list-group-item">
                        <strong><%= c.getAuthorName() %></strong>
                        <small class="text-muted pull-right"><%= dateTimeFmt.format(c.getCommentDate()) %></small>
                        <p style="margin: 5px 0 0 0;"><%= c.getCommentText() %></p>
                    </li>
<%
	}
%>
                </ul>
            </div>

            <div id="add-comment-<%= id %>" class="collapse">
                <div class="panel-body">
                    <form method="POST" action="saveCommentController.jsp">
                        <input type="hidden" name="eventId" value="<%= id %>">
                        <input type="hidden" name="returnPage" value="<%= returnPage %>">
                        <div class="form-group">
                            <textarea class="form-control" name="commentText" rows="3" placeholder="Γράψε ένα σχόλιο..." required></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary btn-sm">
                            <span class="glyphicon glyphicon-send"></span> Υποβολή
                        </button>
                    </form>
                </div>
            </div>
