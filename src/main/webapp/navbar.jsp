<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:'Segoe UI', sans-serif;
    padding-top:90px;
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
}

/* LOGO */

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
}

.logo-section h2{
    color:white;
    font-size:30px;
    font-weight:bold;
}

/* MENU */

details{
    position:relative;
}

/* BUTTON */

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
}

summary:hover{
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

    width:260px;

    background:white;

    border-radius:15px;

    overflow:hidden;

    box-shadow:0 10px 25px rgba(0,0,0,0.3);
}

/* SEARCH */

.search-area{
    padding:15px;
    background:#f8fafc;
    border-bottom:1px solid #e2e8f0;
}

.search-form{
    display:flex;
}

.search-form input{
    width:100%;
    padding:10px;
    border:1px solid #cbd5e1;
    border-radius:8px 0 0 8px;
    outline:none;
}

.search-form button{
    padding:10px 14px;
    border:none;
    background:#2563eb;
    color:white;
    border-radius:0 8px 8px 0;
    cursor:pointer;
}

/* LINKS */

.dropdown-menu a{
    display:block;

    padding:16px 20px;

    text-decoration:none;

    color:#1e293b;

    font-size:16px;
    font-weight:600;

    border-bottom:1px solid #e2e8f0;

    transition:0.3s;
}

.dropdown-menu a:hover{
    padding-left:28px;
    color:white;
}

/* COLORS */

.home:hover{
    background:#0ea5e9;
}

.login:hover{
    background:#2563eb;
}

.register:hover{
    background:#22c55e;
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

            <!-- SEARCH -->

            <div class="search-area">

                <form action="search"
                      method="get"
                      class="search-form">

                    <input type="text"
                           name="query"
                           placeholder="Search here...">

                    <button type="submit">
                        Go
                    </button>

                </form>

            </div>

            <!-- MENU LINKS -->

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

</div><%@ page language="java" contentType="text/html; charset=UTF-8" %>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:'Segoe UI', sans-serif;
    padding-top:90px;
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
}

/* LOGO */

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
}

.logo-section h2{
    color:white;
    font-size:30px;
    font-weight:bold;
}

/* MENU */

details{
    position:relative;
}

/* BUTTON */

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
}

summary:hover{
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

    width:260px;

    background:white;

    border-radius:15px;

    overflow:hidden;

    box-shadow:0 10px 25px rgba(0,0,0,0.3);
}

/* SEARCH */

.search-area{
    padding:15px;
    background:#f8fafc;
    border-bottom:1px solid #e2e8f0;
}

.search-form{
    display:flex;
}

.search-form input{
    width:100%;
    padding:10px;
    border:1px solid #cbd5e1;
    border-radius:8px 0 0 8px;
    outline:none;
}

.search-form button{
    padding:10px 14px;
    border:none;
    background:#2563eb;
    color:white;
    border-radius:0 8px 8px 0;
    cursor:pointer;
}

/* LINKS */

.dropdown-menu a{
    display:block;

    padding:16px 20px;

    text-decoration:none;

    color:#1e293b;

    font-size:16px;
    font-weight:600;

    border-bottom:1px solid #e2e8f0;

    transition:0.3s;
}

.dropdown-menu a:hover{
    padding-left:28px;
    color:white;
}

/* COLORS */

.home:hover{
    background:#0ea5e9;
}

.login:hover{
    background:#2563eb;
}

.register:hover{
    background:#22c55e;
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

            <!-- SEARCH -->

            <div class="search-area">

                <form action="search"
                      method="get"
                      class="search-form">

                    <input type="text"
                           name="query"
                           placeholder="Search here...">

                    <button type="submit">
                        Go
                    </button>

                </form>

            </div>

            <!-- MENU LINKS -->

            <a href="index.jsp" class="home">
                Home
                
            <a href="index.jsp" class="search">
                search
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