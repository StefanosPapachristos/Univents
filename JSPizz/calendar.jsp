<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page errorPage="appError.jsp" %>
<%@ page import="java.util.*, Servlets.*" %>
<%@ include file="authentication_guard.jsp" %>

<%
    User loggedUser = (User) session.getAttribute("authenticated_user");
    BookmarkDAO bookmarkDAO = new BookmarkDAO();
    List<Event> savedEvents = bookmarkDAO.getBookmarkedEvents(loggedUser.getId());

    // Τρέχων μήνας/έτος ή επιλεγμένος από τα κουμπιά Προηγούμενος/Επόμενος
    Calendar cal = Calendar.getInstance();
    int year = cal.get(Calendar.YEAR);
    int month = cal.get(Calendar.MONTH); // 0 = Ιανουάριος ... 11 = Δεκέμβριος

    if (request.getParameter("year") != null && request.getParameter("month") != null) {
        year = Integer.parseInt(request.getParameter("year"));
        month = Integer.parseInt(request.getParameter("month"));
    }

    cal.set(year, month, 1);
    int daysInMonth = cal.getActualMaximum(Calendar.DAY_OF_MONTH);
    // Μετατροπή ώστε η Δευτέρα να είναι 0 και η Κυριακή 6
    int firstDayOfWeek = (cal.get(Calendar.DAY_OF_WEEK) + 5) % 7;

    int prevMonth = (month == 0) ? 11 : month - 1;
    int prevYear = (month == 0) ? year - 1 : year;
    int nextMonth = (month == 11) ? 0 : month + 1;
    int nextYear = (month == 11) ? year + 1 : year;

    String[] monthNames = {
        "Ιανουάριος", "Φεβρουάριος", "Μάρτιος", "Απρίλιος", "Μάιος", "Ιούνιος",
        "Ιούλιος", "Αύγουστος", "Σεπτέμβριος", "Οκτώβριος", "Νοέμβριος", "Δεκέμβριος"
    };
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Calendar</title>

    <link rel="stylesheet" href="<%=request.getContextPath() %>/css/bootstrap.min.css">
    <link rel="stylesheet" href="<%=request.getContextPath() %>/css/bootstrap-theme.min.css">
    <link href="<%=request.getContextPath() %>/css/theme_8XXXXXX.css" rel="stylesheet">

    <style>
        .calendar-table {
            table-layout: fixed;
            width: 100%;
            background: #fff;
        }
        .calendar-table th {
            text-align: center;
            background-color: #222;
            color: #fff;
        }
        .calendar-table td {
            height: 115px;
            vertical-align: top;
            padding: 6px;
        }
        .day-number {
            font-weight: bold;
            margin-bottom: 5px;
            color: #555;
        }
        .event-box {
            padding: 4px 6px;
            margin-bottom: 4px;
            border-radius: 4px;
            font-size: 12px;
            line-height: 1.3;
            word-wrap: break-word;
        }
        /* Μοβ για Events (talk) */
        .event-talk {
            background-color: #7b2cbf;
            color: #ffffff;
        }
        /* Μπλε για Challenges */
        .event-challenge {
            background-color: #2563eb;
            color: #ffffff;
        }
        /* Κίτρινο για Volunteering */
        .event-volunteering {
            background-color: #facc15;
            color: #222222;
        }
        .legend-badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 4px;
            margin: 0 5px;
            font-size: 12px;
            font-weight: bold;
        }
    </style>
</head>

