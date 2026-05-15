<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>

<title>Home Page</title>

<style>

body{
    margin:0;
    font-family:'Segoe UI';
    background:linear-gradient(135deg,#fdfbfb,#ebedee);
    color:#333;
}

/* WELCOME */

.welcome{
    text-align:center;
    margin-top:40px;
}

.welcome h2{
    color:#4f46e5;
    font-size:40px;
    font-weight:bold;
}

/* IMAGE */

.image-container{
    text-align:center;
    margin-top:40px;
}

.image-container img{

    width:1200px;
    height:450px;

    border-radius:20px;

    box-shadow:0 10px 25px rgba(0,0,0,0.3);

    border:5px solid white;

    object-fit:cover;
}

/* INFO */

.info{

    width:80%;

    margin:35px auto;

    text-align:center;

    line-height:1.8;

    font-size:18px;

    color:#444;

    background:white;

    padding:30px;

    border-radius:15px;

    box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

</style>

</head>

<body>

<!-- NAVBAR -->
<jsp:include page="navbar.jsp"/>

<!-- WELCOME -->

<div class="welcome">

    <h2>
        Welcome to Orphanage Management System
    </h2>

</div>

<!-- IMAGE -->

<div class="image-container">

    <!-- CORRECT IMAGE PATH -->
    <img src="images/OMS.pnj3.png" alt="Orphanage">

</div>

<!-- INFO -->

<div class="info">

    <p>

        The Orphanage Management System helps manage children,
        donations, staff, and events effectively.

        It provides transparency, easy access to information,
        and better organization of orphanage activities.

    </p>

    <p>

        This platform allows administrators and donors
        to monitor donations and events securely and efficiently.

    </p>

</div>

</body>
</html>