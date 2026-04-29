

<style>
:root {
    --primary-gradient: linear-gradient(135deg, #2c3e50, #3498db);
    --accent-color: #2ecc71;
    --hover-bg: rgba(255, 255, 255, 0.15);
    --transition-speed: 0.4s;
}

/* NAVBAR */
.navbar {
    width: 100%;
    background: var(--primary-gradient);
    padding: 10px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 4px 15px rgba(0,0,0,0.3);
    box-sizing: border-box;
}

/* LOGO */
.navbar .logo {
    color: white;
    font-size: 24px;
    font-weight: 800;
    letter-spacing: 1px;
}

/* RIGHT SIDE */
.nav-right {
    display: flex;
    align-items: center;
    gap: 10px;
}

/* LINKS */
.nav-right a {
    text-decoration: none;
    color: rgba(255, 255, 255, 0.9);
    font-size: 14px;
    font-weight: 500;
    padding: 10px 16px;
    border-radius: 8px;
    display: inline-block;
    transition: all var(--transition-speed) cubic-bezier(0.25, 0.8, 0.25, 1);
    position: relative;
}

/* HOVER EFFECT */
.nav-right a:hover {
    color: #fff;
    transform: translateY(-2px);
    background: var(--hover-bg);
}

/* ACTIVE LINK */
.nav-right a.active {
    background: var(--accent-color);
    color: white;
    box-shadow: 0 4px 10px rgba(46, 204, 113, 0.4);
}

/* CLICK EFFECT */
.nav-right a:active {
    transform: scale(0.95);
}

/* UNDERLINE ANIMATION */
.nav-right a::after {
    content: '';
    position: absolute;
    bottom: 5px;
    left: 50%;
    width: 0%;
    height: 2px;
    background: white;
    transition: all 0.3s ease;
    transform: translateX(-50%);
}

.nav-right a:hover::after {
    width: 60%;
}

/* LOGOUT SPECIAL STYLE */
.logout-btn {
    border: 1px solid rgba(255,255,255,0.4);
}

/* RESPONSIVE */
@media(max-width: 768px) {
    .navbar {
        flex-direction: column;
        padding: 20px;
    }

    .nav-right {
        margin-top: 10px;
        flex-wrap: wrap;
        justify-content: center;
    }
}
</style>

<%
    String uri = request.getRequestURI();
%>

<nav class="navbar">

    <!-- LEFT -->
    <div class="logo">
        ADMIN<span style="color: var(--accent-color);"></span>
    </div>

    <!-- RIGHT -->
    <div class="nav-right">
        <a href="dashboard.jsp" class="<%= uri.contains("dashboard.jsp") ? "active" : "" %>">HOME</a>
        <a href="getAddEvent.jsp" class="<%= uri.contains("getAddEvent.jsp") ? "active" : "" %>">EVENTS</a>
        <a href="Donation.jsp" class="<%= uri.contains("Donation.jsp") ? "active" : "" %>">DONATIONS</a>
        <a href="index.jsp" class="logout-btn">LOGOUT</a>
    </div>

</nav>