<body>

    <!-- Fixed horizontal navbar -->
    <nav class="navbar navbar-inverse navbar-fixed-top">
        <div class="container-fluid">

            <div class="navbar-header">
                <a href="calendar.jsp" class="btn btn-primary navbar-btn" style="margin-left: 15px;">
                    <span class="glyphicon glyphicon-calendar"></span> Calendar
                </a>
            </div>

            <ul class="nav navbar-nav">
                <li><a href="home.jsp">Home</a></li>
                <li><a href="events.jsp">Events</a></li>
                <li><a href="challenges.jsp">Challenges</a></li>
                <li><a href="opportunities.jsp">Opportunities</a></li>
            </ul>

            <div class="navbar-right" style="margin-right: 15px;">
                <p class="navbar-text" style="margin: 0; padding-top: 8px;">
                    Signed in as <strong><%= loggedUser.getUsername() %></strong>
                </p>
            </div>

        </div>
    </nav>

    <div class="container" style="margin-top: 80px;">

        <div class="page-header text-center">
            <h1>📅 Το Ημερολόγιό μου</h1>
            <div style="margin-top: 10px;">
                <span class="legend-badge event-talk">Events</span>
                <span class="legend-badge event-challenge">Challenges</span>
                <span class="legend-badge event-volunteering">Volunteering</span>
            </div>
        </div>

        <!-- Πλοήγηση Μήνα -->
        <div class="row" style="margin-bottom: 15px;">
            <div class="col-xs-4 text-left">
                <a href="calendar.jsp?month=<%= prevMonth %>&year=<%= prevYear %>" class="btn btn-default">
                    &laquo; Προηγούμενος
                </a>
            </div>
            <div class="col-xs-4 text-center">
                <h3 style="margin-top: 5px;"><strong><%= monthNames[month] %> <%= year %></strong></h3>
            </div>
            <div class="col-xs-4 text-right">
                <a href="calendar.jsp?month=<%= nextMonth %>&year=<%= nextYear %>" class="btn btn-default">
                    Επόμενος &raquo;
                </a>
            </div>
        </div>

        <!-- Πίνακας Ημερολογίου -->
        <table class="table table-bordered calendar-table">
            <thead>
                <tr>
                    <th>Δευτέρα</th>
                    <th>Τρίτη</th>
                    <th>Τετάρτη</th>
                    <th>Πέμπτη</th>
                    <th>Παρασκευή</th>
                    <th>Σάββατο</th>
                    <th>Κυριακή</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                <%
                    int cellCount = 0;

                    // Κενά κελιά πριν την 1η του μήνα
                    for (int i = 0; i < firstDayOfWeek; i++) {
                        out.print("<td style='background-color: #f9f9f9;'></td>");
                        cellCount++;
                    }

                    // Ημέρες του μήνα
                    for (int day = 1; day <= daysInMonth; day++) {
                        if (cellCount > 0 && cellCount % 7 == 0) {
                            out.print("</tr><tr>");
                        }
                %>
                    <td>
                        <div class="day-number"><%= day %></div>
                        <%
                            for (Event ev : savedEvents) {
                                if (ev.getEventDate() != null) {
                                    Calendar evCal = Calendar.getInstance();
                                    evCal.setTime(ev.getEventDate());
                                    if (evCal.get(Calendar.YEAR) == year
                                            && evCal.get(Calendar.MONTH) == month
                                            && evCal.get(Calendar.DAY_OF_MONTH) == day) {

                                        String colorClass = "event-talk";
                                        if ("challenge".equalsIgnoreCase(ev.getEventType())) {
                                            colorClass = "event-challenge";
                                        } else if ("volunteering".equalsIgnoreCase(ev.getEventType())) {
                                            colorClass = "event-volunteering";
                                        }
                        %>
                            <div class="event-box <%= colorClass %>">
                                <strong><%= ev.getName() %></strong>
                                <% if (ev.getLocation() != null && !ev.getLocation().trim().isEmpty()) { %>
                                    <br><small>📍 <%= ev.getLocation() %></small>
                                <% } %>
                            </div>
                        <%
                                    }
                                }
                            }
                        %>
                    </td>
                <%
                        cellCount++;
                    }

                    // Κενά κελιά στο τέλος της τελευταίας εβδομάδας
                    while (cellCount % 7 != 0) {
                        out.print("<td style='background-color: #f9f9f9;'></td>");
                        cellCount++;
                    }
                %>
                </tr>
            </tbody>
        </table>

    </div>

    <script src="<%=request.getContextPath() %>/js/jquery.min.js"></script>
    <script src="<%=request.getContextPath() %>/js/bootstrap.min.js"></script>
</body>
</html>