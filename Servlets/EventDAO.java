package Servlets;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;


/**
 * EventDAO provides all the necessary methods related to events.
 *
 */
public class EventDAO {

	/**
	 * This method returns a List with all the Events of a given type, ordered by date.
	 * Allowed types: talk (Events page), challenge (Challenges page),
	 * volunteering (Opportunities page).
	 *
	 * @param eventType, String
	 * @return List<Event>
	 * @throws Exception
	 */
	public List<Event> getEventsByType(String eventType) throws Exception {

		List<Event> events = new ArrayList<Event>();

		DB db = new DB();
		Connection con = null;
		PreparedStatement stmt = null;
		ResultSet rs = null;

		String sql = "SELECT event_id, event_type, name, event_date, location, description, "
				+ "organizer_name, organizer_social_media "
				+ "FROM event WHERE event_type = ? ORDER BY event_date";

		try {
			con = db.getConnection();
			stmt = con.prepareStatement(sql);
			stmt.setString(1, eventType);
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

	} //End of getEventsByType

	/**
	 * Search event by id
	 *
	 * @param eventId, int
	 * @return Event, the Event object or null
	 * @throws Exception
	 */
	public Event findEvent(int eventId) throws Exception {

		Event event = null;

		DB db = new DB();
		Connection con = null;
		PreparedStatement stmt = null;
		ResultSet rs = null;

		String sql = "SELECT event_id, event_type, name, event_date, location, description, "
				+ "organizer_name, organizer_social_media "
				+ "FROM event WHERE event_id = ?";

		try {
			con = db.getConnection();
			stmt = con.prepareStatement(sql);
			stmt.setInt(1, eventId);
			rs = stmt.executeQuery();

			if (rs.next()) {
				event = new Event(
						rs.getInt("event_id"),
						rs.getString("event_type"),
						rs.getString("name"),
						rs.getDate("event_date"),
						rs.getString("location"),
						rs.getString("description"),
						rs.getString("organizer_name"),
						rs.getString("organizer_social_media"));
			}

			rs.close();
			stmt.close();

			return event;

		} catch (Exception e) {
			throw new Exception(e.getMessage());
		} finally {
			try {
				db.close();
			} catch (Exception e) {
				// ignore
			}
		}

	} //End of findEvent

} //End of class
