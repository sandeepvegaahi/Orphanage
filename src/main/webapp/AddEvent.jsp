<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Event</title>

<style>
    /* GLOBAL RESET */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #74ebd5, #ACB6E5);
        min-height: 100vh;
        
        /* ✅ SPACE FOR NAVBAR: Ensures content starts below the fixed header */
        padding-top: 0px; 
        
        display: flex;
        flex-direction: column;
        align-items: center;
    }

    .container {
        width: 90%;
        max-width: 850px;
        background: rgba(255, 255, 255, 0.2);
        backdrop-filter: blur(15px);
        -webkit-backdrop-filter: blur(15px);
        border-radius: 20px;
        padding: 35px;
        box-shadow: 0 12px 35px rgba(0,0,0,0.15);
        border: 1px solid rgba(255,255,255,0.2);
        
        /* ✅ ADDITIONAL GAP: This creates the specific space seen in your image */
        margin-top: 40px; 
        margin-bottom: 40px;
        
        animation: slideUp 0.5s ease-out;
    }

    @keyframes slideUp {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #2c3e50;
        font-weight: 600;
        letter-spacing: 1px;
    }

    .form-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 20px 30px;
    }

    .full { grid-column: span 2; }

    label {
        font-weight: 600;
        color: #2c3e50;
        font-size: 14px;
        margin-left: 5px;
        display: block;
        margin-bottom: 5px;
    }

    input, textarea, select {
        width: 100%;
        padding: 12px;
        border: 1px solid rgba(255,255,255,0.3);
        border-radius: 10px;
        outline: none;
        background: rgba(255,255,255,0.9);
        font-size: 14px;
        transition: 0.3s;
    }

    input:focus, textarea:focus {
        background: #ffffff;
        box-shadow: 0 0 0 4px rgba(52, 152, 219, 0.2);
    }

    textarea {
        resize: vertical;
        min-height: 80px;
    }

    /* SUBMIT BUTTON STYLING */
    input[type="submit"] {
        background: linear-gradient(45deg, #3498db, #2ecc71);
        color: white;
        padding: 15px;
        font-size: 16px;
        font-weight: bold;
        text-transform: uppercase;
        border-radius: 12px;
        cursor: pointer;
        border: none;
        margin-top: 10px;
        transition: 0.3s;
    }

    input[type="submit"]:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(46, 204, 113, 0.3);
    }

    .back-btn { 
        display: block;
        text-align: center; 
        margin-top: 15px; 
        color: #2c3e50; 
        text-decoration: none; 
        opacity: 0.7; 
        font-size: 14px;
        transition: 0.3s;
    }

    .back-btn:hover {
        opacity: 1;
        text-decoration: underline;
    }

    .success { color: #155724; background: #d4edda; padding: 10px; border-radius: 8px; text-align: center; margin-bottom: 15px; }
    .error { color: #721c24; background: #f8d7da; padding: 10px; border-radius: 8px; text-align: center; margin-bottom: 15px; }

    @media (max-width: 650px) {
        .form-grid { grid-template-columns: 1fr; }
        .full { grid-column: span 1; }
    }
</style>

</head>

<body>

<!-- Navbar included from your separate file -->
<%@ include file="navbar.jsp" %>

<div class="container">

    <h2>Add New Event</h2>

    <%
    String success = request.getParameter("success");
    String error = request.getParameter("error");

    if ("1".equals(success)) {
    %>
    <p class="success">Event Added Successfully!</p>
    <% } %>

    <% if ("1".equals(error)) { %>
    <p class="error">❌ Failed to Add Event. Please try again.</p>
    <% } %>

    <form action="AddEvent" method="post" enctype="multipart/form-data">

    <div class="form-grid">

        <div class="field">
            <label>Event Name</label>
            <input type="text" name="event_name" required placeholder="Enter event title">
        </div>

        <div class="field">
            <label>Budget (Rs)</label>
            <input type="number" name="budget" required placeholder="0.00">
        </div>

        <div class="field">
            <label>Description</label>
            <textarea name="description" placeholder="Briefly describe the event..."></textarea>
        </div>

        <div class="field">
            <label>Event Date & Time</label>
            <input type="datetime-local" name="event_date" required>
        </div>

        <div class="field">
            <label>Location</label>
            <input type="text" name="location" placeholder="Venue name or city">
        </div>

        <div class="field">
            <label>Is Active</label>
            <select name="is_active">
                <option value="true">TRUE</option>
                <option value="false">FALSE</option>
            </select>
        </div>

        <div class="field full">
            <label>Payment QR Image</label>
            <input type="file" name="qr_code_path" required style="background: none; border: 1px dashed #2c3e50;">
        </div>

        <div class="full">
            <input type="submit" value="Create Event">
            <a href="getAddEvent.jsp" class="back-btn">Cancel and Return to Dashboard</a>
        </div>

    </div>

    </form>

</div>

</body>
</html>