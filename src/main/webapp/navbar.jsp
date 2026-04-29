<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!-- MODERN NAVBAR UI -->
<style>

    body{
        margin:0;
        font-family:'Segoe UI', sans-serif;
        padding-top:90px;
        background:#f1f5f9;
    }

    /* NAVBAR */
    .navbar{
        position:fixed;
        top:0;
        left:0;
        width:100%;
        z-index:1000;

        display:flex;
        justify-content:space-between;
        align-items:center;

        padding:12px 35px;

        background:linear-gradient(90deg,#0f172a,#1e293b,#334155);

        box-shadow:0 4px 15px rgba(0,0,0,0.3);

        border-bottom:3px solid #38bdf8;

        box-sizing:border-box;
    }

    /* LOGO SECTION */
    .logo-section{
        display:flex;
        align-items:center;
        gap:15px;
    }

    .logo-section img{
        width:60px;
        height:60px;
        border-radius:50%;
        border:3px solid white;
        object-fit:cover;
        box-shadow:0 0 10px rgba(255,255,255,0.4);
    }

    .logo-section h2{
        color:white;
        margin:0;
        font-size:30px;
        font-weight:bold;
        letter-spacing:1px;
    }

    /* DETAILS */
    details{
        position:relative;
    }

    /* MENU BUTTON */
    summary{
        list-style:none;
        cursor:pointer;
        padding:12px 24px;

        background:linear-gradient(45deg,#0ea5e9,#2563eb);

        color:white;
        border-radius:12px;

        font-size:17px;
        font-weight:bold;

        transition:0.3s;

        box-shadow:0 4px 10px rgba(0,0,0,0.2);
    }

    summary:hover{
        transform:scale(1.05);
        background:linear-gradient(45deg,#0284c7,#1d4ed8);
    }

    summary::-webkit-details-marker{
        display:none;
    }

    /* DROPDOWN */
    .dropdown-menu{
        position:absolute;
        right:0;
        top:60px;

        width:240px;

        background:white;

        border-radius:15px;

        overflow:hidden;

        box-shadow:0 10px 25px rgba(0,0,0,0.3);

        animation:dropdown 0.3s ease;
    }

    @keyframes dropdown{
        from{
            opacity:0;
            transform:translateY(-10px);
        }
        to{
            opacity:1;
            transform:translateY(0);
        }
    }

    /* LINKS */
    .dropdown-menu a{
        display:flex;
        align-items:center;
        gap:10px;

        padding:16px 20px;

        text-decoration:none;

        color:#1e293b;

        font-size:16px;
        font-weight:600;

        border-bottom:1px solid #e2e8f0;

        transition:0.3s;
    }

    .dropdown-menu a:last-child{
        border-bottom:none;
    }

    .dropdown-menu a:hover{
        padding-left:28px;
        color:white;
    }

    /* HOVER COLORS */
    .home:hover{
        background:#0ea5e9;
    }

    .login:hover{
        background:#2563eb;
    }

    .register:hover{
        background:#22c55e;
    }

    .logout:hover{
        background:#ef4444;
    }

    .admin:hover{
        background:#f59e0b;
    }

    .events:hover{
        background:#8b5cf6;
    }

</style>

<div class="navbar">

    <!-- LOGO -->
    <div class="logo-section">

        <img src="images/orphanage.jpg" alt="Logo">

        <h2>Orphanage</h2>

    </div>

    <!-- MENU -->
    <details>

        <summary>Menu</summary>

        <div class="dropdown-menu">

            <a href="index.jsp" class="home">
                 Home
            </a>

            <a href="login.jsp" class="login">
                 Login
            </a>

            <a href="Register.jsp" class="register">
                Register
            </a>

            

            <a href="admin.jsp" class="admin">
                Admin
            </a>

            <a href="ViewEvent.jsp" class="events">
                Events
            </a>

        </div>

    </details>

</div>