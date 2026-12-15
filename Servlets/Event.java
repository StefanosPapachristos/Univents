package Servlets;

import java.util.Date;

public class Event {

	private int eventId;
	private String eventType;
	private String name;
	private Date eventDate;
	private String location;
	private String description;
	private String organizerName;
	private String organizerSocialMedia;

	/**
	 * Full constuctor
	 *
	 * @param eventId
	 * @param eventType
	 * @param name
	 * @param eventDate
	 * @param location
	 * @param description
	 * @param organizerName
	 * @param organizerSocialMedia
	 */
	public Event(int eventId, String eventType, String name, Date eventDate, String location,
			String description, String organizerName, String organizerSocialMedia) {
		this.eventId = eventId;
		this.eventType = eventType;
		this.name = name;
		this.eventDate = eventDate;
		this.location = location;
		this.description = description;
		this.organizerName = organizerName;
		this.organizerSocialMedia = organizerSocialMedia;
	}

	public int getEventId() {
		return eventId;
	}

	public void setEventId(int eventId) {
		this.eventId = eventId;
	}

	public String getEventType() {
		return eventType;
	}

	public void setEventType(String eventType) {
		this.eventType = eventType;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public Date getEventDate() {
		return eventDate;
	}

	public void setEventDate(Date eventDate) {
		this.eventDate = eventDate;
	}

	public String getLocation() {
		return location;
	}

	public void setLocation(String location) {
		this.location = location;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getOrganizerName() {
		return organizerName;
	}

	public void setOrganizerName(String organizerName) {
		this.organizerName = organizerName;
	}

	public String getOrganizerSocialMedia() {
		return organizerSocialMedia;
	}

	public void setOrganizerSocialMedia(String organizerSocialMedia) {
		this.organizerSocialMedia = organizerSocialMedia;
	}

}
