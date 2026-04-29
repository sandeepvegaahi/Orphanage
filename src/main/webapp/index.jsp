<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Home Page</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI';
            background: linear-gradient(135deg, #fdfbfb, #ebedee);
            color: #333;
        }

        /* SEARCH */
        .search-container {
            display: flex;
            justify-content: center;
            margin-top: 30px;
        }

        .search-box {
            display: flex;
        }

        .search-box input {
            padding: 12px;
            width: 300px;
            border-radius: 25px 0 0 25px;
            border: 1px solid #ccc;
            outline: none;
            font-size: 16px;
        }

        .search-box button {
            padding: 12px 20px;
            border: none;
            background: #3b82f6;
            color: white;
            border-radius: 0 25px 25px 0;
            cursor: pointer;
            font-size: 16px;
        }

        .search-box button:hover {
            background: #2563eb;
        }

        /* WELCOME */
        .welcome {
            text-align: center;
            margin-top: 40px;
        }

        .welcome h2 {
            color: #4f46e5;
            font-size: 38px;
            font-weight: bold;
        }

        /* IMAGE SECTION */
        .image-container {
            text-align: center;
            margin-top: 40px;
        }

        .image-container img {
            width: 1300px;          /* Increased Width */
            height: 450px;         /* Increased Height */
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.3);
            border: 5px solid white;
        }

        /* INFO SECTION */
        .info {
            width: 80%;
            margin: 30px auto;
            text-align: center;
            line-height: 1.8;
            font-size: 18px;
            color: #444;
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

    </style>
</head>

<body>

<!-- NAVBAR -->
<jsp:include page="navbar.jsp"/>

<!-- SEARCH -->
<div class="search-container">
    <form action="search" method="get" class="search-box">
        <input type="text" name="query" placeholder="Search here...">
        <button type="submit">Search</button>
    </form>
</div>

<!-- WELCOME -->
<div class="welcome">
    <h2>Welcome to Orphanage Management System</h2>
</div>

<!-- IMAGE -->
<div class="image-container">
    <img src="images/oms1.png" alt="Orphanage">
</div>

<!-- INFORMATION -->
<div class="info">
    <p>
        The Orphanage Management System is designed to efficiently manage all activities
        related to orphanage operations. It helps in maintaining records of children,
        donations, events, and staff details. This system ensures transparency, easy
        access to information, and better organization of resources.
    </p>

    <p>
        This system also allows donors and administrators to track contributions,
        events, and orphanage activities effectively. It provides a user-friendly
        platform for managing orphanage data securely and efficiently.
    </p>
</div>

</body>
</html>