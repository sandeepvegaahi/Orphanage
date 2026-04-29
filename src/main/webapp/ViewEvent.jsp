<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Events</title>

<style>
    body {
        margin: 0;
        font-family: 'Segoe UI';
        background: #f4f6f9;
    }

    .search-container {
        display: flex;
        justify-content: center;
        margin: 20px;
    }

    .search-box input {
        padding: 10px;
        width: 250px;
        border-radius: 20px 0 0 20px;
        border: 1px solid #ccc;
    }

    .search-box button {
        padding: 10px 15px;
        border: none;
        background: #3b82f6;
        color: white;
        border-radius: 0 20px 20px 0;
        cursor: pointer;
    }

    .card-container {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 20px;
        padding: 20px;
    }

    .card {
        background: white;
        padding: 15px;
        border-radius: 12px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        transition: 0.3s;
    }

    .card:hover {
        transform: scale(1.03);
    }

    .card h3 {
        margin: 0;
        color: #2563eb;
    }

    .card p {
        margin: 5px 0;
        color: #555;
    }

    .status {
        display: inline-block;
        padding: 5px 10px;
        border-radius: 20px;
        color: white;
        font-size: 12px;
    }

    .upcoming { background: #3b82f6; }
    .ongoing { background: #f59e0b; }
    .completed { background: #22c55e; }
</style>

<script>
function searchCards() {
    let input = document.getElementById("searchInput").value.toLowerCase();
    let cards = document.getElementsByClassName("card");

    for (let i = 0; i < cards.length; i++) {
        let text = cards[i].innerText.toLowerCase();

        if (text.includes(input)) {
            cards[i].style.display = "block";
        } else {
            cards[i].style.display = "none";
        }
    }
}
</script>

</head>

<body>

<!-- NAVBAR -->
<jsp:include page="navbar.jsp"/>

<!-- SEARCH -->
<div class="search-container">
    <div class="search-box">
        <input type="text" id="searchInput" placeholder="Search events..." onkeyup="searchCards()">
        <button onclick="searchCards()">Search</button>
    </div>
</div>

<!-- EVENT CARDS -->
<div class="card-container">

    <div class="card">
        <h3>Food Donation</h3>
        <p>Providing meals for children</p>
        <p><b>Budget:</b> ₹50,000</p>
        <p><b>Collected:</b> ₹20,000</p>
        <p><b>Date:</b> 2026-05-10</p>
        <p><b>Location:</b> Hyderabad</p>
        <span class="status upcoming">UPCOMING</span>
    </div>

    <div class="card">
        <h3>Education Support</h3>
        <p>Books and school kits</p>
        <p><b>Budget:</b> ₹30,000</p>
        <p><b>Collected:</b> ₹15,000</p>
        <p><b>Date:</b> 2026-06-01</p>
        <p><b>Location:</b> Warangal</p>
        <span class="status ongoing">ONGOING</span>
    </div>

    <div class="card">
        <h3>Medical Camp</h3>
        <p>Free health checkups</p>
        <p><b>Budget:</b> ₹70,000</p>
        <p><b>Collected:</b> ₹50,000</p>
        <p><b>Date:</b> 2026-04-20</p>
        <p><b>Location:</b> Karimnagar</p>
        <span class="status completed">COMPLETED</span>
    </div>

    <div class="card">
        <h3>Clothes Donation</h3>
        <p>Winter clothes distribution</p>
        <p><b>Budget:</b> ₹20,000</p>
        <p><b>Collected:</b> ₹10,000</p>
        <p><b>Date:</b> 2026-07-15</p>
        <p><b>Location:</b> Nizamabad</p>
        <span class="status upcoming">UPCOMING</span>
    </div>

    <div class="card">
        <h3>Sports Event</h3>
        <p>Outdoor games for kids</p>
        <p><b>Budget:</b> ₹25,000</p>
        <p><b>Collected:</b> ₹12,000</p>
        <p><b>Date:</b> 2026-08-05</p>
        <p><b>Location:</b> Khammam</p>
        <span class="status ongoing">ONGOING</span>
    </div>

    <div class="card">
        <h3>Festival Celebration</h3>
        <p>Celebrating with children</p>
        <p><b>Budget:</b> ₹40,000</p>
        <p><b>Collected:</b> ₹35,000</p>
        <p><b>Date:</b> 2026-09-01</p>
        <p><b>Location:</b> Adilabad</p>
        <span class="status completed">COMPLETED</span>
    </div>

</div>

</body>
</html>