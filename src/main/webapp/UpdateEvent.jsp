<%@ page import="java.sql.*,util.DBConnection" %>
<%
int id = Integer.parseInt(request.getParameter("id"));
Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement("SELECT * FROM event WHERE event_id=?");
ps.setInt(1, id);
ResultSet rs = ps.executeQuery();
rs.next();

java.sql.Timestamp ts = rs.getTimestamp("event_date");
String formattedDate = "";
if (ts != null) {
    formattedDate = ts.toLocalDateTime().toString().substring(0,16);
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Update Event</title>
    <style>
        * {
            box-sizing: border-box; /* Critical for preventing overflow */
        }

        body {
            margin: 0;
            padding-top: 0px; /* Pushes content down so navbar doesn't cover it */
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            min-height: 100vh;
            overflow-x: hidden; /* Prevents side-scrolling */
        }

        .main-content { 
            display: flex; 
            justify-content: center; 
            align-items: center; 
            padding: 20px; 
            width: 100%;
        }

        .container {
            width: 100%;
            max-width: 900px; /* More stable than percentage */
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(15px);
            border-radius: 20px;
            padding: 35px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            border: 1px solid rgba(255,255,255,0.1);
            animation: fadeIn 0.6s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h2 { text-align: center; color: white; margin-bottom: 25px; font-weight: 300; letter-spacing: 1px; }

        .form-grid { 
            display: grid; 
            grid-template-columns: 1fr 1fr; 
            gap: 20px 30px; 
        }

        .field { display: flex; flex-direction: column; gap: 8px; }
        .full { grid-column: span 2; }
        label { color: white; font-weight: 600; font-size: 14px; opacity: 0.9; }

        input, textarea, select {
            padding: 12px; 
            border-radius: 10px; 
            border: 1px solid rgba(255,255,255,0.2); 
            background: rgba(255,255,255,0.9); 
            outline: none;
            font-size: 14px;
            transition: 0.3s;
        }

        input:focus, textarea:focus {
            background: #fff;
            box-shadow: 0 0 10px rgba(255,255,255,0.2);
        }

        input[type="submit"] {
            background: linear-gradient(45deg, #2ecc71, #27ae60);
            color: white; 
            font-weight: bold; 
            cursor: pointer; 
            margin-top: 10px;
            border: none;
            transition: 0.3s ease;
        }

        input[type="submit"]:hover {
            filter: brightness(1.1);
            transform: scale(1.02);
        }

        .back-btn { 
            display: inline-block; 
            text-align: center; 
            margin-top: 15px; 
            color: white; 
            text-decoration: none; 
            opacity: 0.7; 
            font-size: 13px;
            width: 100%;
        }

        .back-btn:hover { opacity: 1; text-decoration: underline; }

        img { 
            margin-top: 10px; 
            border-radius: 10px; 
            border: 2px solid white; 
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }

        /* Responsive Grid */
        @media (max-width: 600px) {
            .form-grid { grid-template-columns: 1fr; }
            .full { grid-column: span 1; }
        }
    </style>
</head>
<body>

    <%@ include file="navbar.jsp" %>

    <div class="main-content">
        <div class="container">
            <h2>Update Event Details</h2>
            <form action="UpdateEvent" method="post" enctype="multipart/form-data">
                <div class="form-grid">
                    <input type="hidden" name="event_id" value="<%= rs.getInt("event_id") %>">
                    <input type="hidden" name="old_qr" value="<%= rs.getString("qr_code_path") %>">

                    <div class="field">
                        <label>Event Name</label>
                        <input type="text" name="event_name" value="<%= rs.getString("event_name") %>">
                    </div>
                    <div class="field">
                        <label>Budget</label>
                        <input type="number" name="budget" value="<%= rs.getDouble("budget") %>">
                    </div>
                    <div class="field">
                        <label>Description</label>
                        <textarea name="description" rows="3"><%= rs.getString("description") %></textarea>
                    </div>
                    <div class="field">
                        <label>Event Date</label>
                        <input type="datetime-local" name="event_date" value="<%= formattedDate %>" required>
                    </div>
                    <div class="field">
                        <label>Location</label>
                        <input type="text" name="location" value="<%= rs.getString("location") %>">
                    </div>
                    <div class="field">
                        <label>Active Status</label>
                        <select name="is_active">
                            <option value="true" <%= rs.getBoolean("is_active") ? "selected" : "" %>>TRUE</option>
                            <option value="false" <%= !rs.getBoolean("is_active") ? "selected" : "" %>>FALSE</option>
                        </select>
                    </div>
                    <div class="full">
                        <label>Current Payment QR</label><br>
                        <img src="<%= rs.getString("qr_code_path") %>" width="120">
                    </div>
                    <div class="full">
                        <label>Upload New QR</label>
                        <input type="file" name="qr_code_path" style="background: none; color: white;">
                    </div>
                    <div class="full">
                        <input type="submit" value="Save Changes">
                        <a href="getAddEvent.jsp" class="back-btn">Cancel and Return</a>
                    </div>
                </div>
            </form>
        </div>
    </div>

</body>
</html>

<%
rs.close();
ps.close();
con.close();
%>