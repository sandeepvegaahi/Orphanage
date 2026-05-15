<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<style>

*{margin:0;padding:0;box-sizing:border-box;}

.navbar{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:15px 35px;
    background:linear-gradient(90deg,#0f172a,#1e293b);
}

.logo-section{
    display:flex;
    align-items:center;
    gap:10px;
}

.logo-section img{
    width:50px;
    height:50px;
    border-radius:50%;
}

.logo-section h2{
    color:white;
}

.menu-links a{
    color:white;
    text-decoration:none;
    padding:10px 15px;
    border-radius:8px;
    margin-left:10px;
}

.home-btn{background:#2563eb;}
.event-btn{background:#7c3aed;}
.profile-btn{background:#0ea5e9;}
.logout-btn{background:#ef4444;}

</style>

<div class="navbar">

    <div class="logo-section">
        <img src="images/orphanage.jpg">
        <h2>Orphanage</h2>
    </div>

    <div class="menu-links">
        <a href="index.jsp" class="home-btn">Home</a>
        <a href="udashboard.jsp" class="event-btn">Event</a>
        <a href="profile.jsp" class="profile-btn">Profile</a>
        <a href="login.jsp" class="logout-btn">Logout</a>
    </div>

</div>