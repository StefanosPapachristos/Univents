package Servlets;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookmarkDAO {

    /**
     * Ελέγχει αν ο φοιτητής έχει ήδη αποθηκεύσει το συγκεκριμένο event.
     */
    public boolean isBookmarked(int studentId, int eventId) throws Exception {
        DB db = new DB();
        Connection con = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        String sql = "SELECT * FROM bookmark WHERE student_id = ? AND event_id = ?;";

        try {
            con = db.getConnection();
            stmt = con.prepareStatement(sql);
            stmt.setInt(1, studentId);
            stmt.setInt(2, eventId);
            rs = stmt.executeQuery();

            boolean exists = rs.next();
            rs.close();
            stmt.close();
            return exists;

        } catch (Exception e) {
            throw new Exception(e.getMessage());
        } finally {
            try {
                db.close();
            } catch (Exception e) {
                // ignore
            }
        }
    }

    /**
     * Προσθέτει ένα event στο ημερολόγιο του φοιτητή.
     */
    public void addBookmark(int studentId, int eventId) throws Exception {
        DB db = new DB();
        Connection con = null;
        PreparedStatement stmt = null;
        String sql = "INSERT INTO bookmark (student_id, event_id) VALUES (?, ?);";

        try {
            con = db.getConnection();
            stmt = con.prepareStatement(sql);
            stmt.setInt(1, studentId);
            stmt.setInt(2, eventId);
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
    }

    /**
     * Αφαιρεί ένα event από το ημερολόγιο του φοιτητή.
     */
    public void removeBookmark(int studentId, int eventId) throws Exception {
        DB db = new DB();
        Connection con = null;
        PreparedStatement stmt = null;
        String sql = "DELETE FROM bookmark WHERE student_id = ? AND event_id = ?;";

        try {
            con = db.getConnection();
            stmt = con.prepareStatement(sql);
            stmt.setInt(1, studentId);
            stmt.setInt(2, eventId);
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
    }

    /**
     * Επιστρέφει όλα τα αποθηκευμένα Events του φοιτητή για προβολή στο calendar.jsp.
     */
    public List<Event> getBookmarkedEvents(int studentId) throws Exception {
        List<Event> events = new ArrayList<Event>();
        DB db = new DB();
        Connection con = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        String sql = "SELECT e.event_id, e.event_type, e.name, e.event_date, e.location, "
                + "e.description, e.organizer_name, e.organizer_social_media "
                + "FROM event e "
                + "JOIN bookmark b ON e.event_id = b.event_id "
                + "WHERE b.student_id = ? "
                + "ORDER BY e.event_date;";

        try {
            con = db.getConnection();
            stmt = con.prepareStatement(sql);
            stmt.setInt(1, studentId);
            rs = stmt.executeQuery();

            while (rs.next()) {
                Event event = new Event(
                        rs.getInt("event_id"),
                        rs.getString("event_type"),
                        rs.getString("name"),
                        rs.getDate("event_date"),
                        rs.getString("location"),
                        rs.getString("description"),
                        rs.getString("organizer_name"),
                        rs.getString("organizer_social_media"));
                events.add(event);
            }

            rs.close();
            stmt.close();
            return events;

        } catch (Exception e) {
            throw new Exception(e.getMessage());
        } finally {
            try {
                db.close();
            } catch (Exception e) {
                // ignore
            }
        }
    }
}
